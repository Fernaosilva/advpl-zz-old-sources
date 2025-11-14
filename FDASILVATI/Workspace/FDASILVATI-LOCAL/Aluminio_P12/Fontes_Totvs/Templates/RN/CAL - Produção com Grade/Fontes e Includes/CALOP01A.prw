#INCLUDE "CALOP01A.ch"
#include "rwmake.ch"
#IFNDEF WINDOWS
	#DEFINE PSAY SAY
#ENDIF
#INCLUDE "TOPCONN.CH"

/*/
Nome:      FERNANDO ROQUETE
Programa:  CALOP01A
Data:      21.03.03
Descricao: Geracao da OP
/*/

Template Function CALOP01A()

SETPRVT("AMP")

#IFDEF TOP
	_Base :="TOP"
#ELSE
	_Base :="DBF"
#ENDIF

CHKTEMPLATE("CAL")

cPerg :="CALOP1"
ValidPerg()

If  PARAMIXB=="P"
	Pergunte(cPerg,.T.)
Endif

If  PARAMIXB=="G"
	aMP:={}
	Pergunte(cPerg,.F.)
	_Plano :=StrZero(Val(Mv_Par10),6)
	
	dbSelectArea("SC2")
	dbOrderNickname("SC2_PLANO")
	dbSeek(xFilial("SC2")+_Plano,.F.)
	If Found()
		MsgStop(STR0001+_Plano) //"Plano ja cadastrado:"
		Return
	Endif
	
	cNomArq  	:= ""
	aCampos  	:= {}
	aCampos2	:= {}
	aErro       := {}
	aTam        := {}
	cChave     	:= "PEDIDO+CLIENTE+LJ+LINHA"
	cMsg        := OemToAnsi(STR0002) //"Geracao da Ordem de Producao"
	I           := 1
	aOP         :={}
	
	_cStringb   :=cString
	_cCadastrob :=cCadastro
	_Alterab    :=Altera
	_Incluib    :=Inclui
	_Rotinab    := aRotina
	_cNomArqb  	:= ""
	_aErrob     := {}
	_aTamb      := {}
	_cMsgb      := OemToAnsi(STR0003) //"Ordem de Producao"
	_lExistb    :=.F.
	cCadastro   := STR0003 //"Ordem de Producao"
	_cLin 		:= Alltrim(Mv_Par11)
	_cLin		:=IIf(Right(_cLin,1)<>',',_cLin:=_cLin+",",_cLin)
	_QtdReg     :=0
	_Linhas     := "(' '"
	
	While Len(_cLin) > 0
		n1	:= AT(",",_cLin)
		If n1==0
			_cLin    :=""
		Else
			_Linhas 	:=_Linhas+",'"+SubStr(_cLin,1,n1-1)+"'"
			_cLin	:=SubStr(_cLin,n1+1)
		Endif
	End
	_Linhas :=_Linhas+")"
	
	AADD(aCampos, { "OK"     ,"C",02,0})
	AADD(aCampos, { "ENTREG" ,"D",08,0})
	AADD(aCampos, { "ESTADO" ,"C",02,0})	
	AADD(aCampos, { "LINHA"  ,"C",02,0})
	AADD(aCampos, { "PARES"  ,"N",10,0})
	AADD(aCampos, { "PEDIDO" ,"C",06,0})
	AADD(aCampos, { "RAZAO"  ,"C",40,0})
	AADD(aCampos, { "CLIENTE","C",06,0})
	AADD(aCampos, { "LJ"     ,"C",02,0})
	AADD(aCampos, { "TOTITEM","N",06,0})
	AADD(aCampos, { "EMISSAO","D",08,0})
	
	AADD(aCampos2,{"OK"     ,,"Ok"})
	AADD(aCampos2,{"ENTREG" ,,STR0004}) //"Data Faturamento"
	AADD(aCampos2,{"ESTADO" ,,STR0005})	 //"Estado"
	AADD(aCampos2,{"LINHA"  ,,STR0006}) //"Linha"
	AADD(aCampos2,{"PARES"  ,,STR0007}) //"Qtd Pares"
	AADD(aCampos2,{"PEDIDO" ,,STR0008}) //"No. Pedido"
	AADD(aCampos2,{"RAZAO"  ,,STR0009}) //"Razao Social"
	AADD(aCampos2,{"CLIENTE",,STR0010}) //"Cod. Cliente"
	AADD(aCampos2,{"LJ"     ,,STR0011})           //"Lj Cli"
	AADD(aCampos2,{"EMISSAO",,STR0012}) //"Data Emissao"
	
	cNomArq := CriaTrab(aCampos,.T.)
	dbUseArea(.T.,,cNomArq,"OP",.F.,.F.)
	IndRegua("OP",cNomArq,cChave,,,STR0013) //"Selecionando Registros ... "
	dbSetorder(1)
	
	cQuery1 := "SELECT C6_NUM,C6_ENTREG,C6_CLI,C6_LOJA,B1_LINREF,A1_EST,A1_NOME, SUM(C9_QTDLIB) AS TOTPAR   "
	cQuery1 := cQuery1 + "  FROM "+RetSqlName("SC6")+" A,"+RetSqlName("SB1")+" B, "+RetSqlName("SA1")+" C, "+RetSqlName("SC9")+" D "
	cQuery1 := cQuery1 + "  WHERE C6_FILIAL      = '"+XFILIAL("SC6")+"' AND "
	cQuery1 := cQuery1 + "        B1_FILIAL      = '"+XFILIAL("SB1")+"' AND "
	cQuery1 := cQuery1 + "        A1_FILIAL      = '"+XFILIAL("SA1")+"' AND "
	cQuery1 := cQuery1 + "        C9_FILIAL      = '"+XFILIAL("SC9")+"' AND "
	cQuery1 := cQuery1 + "        C6_PRODUTO     =B1_COD                AND "
	cQuery1 := cQuery1 + "        C6_NUM+C6_ITEM =C9_PEDIDO+C9_ITEM     AND "
	cQuery1 := cQuery1 +"         C6_CLI+C6_LOJA =A1_COD+A1_LOJA        AND "
	cQuery1 := cQuery1 + "        B1_LINREF   IN "+_Linhas+" AND "
	cQuery1 := cQuery1 +"         C6_ENTREG  BETWEEN '" + Dtos(mv_par02) + "' AND '" + Dtos(mv_par03) + "' AND "
	cQuery1 := cQuery1 +"         C6_NUM     BETWEEN '" + mv_par04 + "' AND '" + mv_par05+ "' AND "
	cQuery1 := cQuery1 +"         C6_CLI     BETWEEN '" + mv_par06 + "' AND '" + mv_par08+ "' AND "
	cQuery1 := cQuery1 +"         C6_LOJA    BETWEEN '" + mv_par07 + "' AND '" + mv_par09+ "' AND "
	cQuery1 := cQuery1 + "        C6_QTDENT   < C6_QTDVEN                AND "
	cQuery1 := cQuery1 + "        (C6_BLQ      =  ''  OR  C6_BLQ='N')    AND "
	cQuery1 := cQuery1 + "        C6_NUMOP     =''                       AND "
	cQuery1 := cQuery1 + "        (C9_BLEST     <>'10'  AND  C9_BLCRED<>'10')   AND "
	cQuery1 := cQuery1 + "  A.D_E_L_E_T_<>'*'  AND "
	cQuery1 := cQuery1 + "  B.D_E_L_E_T_<>'*'  AND "
	cQuery1 := cQuery1 + "  C.D_E_L_E_T_<>'*'  AND "
	cQuery1 := cQuery1 + "  D.D_E_L_E_T_<>'*'  "
	cQuery1 := cQuery1 + "  GROUP  BY  C6_NUM,C6_CLI,C6_LOJA,A1_EST,A1_NOME,B1_LINREF,C6_ENTREG  "
	cQuery1 := cQuery1 + "  ORDER  BY  C6_NUM,C6_CLI,C6_LOJA,B1_LINREF  "
	
	TCQuery cQuery1 NEW ALIAS "QSC6"
	
	
	dbSelectArea("QSC6")
	dbgotop()
	While ! Eof()
		_DtEntrega :=Ctod(SubStr(QSC6->C6_Entreg,7,2)+"/"+SubStr(QSC6->C6_Entreg,5,2)+"/"+SubStr(QSC6->C6_Entreg,1,4))
		_DtEmissao :=MV_PAR01
		
		dbSelectarea("OP")
		Reclock("OP",.T.)
		OP->Ok     	:=""
		OP->Pedido 	:=QSC6->C6_NUM
		OP->Cliente	:=QSC6->C6_CLI
		OP->Lj      :=QSC6->C6_LOJA
		OP->Razao  	:=QSC6->A1_Nome
		OP->Estado  :=QSC6->A1_EST
		OP->Linha   :=QSC6->B1_LINREF
		OP->Pares   :=QSC6->TOTPAR
		OP->Entreg  :=_DtEntrega            
		OP->Emissao :=_DtEmissao
		MsUnlock()
		_QtdReg++
		dbSelectarea("QSC6")
		dbSkip()
	End
	
	QSC6->(dbCloseArea())
	
	dbSelectArea("OP")
	dbgotop()
	
	_cmarca   := Getmark()
	aRotina   := { { STR0014   , "T_PESQ01A()"                         , 0 , 3},; //"Pesquisar"
	{STR0015 	    , 'ExecTemplate("CALOP01B",.f.,.f.,"C")', 0 , 3},; //"Necessidade"
	{STR0016	, 'ExecTemplate("CALOP01D",.f.,.f.,"C")', 0 , 3},; //"Total Selecao"
	{STR0017	      	, 'ExecTemplate("CALOP01C",.f.,.f.,"C")', 0 , 3}} //"Gera OP"
	
	cDelFunc  := ".T."
	cCadastro := STR0002 //"Geracao da Ordem de Producao"
	
	Markbrow("OP","OK",,aCampos2,.f.,_cmarca,,,,)
	
	cString   	:=_cStringb
	cCadastro	:=_cCadastrob
	Altera     	:=_Alterab
	Inclui     	:=_Incluib
	aRotina  	:=_Rotinab
	
	// Deleta Arquivo Temporario
	dbSelectArea("OP")
	cExt := OrdBagExt()
	dbCloseArea()
	Ferase(cNomArq+".DBF")
	Ferase(cNomArq+cExt)
	
Endif

dbSelectArea("SC2")

RETURN


TEMPLATE FUNCTION CALOP01D()
_TotSel := 0

dbSelectArea("OP")
dbgotop()
While ! Eof()
	If Marked("Ok")
		_TotSel:=_TotSel+Op->Pares
	Endif
	dbSkip()
End
MsgStop(STR0018+STR(_TotSel,12)) //"TOTAL DE PARES SELECIONADOS:"
Return

TEMPLATE FUNCTION CALOP01B()
// Gera Simulacao das Necessidades
_FatIni :=Mv_par02
_FatFim :=Mv_par03
aMP:={}

dbSelectArea("OP")
dbgotop()
While ! Eof()
	If Marked("OK")
		cQuery1 := "SELECT C6_NUM,C6_ITEM, SUM(C9_QTDLIB) AS TOTPAR, MAX(C6_ENTREG) AS ENTREG,MAX(B1_LE) AS LE, MAX(C6_PRODUTO) AS PRODUTO,MAX(B1_LOCPAD) AS LOCPAD,  "
		cQuery1 := cQuery1 + "MAX(B1_UM) AS UM,MAX(B1_TIPO) AS TIPO, MAX(B1_TIPCONV) AS TIPCONV,MAX(B1_CONV) AS CONV  "
		cQuery1 := cQuery1 + "  FROM "+RetSqlName("SC6")+" A,"+RetSqlName("SB1")+" B, "+RetSqlName("SC9")+" C "
		cQuery1 := cQuery1 + "  WHERE C6_FILIAL        = '"+XFILIAL("SC6")+"'   AND  "
		cQuery1 := cQuery1 + "        B1_FILIAL        = '"+XFILIAL("SB1")+"'   AND  "
		cQuery1 := cQuery1 + "        C9_FILIAL        = '"+XFILIAL("SC9")+"'   AND  "
		cQuery1 := cQuery1 + "        C6_PRODUTO=B1_COD                         AND "
		cQuery1 := cQuery1 + "        C6_NUM+C6_ITEM =C9_PEDIDO+C9_ITEM AND "
		cQuery1 := cQuery1 + "        B1_LINREF      ='"+OP->Linha+"'             AND "
		cQuery1 := cQuery1 + "        C6_ENTREG  BETWEEN '"+Dtos(_FatIni)+"' AND '"+Dtos(_FatFim)+"' AND "
		cQuery1 := cQuery1 + "        C6_NUM          ='"+OP->Pedido+"'           AND "
		cQuery1 := cQuery1 + "        C6_QTDENT       < C6_QTDVEN                 AND "
		cQuery1 := cQuery1 + "        (C6_BLQ         =  ''  OR  C6_BLQ='N')      AND "
		cQuery1 := cQuery1 + "        C6_NUMOP        =''                         AND "
		cQuery1 := cQuery1 + "        (C9_BLEST      <>'10'  AND  C9_BLCRED<>'10')   AND "
		cQuery1 := cQuery1 + "  A.D_E_L_E_T_<>'*'  AND "
		cQuery1 := cQuery1 + "  B.D_E_L_E_T_<>'*'  AND "
		cQuery1 := cQuery1 + "  C.D_E_L_E_T_<>'*'  "
		cQuery1 := cQuery1 + "  GROUP  BY  C6_NUM,C6_ITEM "
		cQuery1 := cQuery1 + "  ORDER  BY  C6_NUM,C6_ITEM  "
		
		TCQuery cQuery1 NEW ALIAS "QSC6"
		dbSelectArea("QSC6")
		dbgotop()
		
		While ! Eof()
			
			If QSC6->TOTPAR<>0.00
				nEstru:=0
				cnomearq:=Estrut2(QSC6->PRODUTO,QSC6->TOTPAR,,,.T.)
				dbselectarea("ESTRUT")
				dbgotop()
				While !EoF()
					dbSelectArea("SB1")
					dbSetorder(1)
					Sb1->( DbSeek(xFilial("SB1")+ESTRUT->COMP) )
					If (Sb1->B1_Tipo=="MP")  .Or.   (Sb1->B1_Tipo=="PI")
						nPos := Ascan(aMP, {|aVal| aVal[1] == ESTRUT->COMP })
						If nPos==0
							_Qatu   :=0.00
							_SalPedi:=0.00
							_Qemp   :=0.00
							_EstSeg :=0.00
							
							If Mv_Par13==1
								_EstSeg :=CalcEstSeg(SB1->B1_EstFor)
							Endif
							
							cQuery1 := "SELECT SUM(B2_QATU) AS B2QATU, SUM(B2_QEMP) AS B2QEMP "
							cQuery1 := cQuery1 + "  FROM "+RetSqlName("SB2")+" A "
							cQuery1 := cQuery1 + "  WHERE B2_FILIAL = '"+XFILIAL("SB2")+"'  AND  "
							cQuery1 := cQuery1 + "        B2_COD    ='"+ESTRUT->COMP+"'     AND "
							cQuery1 := cQuery1 + "  A.D_E_L_E_T_<>'*' "
							
							TCQuery cQuery1 NEW ALIAS "QSB2"
							dbSelectArea("QSB2")
							dbgotop()
							If ! Eof()
								_Qatu := QSB2->B2QATU      // Saldo Atual
								_Qemp := QSB2->B2QEMP      // Empenho ref. OPs
							Endif
							QSB2->(dbCloseArea())
							
							
							_SalPedi:=0
							
							cQuery1 := "SELECT SUM(C7_QUANT-C7_QUJE) AS TOTPRO "
							cQuery1 := cQuery1 + "  FROM "+RetSqlName("SC7")+" A "
							cQuery1 := cQuery1 + "  WHERE C7_FILIAL     = '"+XFILIAL("SC7")+"'   AND  "
							cQuery1 := cQuery1 + "        C7_ENCER      =''                   AND "
							cQuery1 := cQuery1 + "        C7_PRODUTO    ='"+ESTRUT->COMP+"'   AND "
							cQuery1 := cQuery1 + "        C7_RESIDUO   <>'S'                  AND "
							cQuery1 := cQuery1 + "       (C7_QUJE      < C7_QUANT)            AND "
							cQuery1 := cQuery1 + "  A.D_E_L_E_T_<>'*' "
							
							TCQuery cQuery1 NEW ALIAS "QSC7"
							dbSelectArea("QSC7")
							dbgotop()
							If ! Eof()
								_SalPedi  :=QSC7->TOTPRO
							Endif
							QSC7->(dbCloseArea())
							
							aadd(aMP,{ESTRUT->COMP,ESTRUT->QUANT,_QATU,_SALPEDI,_QEMP,_ESTSEG})
						Else
							aMp[nPos,2] := aMp[nPos,2] + (ESTRUT->QUANT)
						Endif
					Endif
					dbSelectArea("Estrut")
					dbSkip()
				End
				FimEstrut2(Nil,cNomeArq)
			Endif
			dbSelectArea("QSC6")
			dbSkip()
		End
		QSC6->(dbCloseArea())
	Endif
	dbSelectarea("OP")
	dbskip()
End

RptStatus({|| ImpConsumo()})
Return


STATIC FUNCTION ImpConsumo()
Local I
CbTxt      	:=""
CbCont    	:=0
nOrdem   	:=0
Alfa       	:=0
Z          	:=0
M           :=0
tamanho  	:="M"
limite      :=220
titulo      :=STR0019 //"Impressao Necessidades"
cDesc1    	:=PADC(STR0019,74) //"Impressao Necessidades"
cDesc2    	:=""
cDesc3    	:=PADC(" ",74)
cCabec    	:=PADC(STR0020,27) //"Rel. Impressao Necessidades"
cCabPro   	:=""
cNatureza 	:=""
aReturn    	:= { STR0021, 1,STR0022, 1, 2, 1,"",1 } //"Especial"###"Administracao"
nomeprog 	:="CALOP01A"
cPerg       :=""
nLastKey  	:= 0
lContinua  	:=.T.
nLin        := 90
nCol        := 60
wnrel       := "CALOP01"
nTipo       := 18
m_pag     	:= 01
cCabec1  	:=STR0023 //" PRODUTO         DESCRICAO                     SLD ATUAL   SLD COMPRAS    PREV.NECES   QTD EMPENHO      EST.SEG      SLD NECES"
cCabec2  	:=""

wnrel:=SetPrint(cString,wnrel,""      ,Titulo,cDesc1,cDesc2,cDesc3,.T.)

If nLastKey = 27
	Return
Endif
SetDefault(aReturn, "SC2")

SetRegua(Reccount())


_TotAtual :=0.00
_TotComp  :=0.00
_TotNeces :=0.00
_TotEmp   :=0.00
_TotSeg   :=0.00

For I:= 1 to Len(aMP)
	_Requis :=(aMP[I,3]+aMP[I,4])-(aMP[I,2]+aMP[I,5]+aMP[I,6])
	_Imp      :=.T.
	
	If (Mv_Par12=2)  .And. (_Requis > 0)
		_Imp:=.F.
	Endif
	
	If _Imp
		If nLin > 55
			nLin:=Cabec(Titulo,cCabec1,cCabec2,NomeProg,Tamanho,nTipo)+1
		Endif
		
		dbSelectArea("SB1")
		dbSetorder(1)
		dbSeek(xFilial("SB1")+aMP[I,1],.F.)
		If Found()
			@ nLin , 01   PSAY aMP[I,1]                                                              // produto
			@ nLin , 17   PSAY SubStr(SB1->B1_Desc,1,25)
			@ nLin , 42   PSAY aMP[I,3]  Picture "@E 999,999,999.99"               //sld atual
			@ nLin , 56   PSAY aMP[I,4]  Picture "@E 999,999,999.99"               // sld compras
			@ nLin , 70   PSAY aMP[I,2]  Picture "@E 999,999,999.99"               //necessidade
			@ nLin , 84   PSAY aMP[I,5]  Picture "@E 999,999,999.99"               // empenho
			@ nLin , 98   PSAY aMP[I,6]  Picture "@E 999,999,999.99"               // estoque seguranca
			@ nLin , 112 PSAY _Requis    Picture "@E 999,999,999.99"               // necessidade
			nLin++
			
			_TotAtual :=_TotAtual+aMP[I,3]
			_TotComp  :=_TotComp +aMP[I,4]
			_TotNeces :=_TotNeces+aMP[I,2]
			_TotEmp   :=_TotEmp  +aMP[I,5]
			_TotSeg   := _TotSeg +aMP[I,6]
		Endif
	Endif
Next

If  Len(aMP) >0
	If nLin > 55
		nLin:=Cabec(Titulo,cCabec1,cCabec2,NomeProg,Tamanho,nTipo)+1
	Endif
	@ nLin , 01   PSAY STR0024 //"T O T A L"
	@ nLin , 42   PSAY _TotAtual   Picture "@E 999,999,999.99"               //sld atual
	@ nLin , 56   PSAY _TotComp    Picture "@E 999,999,999.99"               // sld compras
	@ nLin , 70   PSAY _TotNeces   Picture "@E 999,999,999.99"               //necessidade
	@ nLin , 84   PSAY _TotEmp     Picture "@E 999,999,999.99"               // empenho
	@ nLin , 98   PSAY _TotSeg     Picture "@E 999,999,999.99"               // estoque seguranca
Endif

SET DEVICE TO SCREEN

If aReturn[5] == 1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

Ms_Flush()

Return


TEMPLATE FUNCTION CALOP01C()
Processa({|| RunProc()})
Return

Static Function RunProc()
// Gera Ordem Producao
_DtInic :=Mv_Par01
_Plano  :=StrZero(Val(Mv_Par10),6)
_QtdAvan:=0
_FatIni :=Mv_par02
_FatFim :=Mv_par03
_CC     :=Mv_par14

dbSelectArea("SC2")
dbOrderNickname("SC2_PLANO")
dbSeek(xFilial("SC2")+_Plano,.F.)
If Found()
	MsgStop(STR0001+_Plano) //"Plano ja cadastrado:"
Else
	dbSelectArea("OP")
	ProcRegua(_QtdReg)
	dbgotop()
	While ! Eof()
		If Marked("OK")
			cQuery1 := "SELECT C6_NUM,C6_ITEM, SUM(C9_QTDLIB) AS TOTPAR, MAX(C6_ENTREG) AS ENTREG,MAX(B1_LE) AS LE, MAX(C6_PRODUTO) AS PRODUTO,MAX(B1_LOCPAD) AS LOCPAD,  "
			cQuery1 := cQuery1 + "MAX(B1_UM) AS UM, MAX(B1_TIPCONV) AS TIPCONV,MAX(B1_CONV) AS CONV  "
			cQuery1 := cQuery1 + "  FROM "+RetSqlName("SC6")+" A,"+RetSqlName("SB1")+" B, "+RetSqlName("SC9")+" C "
			cQuery1 := cQuery1 + "  WHERE C6_FILIAL        = '"+XFILIAL("SC6")+"'   AND  "
			cQuery1 := cQuery1 + "        B1_FILIAL        = '"+XFILIAL("SB1")+"'   AND  "
			cQuery1 := cQuery1 + "        C9_FILIAL        = '"+XFILIAL("SC9")+"'   AND  "
			cQuery1 := cQuery1 + "        C6_PRODUTO=B1_COD                         AND "
			cQuery1 := cQuery1 + "        C6_NUM+C6_ITEM =C9_PEDIDO+C9_ITEM AND "
			cQuery1 := cQuery1 + "        B1_LINREF      ='"+OP->Linha+"'             AND "
			cQuery1 := cQuery1 + "        C6_ENTREG  BETWEEN '"+Dtos(_FatIni)+"' AND '"+Dtos(_FatFim)+"' AND "
			cQuery1 := cQuery1 + "        C6_NUM          ='"+OP->Pedido+"'           AND "
			cQuery1 := cQuery1 + "        C6_QTDENT       < C6_QTDVEN                 AND "
			cQuery1 := cQuery1 + "        (C6_BLQ         =  ''  OR  C6_BLQ='N')      AND "
			cQuery1 := cQuery1 + "        C6_NUMOP        =''                         AND "
			cQuery1 := cQuery1 + "        (C9_BLEST      <>'10'  AND  C9_BLCRED<>'10')   AND "
			cQuery1 := cQuery1 + "  A.D_E_L_E_T_<>'*'  AND "
			cQuery1 := cQuery1 + "  B.D_E_L_E_T_<>'*'  AND "
			cQuery1 := cQuery1 + "  C.D_E_L_E_T_<>'*'  "
			cQuery1 := cQuery1 + "  GROUP  BY  C6_NUM,C6_ITEM "
			cQuery1 := cQuery1 + "  ORDER  BY  C6_NUM,C6_ITEM  "
			
			TCQuery cQuery1 NEW ALIAS "QSC6"
			dbSelectArea("QSC6")
			dbgotop()
			While ! Eof()
				_QtdLib	:=QSC6->TOTPAR
				
				If _QtdLib<>0.00
					_Sequen :="001"
					aVet:={}
					
					dbSelectarea("QSC6")
					_DtEntrega :=Ctod(SubStr(QSC6->Entreg,7,2)+"/"+SubStr(QSC6->Entreg,5,2)+"/"+SubStr(QSC6->Entreg,1,4))
					
					AADD(aVet,{"C2_FILIAL " ,xFilial("SC2"), Nil} )
					AADD(aVet,{"C2_NUM    " ,QSC6->C6_Num, Nil} )
					AADD(aVet,{"C2_ITEM   " ,QSC6->C6_Item, Nil} )
					AADD(aVet,{"C2_SEQUEN " ,"001", Nil} )
					AADD(aVet,{"C2_PRODUTO" ,QSC6->Produto, Nil} )
					AADD(aVet,{"C2_LOCAL  " ,QSC6->LOCPAD , Nil} )
					AADD(aVet,{"C2_QUANT  " ,_QtdLib      , Nil} )
					AADD(aVet,{"C2_UM     " ,QSC6->UM     , Nil} )
					AADD(aVet,{"C2_DATPRI " ,_DtInic, Nil} )
					AADD(aVet,{"C2_DATPRF " ,_DtEntrega, Nil} )
					AADD(aVet,{"C2_EMISSAO" ,_DtInic, Nil} )
					AADD(aVet,{"C2_PRIOR  " ,"500"    , Nil} )
					AADD(aVet,{"C2_DESTINA" ,"P", Nil} )
					AADD(aVet,{"C2_SEQPAI" ,"000" , Nil} )
					AADD(aVet,{"C2_IDENT" ,"P" , Nil} )
					AADD(aVet,{"C2_PEDIDO" ,QSC6->C6_Num    , Nil} )
					AADD(aVet,{"C2_ITEMPV" ,QSC6->C6_Item, Nil} )
					AADD(aVet,{"C2_QTSEGUM" , IIF(QSC6->TipConv=="M",_QtdLib*QSC6->Conv,_QtdLib/QSC6->Conv) , Nil} )
					AADD(aVet,{"C2_TPOP   " ,"F"      , Nil} )
					AADD(aVet,{"C2_GRADE" ,"N", Nil} )
					AADD(aVet,{"C2_PLANO" , _Plano, Nil} )
					AADD(aVet,{"C2_CC" , Alltrim(_CC), Nil} )
					AADD(aVet,{"AUTEXPLODE" ,"S"      , Nil} )
					
					lMsErroAuto	:=.F.

					MSExecAuto({|x,y| MATA650(x,y)},aVet,3)  //Inclusao

					dbSelectarea("QSC6")
					If  lMsErroAuto
						MsgStop(STR0025+QSC6->C6_Num+"-"+QSC6->C6_Item+"-"+_Sequen) //"Erro. Nao gerou a OP:"
						If _DtEntrega<ddatabase
							MsgStop(STR0026) //"Erro. Nao eh permitido cadastrar uma OP com data de entrega < database"
						Endif
						If _DtEntrega<_DtInic
							MsgStop(STR0027) //"Erro. Nao eh permitido cadastrar uma OP com data de entrega < data emissao"
						Endif
					Else
						cQuery1 := "UPDATE   "+RetSqlName("SC2")+"  SET C2_PLANO='" +_PLANO+"'"
						cQuery1 := cQuery1 + "  WHERE C2_FILIAL ='" +XFILIAL("SC2")+"'   AND  "
						cQuery1 := cQuery1 + "      C2_NUM   = '"+QSC6->C6_Num+"'     AND  "
						cQuery1 := cQuery1 + "      C2_ITEM  = '"+QSC6->C6_Item+"'    AND  "
						cQuery1 := cQuery1 + "      D_E_L_E_T_<>'*'  "
						TCSQLExec(cQuery1)
						
						cQuery1 := "UPDATE   "+RetSqlName("SD4")+"  SET D4_PLANO='" +_PLANO+"'"
						cQuery1 := cQuery1 + "  WHERE D4_FILIAL         ='" +XFILIAL("SD4")+"'   AND   "
						cQuery1 := cQuery1 + "      SubString(D4_OP,1,6)= '"+QSC6->C6_Num+"'  AND  "
						cQuery1 := cQuery1 + "      D_E_L_E_T_<>'*'  "
						TCSQLExec(cQuery1)
						
						dbSelectArea("QSC6")
						cQuery1 := "UPDATE "+RetSqlName("SC6")+"  SET C6_OP='01',C6_NUMOP='" +QSC6->C6_Num+"',"
						cQuery1 := cQuery1 +"C6_ITEMOP='"+QSC6->C6_Item+"',C6_OK=''"
						cQuery1 := cQuery1 + "  WHERE C6_FILIAL  ='" +XFILIAL("SC6")+"'  AND "
						cQuery1 := cQuery1 + "        C6_NUM     = '"+QSC6->C6_Num+"'    AND  "
						cQuery1 := cQuery1 + "        C6_ITEM    = '"+QSC6->C6_ITEM+"'   AND  "
						cQuery1 := cQuery1 + "      D_E_L_E_T_<>'*'  "
						
						TCSQLExec(cQuery1)
					Endif
				Endif
				dbSelectArea("QSC6")
				dbSkip()
			End
			
			QSC6->(dbCloseArea())
			
			dbSelectarea("OP")
			Reclock("OP",.F.)
			dbdelete()
			MsUnlock()
		Endif
		dbSelectarea("OP")
		IncProc(_QtdAvan++)
		dbskip()
	End
Endif

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Funcao    ≥PESQ01A     ∫Autor  ≥Pricila Premici   ∫ Data ≥  28/09/04   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Tela de Pesquisa                                           ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
TEMPLATE FUNCTION PESQ01A

Local cCampo	:= Space(40)  
Local aItens	:= {    STR0028							 } //"1. Pedido"
Local cCombo 	:= aItens[OP->(INDEXORD())]

@ 000,000 to 140,350 DIALOG oDlg Title STR0029 //"Pesquisa"
@ 010,005 COMBOBOX cCombo ITEMS aItens SIZE 165,44

@ 030,005 GET cCampo SIZE 165,10
@ 055,115 BMPBUTTON TYPE 1 ACTION Acha(cCombo,cCampo)
@ 055,147 BMPBUTTON TYPE 2 ACTION Close(oDlg)
Activate Dialog oDlg Centered
Return(.t.)                

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Funcao    ≥Acha        ∫Autor  ≥Pricila Premici   ∫ Data ≥  28/09/04   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Pesquisa no arquivo temporario                             ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function Acha(cCombo,cCampo)
Local nOrd := val(subs(cCombo,1,1))
DbSelectArea("OP")
DbSetOrder(nOrd) 
DbSeek(Alltrim(cCampo),.T.)  
DbSelectArea("OP")
Close(oDlg)
Return


STATIC FUNCTION  ValidPerg()
Local j, i
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs:={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01",STR0030,STR0030,STR0030,"mv_ch1","D",8, 0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Entrada/Producao ?"
AADD(aRegs,{cPerg,"02",STR0031,STR0031,STR0031,"mv_ch2","D",8, 0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Faturamento   De ?"
AADD(aRegs,{cPerg,"03",STR0032,STR0032,STR0032,"mv_ch3","D",8, 0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Faturamento  Ate ?"
AADD(aRegs,{cPerg,"04",STR0033,STR0033,STR0033,"mv_ch4","C",6, 0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Pedido        De ?"
AADD(aRegs,{cPerg,"05",STR0034,STR0034,STR0034,"mv_ch5","C",6, 0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Pedido        Ate?"
AADD(aRegs,{cPerg,"06",STR0035,STR0035,STR0035,"mv_ch6","C",6, 0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""}) //"Cod.Cliente   De ?"
AADD(aRegs,{cPerg,"07",STR0036,STR0036,STR0036,"mv_ch7","C",2, 0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Loja Cliente  De ?"
AADD(aRegs,{cPerg,"08",STR0037,STR0037,STR0037,"mv_ch8","C",6, 0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""}) //"Cod.Cliente  Ate ?"
AADD(aRegs,{cPerg,"09",STR0038,STR0038,STR0038,"mv_ch9","C",2, 0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Loja Cliente Ate ?"
AADD(aRegs,{cPerg,"10",STR0046,STR0046,STR0046,"mv_cha","C",6, 0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"11",STR0039,STR0039,STR0039,"mv_chb","C",35,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Linha  Ex:01,02, ?"
AADD(aRegs,{cPerg,"12",STR0040,STR0040,STR0040,"mv_chc","N",1, 0,0,"C","","mv_par12","Total","Total","Total","","",STR0041,STR0041,STR0041,"","","","","","","","","","","","","","","","","",""}) //"Lista Necessidade?"###"Negativa"
AADD(aRegs,{cPerg,"13",STR0042,STR0042,STR0042,"mv_chd","N",1, 0,0,"C","","mv_par13",STR0043,STR0043,STR0043,"","",STR0044,STR0044,STR0044,"","","","","","","","","","","","","","","","","",""}) //"Cons.Estoq Seg   ?"###"Sim"###"Nao"
AADD(aRegs,{cPerg,"14",STR0045,STR0045,STR0045,"mv_che","C",9, 0,0,"G","","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","CTT",""}) //"Centro Custo     ?"

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next

dbSelectArea(_sAlias)
Return

