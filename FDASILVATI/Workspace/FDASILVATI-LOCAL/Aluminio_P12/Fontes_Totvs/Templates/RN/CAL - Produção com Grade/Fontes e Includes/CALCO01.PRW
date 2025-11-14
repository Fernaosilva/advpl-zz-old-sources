#INCLUDE "CALCO01.ch"
#INCLUDE "TOPCONN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CALCO01  ³ Autor ³ Rogerio Faro          ³ Data ³ 25/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Acompanhamento de Compras                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Departamento de Compras                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function CALCO01()
LOCAL oDlg,oEmp,oQual,oQual2,oUsado,nUsado,oChk1
LOCAL oOk := LoadBitmap( GetResources(), "LBOK")
LOCAL oNo := LoadBitmap( GetResources(), "LBNO")
LOCAL cVarQ := cVarQ2:="  "
LOCAL nOk := 0, GetList := {}, nControle, cFile
LOCAL cCadastro:= STR0001 //"REL CONSUMO"
cPerg := "OPCO01"

CHKTEMPLATE("CAL")

GeraX1()
agrupo:={}
dbSelectArea("SBM")
dbSeek(xFilial("SBM"))
While !Eof() .AND. BM_FILIAL == xFilial("SBM")   // Eliminar os codigos fixo p/ template e testar se nao tiver grupos cadastrados
		cCapital := OemToAnsi(Capital(BM_DESC))
		AADD(aGrupo,{.F.,SubStr(BM_GRUPO,1,5)+" "+cCapital})
	dbSkip()
End


DEFINE MSDIALOG oDlg TITLE cCadastro From 145,0 To 445,628 OF oMainWnd PIXEL
@ 05,010 LISTBOX oQual2 VAR cVarQ2 Fields HEADER "",OemToAnsi(STR0002)  SIZE 200,140 ON DBLCLICK (aGrupo:=CA710Troca(oQual2:nAt,aGrupo),oQual2:Refresh()) ON RIGHT CLICK ListBoxAll(nRow,nCol,@oQual2,oOk,oNo,@aGrupo) NOSCROLL OF oDlg  PIXEL //"Grupos de Material"
oQual2:SetArray(aGrupo)
oQual2:bLine := { || {If(aGrupo[oQual2:nAt,1],oOk,oNo),aGrupo[oQual2:nAt,2]}}
DEFINE SBUTTON FROM 137,220 TYPE 5 ACTION Pergunte(cPerg,.T.) ENABLE OF oDlg
DEFINE SBUTTON FROM 137,254 TYPE 1 ACTION CImpressao()        ENABLE OF oDlg
DEFINE SBUTTON FROM 137,284 TYPE 2 ACTION oDlg:End()          ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg CENTERED




Static Function CImpressao()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o SetPrint                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cString   	:= "SC2"
cTitulo		:= STR0003 //"Acompanhamento de Compras"
Wnrel		:= "CALCO01"
cDesc1  	:= STR0004 //"Emite Acompanhamento de Compras"
cDesc2  	:= ""
cDesc3  	:= ""
lHabilDict	:= .F.
aOrdemIndex := NIL
lHabilCompr	:= .T.
cTamRelato	:= "G"
aReturn  := { STR0005, 1,STR0006, 2, 2, 1,"",0 } //"Especial"###"Administracao"
nLastKey    := 0
//                        1         2         3         4         5         6         7         8         9         0         1         2         3
//              012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567
cCabec1		:= "                                                                                                                 Saldo            Reserva       Reserva          Pendencia               Total      Grupo"
cCabec2		:= STR0007 //"Codigo          Descricao                            Cor                 Tamanho              UM          Almoxarifado       Planejamento      Producao             Compra"
NomeProg	:= "CALCO01"
nTipo		:= 15                                                              // B2_QATU         aMP          eMPENHO       SALPEDI
nLin 		:= 80
m_pag      	:= 01
lAbortPrint := .F.


Pergunte(cPerg,.F.)

WNREL := SetPrint(cString,NomeProg,,@cTitulo,cDesc1,cDesc2,cDesc3,lHabilDict,aOrdemIndex,lHabilCompr,cTamRelato)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

RptStatus({|| CImp()},cTitulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ cImp     ³ Autor ³  Rogerio Faro         ³ Data ³ 25/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicio da Impressao                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CImp()
Local _I, I                      
cTab_Cor := GetMV("MV_TABCOR")
cTam_MP  := GetMv("MV_TAMMP")
_LocInd  :=GetMV("MV_LOCPROC")
_Grupos  :="("

For _I:=1 to Len(aGrupo)
	If aGrupo[_I,1]
		_Grupos:=_Grupos+"'"+SubStr(aGrupo[_I,2],1,4)+"',"
	Endif
Next 
  
If _Grupos == "("
	_Grupos := "('    ',"
Endif

_Grupos:=SubStr(_Grupos,1,Len(_Grupos)-1)+")"


// CALCULA MP ON-LINE
// PARTE 1. Consulta produtos acabados nos pedidos em aberto

cSql := "SELECT SC6.C6_PRODUTO,SUM(SC6.C6_QTDVEN-SC6.C6_QTDENT) AS QUANPEN "
cSql += "FROM " + RetSQLName("SC6") + " SC6, "+ RetSQLName("SC5") + " SC5 "
cSql += "WHERE SC6.C6_FILIAL = '" + XFILIAL("SC6") + "' AND "
cSql += "      SC5.C5_FILIAL = '" + XFILIAL("SC5") + "' AND "
cSql += "SC6.C6_NUM BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' AND "
cSql += "SC6.C6_PRODUTO BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' AND "
cSql += "SC5.C5_TIPO     	= 'N' AND "
cSql += "SC5.C5_NUM      	= SC6.C6_NUM AND "
cSql += "SC6.C6_NUMOP    	= ''  AND "
cSql += "SC6.C6_NOTA     	= ''  AND "
cSql += "SC6.C6_CANCEL<>'S'       AND "
cSql += "SC6.D_E_L_E_T_ 	<> '*' AND "
cSql += "SC5.D_E_L_E_T_ 	<> '*' "
cSql += "GROUP BY C6_PRODUTO"

TCQUERY cSql NEW ALIAS "PED"

aMP   := {}      // {codigo,qtde}

DbSelectArea("PED")
DbGoTop()
WHILE !EOF()
	// le estrutura do pa, para verificar mps utilizadas
	nEstru:=0
	cnomearq:=Estrut2(PED->C6_PRODUTO,PED->QUANPEN,,,.T.)
	Dbselectarea("ESTRUT")
	Dbgotop()
	WHILE !EOF()
		SB1->( DbSeek(xFilial("SB1")+ESTRUT->COMP) )
		IF ((SB1->B1_TIPO=="MP") .OR. (SB1->B1_TIPO=="PI")) .And. (SB1->B1_Grupo$_Grupos)
			nPos := Ascan(aMP, {|aVal| aVal[1] == ESTRUT->COMP })
			IF nPos==0
				aadd(aMP,{ESTRUT->COMP,ESTRUT->QUANT,SB1->B1_DESC})   // qtde utilizada para pa
			ELSE
				aMp[nPos,2] := aMp[nPos,2] + (ESTRUT->QUANT)
			ENDIF
		ENDIF
		DBSKIP()
	END
	
	FimEstrut2(Nil,cNomeArq)
	DbSelectArea("PED")
	DBSKIP()
END
DbSelectArea("PED")
DbCloseArea()


// PARTE 3. Consulta o saldo dos produtos ( mp )  nos pedidos de compra

cSql := "SELECT C7_PRODUTO,SUM(SC7.C7_QUANT-SC7.C7_QUJE) AS SALPEDI "
cSql += "FROM " + RetSQLName("SC7") + " SC7, "+ RetSQLName("SB1") + " SB1 "
cSql += "WHERE SC7.C7_FILIAL = '" + XFILIAL("SC7") + "' AND "
cSql += "SB1.B1_FILIAL = '" + XFILIAL("SB1") + "' AND "
cSql += "SC7.C7_RESIDUO <>'S' AND "
cSql += "SC7.C7_QUJE < SC7.C7_QUANT   AND "
cSql += "SC7.C7_PRODUTO = SB1.B1_COD  AND "
cSql += "SB1.B1_GRUPO IN "+_GRUPOS+"  AND "
cSql += "SC7.D_E_L_E_T_ <> '*' AND "
cSql += "SB1.D_E_L_E_T_ <> '*' "
cSql += "GROUP BY C7_PRODUTO"

TCQUERY cSql NEW ALIAS "SPED"

aSldPed   := {}      // {codigo,qtde}

DbSelectArea("SPED")
DbGoTop()
WHILE !EOF()
	nPos := Ascan(aSldPed, {|aVal| aVal[1] == SPED->C7_PRODUTO})
	IF nPos==0
		aadd(aSldPed,{SPED->C7_PRODUTO,SPED->SALPEDI}) // qtde utilizada para qtde de pa pendente
	ENDIF
	
	DbSelectArea("SPED")
	DBSKIP()
END

DbSelectArea("SPED")
DbCloseArea()


cSql := "SELECT D4_COD,SUM(SD4.D4_QUANT) AS SALEMP "
cSql += "FROM " + RetSQLName("SD4") + " SD4, "+ RetSQLName("SB1") + " SB1 "
cSql += "WHERE SD4.D4_FILIAL = '" + XFILIAL("SD4") + "' AND "
cSql += "SB1.B1_FILIAL = '" + XFILIAL("SB1") + "' AND "
cSql += "SD4.D4_ENTREG <>'S' AND "
cSql += "SD4.D4_COD    = SB1.B1_COD   AND "
cSql += "SB1.B1_GRUPO IN "+_GRUPOS+"  AND "
cSql += "SD4.D_E_L_E_T_ <> '*'        AND "
cSql += "SB1.D_E_L_E_T_ <> '*' "
cSql += "GROUP BY D4_COD"

TCQUERY cSql NEW ALIAS "SEMP"

aSldEmp := {}      // {codigo,qtde}

DbSelectArea("SEMP")
DbGoTop()
WHILE !EOF()
	nPos := Ascan(aSldEmp, {|aVal| aVal[1] == SEMP->D4_Cod})
	If nPos==0
		aadd(aSldEmp,{SEMP->D4_COD,SEMP->SALEMP}) // qtde utilizada para qtde de pa pendente
	Endif
	
	DbSelectArea("SEMP")
	DBSKIP()
END

DbSelectArea("SEMP")
DbCloseArea()

aIMPDAD:={}
For I:=1 to 2
	If I==1
		_Tipo:="MP"
	Else
		_Tipo:="PI"
	Endif
	dbSelectArea("SB1")
	dbSetorder(2)  //b1_filial+b1_tipo
	dbSeek(xFilial("SB1")+_Tipo,.F.)
	While ! Eof() .And. SB1->B1_Filial==xFilial("SB1") .And.;
		SB1->B1_Tipo  ==_Tipo
		If (SB1->B1_Cod >= Mv_Par03) .And. (SB1->B1_Cod <= Mv_Par04) .And.;
			(SB1->B1_Grupo$_Grupos)
			_ResPlan:=0
			_SalPedi:=0
			_B2_QEMP:=0
			_b1_cor := space(10)
			_b1_tam := space(15)
			
			nPos := Ascan(aMP, {|aVal| aVal[1] == SB1->B1_Cod })
			IF nPos<>0
				_ResPlan:= aMp[nPos,2]
			ENDIF
			
			nPos := Ascan(aSldPed, {|aVal| aVal[1] == SB1->B1_Cod })
			IF nPos<>0
				_SalPedi:= aSldPed[nPos,2]
			ENDIF
			
			nPos := Ascan(aSldEmp, {|aVal| aVal[1] == SB1->B1_Cod })
			IF nPos<>0
				_B2_QEMP := aSldEmp[nPos,2]
			ENDIF
			
			_B2_QATU 	:= 0
			_B2_TOTAL	:= 0
			
			dbselectarea("SB2")
			dbsetorder(1)
			dbseek(XFILIAL("SB2")+SB1->B1_Cod+SB1->B1_LocPad,.F.)
			If Found()
				_B2_QATU :=SB2->B2_QATU
			Endif
			
			IF !EMPTY(SUBSTR(SB1->B1_COD,8,3)) .AND. SUBSTR(SB1->B1_COD,8,3) # "000"
				_b1_cor := SUBSTR(Posicione("SBV",1,xfilial("SBV")+cTab_Cor+SUBSTR(SB1->B1_COD,8,3),"BV_DESCRI"),1,15)
			ENDIF
			
			IF !EMPTY(SUBSTR(SB1->B1_COD,11,2)) .AND. SUBSTR(SB1->B1_COD,11,2) # "00"
				_b1_tam := Alltrim(SUBSTR( Posicione("SBV",1,xfilial("SBV")+cTam_MP+SUBSTR(SB1->B1_COD,11,2),"BV_DESCRI"),4,15))
			ENDIF
					
			_B2_TOTAL:= ((_B2_QATU-_ResPlan-_B2_QEMP)+_SALPEDI)
			
			If (_B2_QATU<>0) .OR. (_RESPLAN<>0) .Or. (_B2_QEMP<>0) .Or. (_SALPEDI<>0)
				AADD(aIMPDAD,{SB1->B1_Cod,SubStr(SB1->B1_Desc,1,35),_b1_cor,SB1->B1_UM,_B2_QATU,_RESPLAN,_B2_QEMP,_SALPEDI,_B2_TOTAL,_b1_tam,SB1->B1_Grupo})
			Endif
		Endif
		dbSelectArea("SB1")
		dbSkip()
	End
Next

aSort(aIMPDAD,,, { |x, y| x[2]+x[10] < y[2]+y[10]} )

SetRegua(len(aIMPDAD))
For I:=1 to Len(aIMPDAD)
	If lAbortPrint
		@nLin,00 PSAY STR0008 //"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	If nLin >= 60
		nLin:=Cabec(cTitulo,cCabec1,cCabec2,NomeProg,cTamRelato,nTipo)+1
	Endif
	
	@ nLin,001 PSAY  aIMPDAD[I,1]
	@ nLin,016 PSAY  aIMPDAD[I,2]                       //_b1_desc
	@ nLin,053 PSAY  aIMPDAD[I,3]
	@ nLin,074 PSAY  aIMPDAD[I,10]
	@ nLin,094 PSAY  aIMPDAD[I,4]
	@ nLin,105 PSAY  aIMPDAD[I,5]     PICTURE "@E 99,999,999.99" 		// SALDO ALMOX.
	@ nLin,124 PSAY  aIMPDAD[I,6]     PICTURE "@E 99,999,999.99"     	// RES. PLAN.  , pedidos em aberto do SC6
	@ nLin,138 PSAY  aIMPDAD[I,7]     PICTURE "@E 99,999,999.99"	    	// RES.PRODUCAO
	@ nLin,157 PSAY  aIMPDAD[I,8]     PICTURE "@E 99,999,999.99" 		// PEND COMPRA
	@ nLin,177 PSAY  aIMPDAD[I,9]     PICTURE "@E 99,999,999.99"     	// TOTAL
	@ nLin,200 PSAY  aIMPDAD[I,11]                                    	// GRUPO
	nLin++
	IncRegua(I)
Next

SET DEVICE TO SCREEN

If aReturn[5] == 1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GeraX1   ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas incluindo-as caso nao existam        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Uso Generico.                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraX1()
Local i, j
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs:={}

AADD(aRegs,{cPerg,"01",STR0009,STR0009,STR0009,"mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Do Pedido        ?"
AADD(aRegs,{cPerg,"02",STR0010,STR0010,STR0010,"mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Ate o Pedido     ?"
AADD(aRegs,{cPerg,"03",STR0011,STR0011,STR0011,"mv_ch3","C",12,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""}) //"Do Produto       ?"
AADD(aRegs,{cPerg,"04",STR0012,STR0012,STR0012,"mv_ch4","C",12,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""}) //"Ate o  Produto   ?"
AADD(aRegs,{cPerg,"05",STR0013,STR0013,STR0013,"mv_ch5","D",08,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Dt Entrega De    ?"
AADD(aRegs,{cPerg,"06",STR0014,STR0014,STR0014,"mv_ch6","D",08,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Dt Entrega Ate   ?"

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


User Function EstrutEsp(cProduto,nQuant)
LOCAL nRegi:=0,nQuantItem:=0
LOCAL nRecno

dbSelectArea("SG1")
dbSetOrder(1)
dbSeek(xFilial("SG1")+cProduto)
While !Eof() .And. G1_FILIAL+G1_COD == xFilial("SG1")+cProduto
	nRegi:=Recno()
	If G1_COD != G1_COMP
		dbSelectArea("SB1")
		dbSetOrder(1)
		dbSeek(xFilial("SB1")+SG1->G1_COD)
		nQBase := B1_QB
		
		dbSelectArea("SG1")
		nG1Quant := G1_QUANT
		
		If G1_FIXVAR $ " V"
			If SubStr(G1_COMP,1,3)<>"MOD"
				nQuantItem := (nQuant * nG1Quant) + ((G1_PERDA * (nQuant * nG1Quant)) / 100)
			EndIf
			nQuantItem := nQuantItem / Iif(nQBase <= 0,1,nQBase)
		Else
			If SubStr(G1_COMP,1,3)<>"MOD"
				nQuantItem := nG1Quant + ((G1_PERDA * nG1Quant) / 100)
			EndIf
		Endif
		nQuantItem:=Round(nQuantitem,nDecimal)
		
		dbSelectArea("SB1")
		dbSetOrder(1)
		dbSeek(xFilial("SB1")+SG1->G1_COMP,.F.)
		If Found() .And. SB1->B1_Tipo=="MP"
			nPos := Ascan(aMP, {|aVal| aVal[1] == SG1->G1_COMP })
			IF nPos==0
				aadd(aMP,{SG1->G1_COMP,nQuantItem})
			ELSE
				aMp[nPos,2] := aMp[nPos,2] + nQuantItem
			ENDIF
		Endif
		dbSelectArea("SG1")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existe sub-estrutura                                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nRecno:=Recno()
		IF dbSeek(xFilial()+G1_COMP)
			U_EstrutEsp(G1_COD,nQuantItem)
		Endif
	EndIf
	dbGoto(nRegi)
	dbSkip()
End
Return



User Function EstruFt2(_ProdPai,_Qtd,_Pedido,_ItemPv,_Opc)
Local I

If _Opc            // .t. inclusao, alteracao .f. exclusao
	nEstru:=0
	cnomearq:=Estrut2(_ProdPai,_Qtd,,,.T.)
	aMP2:={}
	dbSelectarea("ESTRUT")
	dbGotop()
	While !EoF()
		SB1->( DbSeek(xFilial("SB1")+ESTRUT->COMP) )
		If SB1->B1_TIPO=="MP"
			_Local:=IIf(SB1->B1_Apropri=="I",GetMV("MV_LOCPROC"),SB1->B1_LocPad)
			nPos  := Ascan(aMP, {|aVal| aVal[1] == ESTRUT->COMP })
			If nPos==0
				aadd(aMP,{ESTRUT->COMP,ESTRUT->QUANT,_Local})
			Else
				aMp[nPos,2] := aMp[nPos,2] + (ESTRUT->QUANT)
			Endif
			nPos  := Ascan(aMP2, {|aVal| aVal[1] == ESTRUT->COMP })
			If nPos==0
				aadd(aMP2,{ESTRUT->COMP,ESTRUT->QUANT,_Local})
			Else
				aMp2[nPos,2] := aMp2[nPos,2] + (ESTRUT->QUANT)
			Endif
		Endif
		dbSkip()
	End
	
	FimEstrut2(Nil,cNomeArq)
	
	dbSelectArea("LAO")
	dbSetorder(1)
	dbSeek(xFilial("LAO")+_Pedido+_ItemPV,.F.)
	While ! Eof() .And. LAO->LAO_Filial   ==xFilial("LAO")  .And.;
		LAO->LAO_Pedido==_Pedido         .And.;
		LAO->LAO_Item    ==_ItemPV
		Reclock("LAO",.F.)
		dbdelete()
		MsUnlock()
		dbSkip()
	End
	
	For I:=1 to Len(aMP2)
		dbSelectArea("LAO")
		Reclock("LAO",.T.)
		LAO->LAO_Filial    :=xFilial("LAO")
		LAO->LAO_Cod     :=aMP2[I,1]
		LAO->LAO_Local   :=aMP2[I,3]
		LAO->LAO_OP      :=""
		LAO->LAO_Data    :=ddatabase
		LAO->LAO_QtdeOr  :=aMP2[I,2]
		LAO->LAO_Trt     :=""
		LAO->LAO_QtSegu  :=0
		LAO->LAO_Plano   :=""
		LAO->LAO_Pedido  :=_Pedido
		LAO->LAO_Item    :=_ItemPV
		MsUnlock()
	Next
Endif

Return