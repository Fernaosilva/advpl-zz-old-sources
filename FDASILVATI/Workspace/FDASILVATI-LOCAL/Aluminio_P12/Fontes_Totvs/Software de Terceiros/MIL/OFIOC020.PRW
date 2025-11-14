// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 32     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#Include "protheus.ch"
#Include "OFIOC020.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ OFIOC020 º Autor ³ Andre Luis Almeida º Data ³  20/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Consulta/Calcula Juros - Contas a Receber SE1              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MIL                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIOC020(cCliente,cLoja)

Private aRotina   := MenuDef()
Private cCadastro := OemToAnsi(STR0001)
Private lA1_IBGE  := If(SA1->(FieldPos("A1_IBGE"))#0,.t.,.f.)
If cCliente # NIL .And. cLoja # NIL
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek( xFilial("SA1") + cCliente + cLoja )
	Processa( {|| FS_M_CJRCAL() } )
Else
	mBrowse(06,01,22,75,"SA1")
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |FS_M_CJRCALº Autor ³Andre Luis Almeida  º Data ³  20/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Visualizar                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³Solic.³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Otavio	   ³25/05/09³      ³Alteracao da descricao da coluna do        ³±±
±±³			   ³		³	   ³listbox ao se consultar um titulo:		   ³±±
±±³	           ³		|      ³retirado nome do banco, inserido descricao ³±±
±±³			   ³		³	   ³da carteira.                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function FS_M_CJRCAL()
Local aObjects  := {} , aPos := {} , aInfo := {}
Local aSizeHalf := MsAdvSize(.f.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Local nCol := 0
Local cTipoJur := GetMv("MV_JURTIPO")
Local cTitCampo1 := ""
Local cTitCampo2 := ""
Local nVMulta    := 0

Private aCamposObs := {"",""}
Private aTitAbe := {}
Private aTitPag := {}
Private xCol    := {}
Private cCliente:= ""
Private nDias   := 0
Private nJuros  := 0
Private nQtdAbe := 0
Private nValAbe := 0
Private nQtdAVe := 0
Private nValAVe := 0
Private nQtdAtr := 0
Private nValAtr := 0
Private nQtdPag := 0
Private nValPag := 0
Private nQtdTot := 0
Private nValTot := 0
Private nValAJr := 0
Private nPergJur:= 0
Private nPergMul:= 0
Private dPergDat:= dDataBase
Private nContador:= 0
Private oOk     := LoadBitmap( GetResources(), "LBTIK" )
Private oNo     := LoadBitmap( GetResources(), "LBNO" )
Private lMarcarA:= .f.
Private lMarcarP:= .f.
Private aSN     := {OemToAnsi(STR0004),OemToAnsi(STR0005)}
Private cRecibo := STR0004
Private lNroEnd := .f.
Private nOpca   := 0
Private cQAlias := "SQLSE1"
Private cQAlAux := "SQLSE5"
Private cQuery  := ""
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("A1_NUMERO")
	lNroEnd  := .t.
EndIf

aInfo := { aSizeHalf[ 1 ], aSizeHalf[ 2 ],aSizeHalf[ 3 ] ,aSizeHalf[ 4 ], 3, 3 } // Tamanho total da tela 100%
// Configura os tamanhos dos objetos
aObjects := {}
AAdd( aObjects, { 0, 18, .T. , .F. } ) // Topo
AAdd( aObjects, { 0, 50, .T. , .T. } ) // ListBox 1
AAdd( aObjects, { 0, 50, .T. , .T. } ) // ListBox 2
AAdd( aObjects, { 0, 27, .T. , .F. } ) // Rodape
aPos := MsObjSize( aInfo, aObjects )

cOBS1 := STR0006+STR0007
cOBS2 := STR0008+STR0009+STR0010+STR0011+Transform(GetMv("MV_JUROS"),"@E 99.9999")+STR0012

DEFINE MSDIALOG oDlgPergJur TITLE STR0013 From 5,25 to 20,90     of oMainWnd

@ 015,012 SAY STR0014 OF oDlgPergJur SIZE 175,10 PIXEL COLOR CLR_BLACK
@ 013,187 MSCOMBOBOX oSN VAR cRecibo ITEMS aSN SIZE 23,08 OF oDlgPergJur PIXEL COLOR CLR_HBLUE

@ 028,012 SAY STR0015 OF oDlgPergJur SIZE 95,10 PIXEL COLOR CLR_BLACK
@ 026,069 MSGET oPergJur VAR nPergJur PICTURE "@E 99,999.9999" SIZE 43,4 OF oDlgPergJur PIXEL COLOR CLR_HBLUE WHEN cRecibo == STR0004
@ 026,170 MSGET oPergDat VAR dPergDat VALID dPergDat >= dDataBase PICTURE "@D" SIZE 40,4 OF oDlgPergJur PIXEL COLOR CLR_HBLUE WHEN cRecibo == STR0004
@ 028,114 SAY ("%     "+STR0016) OF oDlgPergJur SIZE 90,10 PIXEL COLOR CLR_BLACK

@ 041,012 SAY STR0102 OF oDlgPergJur SIZE 95,10 PIXEL COLOR CLR_BLACK
@ 039,069 MSGET oPergJur VAR nPergMul PICTURE "@E 99,999.9999" SIZE 43,4 OF oDlgPergJur PIXEL COLOR CLR_HBLUE WHEN cRecibo == STR0004
@ 041,114 SAY ("%     ") OF oDlgPergJur SIZE 90,10 PIXEL COLOR CLR_BLACK

@ 065,012 SAY cOBS1 OF oDlgPergJur SIZE 230,20 PIXEL COLOR CLR_BLACK
@ 075,012 SAY cOBS2 OF oDlgPergJur SIZE 230,30 PIXEL COLOR CLR_BLACK

DEFINE SBUTTON FROM 022,216 TYPE 1 ACTION ( nOpca:=1 , oDlgPergJur:End()) ENABLE OF oDlgPergJur PIXEL

@ 007,008 TO 052,213 LABEL "" OF oDlgPergJur PIXEL  //caixa 1
@ 010,213 TO 045,249 LABEL STR0017 OF oDlgPergJur PIXEL  //caixa botao CONFIRMAR OK

@ 057,008 TO 107,249 LABEL STR0018 OF oDlgPergJur PIXEL  //caixa 2 OBS

ACTIVATE MSDIALOG oDlgPergJur CENTER

If nOpca == 1
	
	cNomeCli := Alltrim(left(SA1->A1_NOME,15)) + "..."
	If dPergDat < dDataBase
		dPergDat := dDataBase
	EndIf
	
	cQuery := "SELECT * FROM "+RetSqlName("SE1")+" SE1 WHERE SE1.E1_FILIAL='"+xFilial("SE1")+"' AND "
	cQuery += "SE1.E1_CLIENTE='"+SA1->A1_COD+"' AND SE1.E1_LOJA='"+SA1->A1_LOJA+"' AND SE1.D_E_L_E_T_=' ' "
	If ExistBlock("OFC020SQL")
		cQuery := ExecBlock("OFC020SQL",.f.,.f.,{cQuery})
	EndIf
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlias , .F., .T. )
	Do While !( cQAlias )->( Eof() )
		
		nQtdTot++
		nValTot+= ( cQAlias )->( E1_VALOR )
		
		nJurMes := 0
		If cRecibo == STR0004
			If nPergJur == 0
				DbSelectArea("SEE")
				DbSetOrder(1)
				If DbSeek(xFilial("SEE") + ( cQAlias )->( E1_PORTADO ) , .F. )
					If SEE->(FieldPos("EE_JURMES")) # 0
						nJurMes := SEE->EE_JURMES
					Else
						nJurMes := GetMv("MV_JUROS")/100
					EndIf
				Else
					nJurMes := GetMv("MV_JUROS")/100
				EndIf
			Else
				nJurMes := nPergJur/100
			EndIf
		Else
			nJurMes := 0
		EndIf
     
      nPMulta := nPergMul/100
      
      nMulti := 1               
		If ( cQAlias )->( E1_TIPO ) $ (MVABATIM + "|COF|CSL|CSS|INS|IRF|ISS|PIS")
		
	        nMulti := -1 
	        nJuros := 0
	        nPMulta := 0
			  nVMulta := 0
           
		Endif

		cIdeTit := ( cQAlias )->( E1_PREFORI ) + " " + ( cQAlias )->( E1_NUM ) + "-" + ( cQAlias )->( E1_PARCELA ) + " " + ( cQAlias )->( E1_TIPO )

		If ( cQAlias )->( E1_SALDO ) > 0
			DbSelectArea("SX5")
			DbSetOrder(1)
			DbSeek(xFilial("SX5")+"07"+( cQAlias )->( E1_SITUACA ))
			If !( cQAlias )->( E1_TIPO ) $ (MVABATIM + "|COF|CSL|CSS|INS|IRF|ISS|PIS")
				nQtdAbe++
				nValAbe+= ( cQAlias )->( E1_SALDO )
				nDias := ( stod(( cQAlias )->( E1_VENCTO )) - dPergDat )
				If nDias < 0
					nQtdAtr++
					nValAtr+= ( cQAlias )->( E1_SALDO )
				
					If cTipoJur == "S" // Simples
						nJuros:= ( (-1) * nDias *( nJurMes * ( cQAlias )->( E1_SALDO ) ) /30 )
					Else // Composto
						nJuros:= (( (1 + nJurmes ) ^ (nDias*(-1) /30))-1 ) * ( cQAlias )->( E1_SALDO )
					Endif
					
               nVMulta:= nPMulta * ( cQAlias )->( E1_SALDO )
					nValAJr+= ( cQAlias )->( E1_SALDO ) + Val(str(nJuros,12,2)) + nVMulta
					
				Else
					nQtdAVe++
					nValAVe+= ( cQAlias )->( E1_SALDO )
					nJuros:= 0 
					nVMulta:= 0
					
				EndIf
			EndIf
			aCamposObs := {"",""}
			If ExistBlock("OFC020CPO")
				aCamposObs := ExecBlock("OFC020CPO",.f.,.f.,{"1"})
				cTitCampo1 := aCamposObs[1]
			Endif
			Aadd( aTitAbe , { cIdeTit  , stod(( cQAlias )->( E1_EMISSAO )) , stod(( cQAlias )->( E1_VENCTO )) , nDias , ( cQAlias )->( E1_VALOR ) * nMulti , ( cQAlias )->( E1_SALDO ) * nMulti , Val(str(nJuros,12,2)) , ( cQAlias )->( E1_PORTADO ) + " " + ( cQAlias )->( E1_SITUACA ) + "-" +  X5Descri(), .f. , IIf(!Empty(cTitCampo1),&(aCamposObs[2]),"") , ( cQAlias )->( E1_NUM )+( cQAlias )->( E1_PARCELA ) , Val(str(nVMulta,12,2)) } )
		
		Else
			DbSelectArea("SX5")
			DbSetOrder(1)
			DbSeek(xFilial("SX5")+"07"+( cQAlias )->( E1_SITUACA ))
			dDtPagto := stod(( cQAlias )->( E1_BAIXA ))
			cSE5Banc := ""
			cSE5Baix := ""
			If !( cQAlias )->( E1_TIPO ) $ (MVABATIM + "|COF|CSL|CSS|INS|IRF|ISS|PIS")
				nQtdPag++
				nValPag += ( cQAlias )->( E1_VALOR )
				cQuery := "SELECT SE5.E5_BANCO , SE5.E5_DTDISPO , SE5.E5_MOTBX FROM "+RetSqlName("SE5")+" SE5 WHERE SE5.E5_FILIAL='"+xFilial("SE5")+"' AND "
				cQuery += "SE5.E5_PREFIXO='"+( cQAlias )->( E1_PREFIXO )+"' AND SE5.E5_NUMERO='"+( cQAlias )->( E1_NUM )+"' AND "
				cQuery += "SE5.E5_PARCELA='"+( cQAlias )->( E1_PARCELA )+"' AND SE5.E5_TIPO='"+( cQAlias )->( E1_TIPO )+"' AND "
				cQuery += "SE5.E5_TIPODOC='VL' AND SE5.D_E_L_E_T_=' ' "
				dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlAux , .F., .T. )
				Do While !( cQAlAux )->( Eof() )
					dDtPagto := stod(( cQAlAux )->( E5_DTDISPO ))
					cSE5Banc := ( cQAlAux )->( E5_BANCO )
					cSE5Baix := ( cQAlAux )->( E5_MOTBX )
					( cQAlAux )->( DbSkip() )
				EndDo
				( cQAlAux )->( dbCloseArea() )
				nDias := ( stod(( cQAlias )->( E1_VENCTO )) - dDtPagto )
				nJuros:= ( ( cQAlias )->( E1_VALOR ) - ( cQAlias )->( E1_DESCONT ) + ( cQAlias )->( E1_MULTA ) + ( cQAlias )->( E1_JUROS ) + ( cQAlias )->( E1_CORREC ) )
			Endif
			aCamposObs := {"",""}
			If ExistBlock("OFC020CPO")
				aCamposObs := ExecBlock("OFC020CPO",.f.,.f.,{"2"})
				cTitCampo2 := aCamposObs[1]
			Endif
			Aadd( aTitPag , { cIdeTit , stod(( cQAlias )->( E1_EMISSAO )) , stod(( cQAlias )->( E1_VENCTO )) , dDtPagto , nDias , ( cQAlias )->( E1_VALOR ) * nMulti , nJuros , cSE5Banc +" "+ cSE5Baix + ( cQAlias )->( E1_SITUACA ) + "-" +  X5Descri() , .f. , IIf(!Empty(cTitCampo2),&(aCamposObs[2]),"") , ( cQAlias )->( E1_NUM )+( cQAlias )->( E1_PARCELA ) } )
		EndIf
	
		If ExistBlock("OC020ZTIT")
			ExecBlock("OC020ZTIT",.f.,.f.)
		EndIf
		( cQAlias )->( DbSkip() )
	EndDo
	( cQAlias )->( dbCloseArea() )
	
	If Len(aTitAbe) == 0
		Aadd( aTitAbe , { "" , Ctod("  /  /  ") , Ctod("  /  /  ") , 0 , 0 , 0 , 0 , "" , .f. , "" , "" , 0 } )
	EndIf
	
	If Len(aTitPag) == 0
		Aadd( aTitPag , { "" , Ctod("  /  /  ") , Ctod("  /  /  ") , Ctod("  /  /  ") , 0 , 0 , 0 , "" , .f. , "" , "" } )
	EndIf
	
	aSort(aTitAbe,,,{|x,y| Dtos(x[3]) < Dtos(y[3]) })
	aSort(aTitPag,,,{|x,y| Dtos(x[3]) > Dtos(y[3]) })
	
	cTitJan := STR0020 + Transform(dPergDat,"@D")
	
	DEFINE MSDIALOG oDlgTitAbe TITLE cTitJan FROM aSizeHalf[7],0 TO aSizeHalf[6],aSizeHalf[5] OF oMainWnd PIXEL
	If lA1_IBGE
		DbSelectArea("VAM")
		DbSetOrder(1)
		DbSeek(xFilial("VAM")+SA1->A1_IBGE)
	EndIf
	@ aPos[1,1],aPos[1,2] TO aPos[1,3],aPos[1,4]-80 LABEL ""	OF oDlgTitAbe PIXEL
	@ aPos[1,1]+005,aPos[1,2]+005 SAY STR0021 OF oDlgTitAbe PIXEL COLOR CLR_BLUE
	@ aPos[1,1]+005,aPos[1,2]+027 SAY (SA1->A1_COD+"-"+SA1->A1_LOJA)  PICTURE "@!" OF oDlgTitAbe PIXEL COLOR CLR_BLACK
	@ aPos[1,1]+005,aPos[1,2]+055 SAY SA1->A1_NOME PICTURE "@!" OF oDlgTitAbe PIXEL COLOR CLR_BLACK
	@ aPos[1,1]+005,aPos[1,2]+180 SAY If(Len(Alltrim(SA1->A1_CGC))>12,STR0022,STR0023) OF oDlgTitAbe    PIXEL COLOR CLR_BLUE
	@ aPos[1,1]+005,aPos[1,2]+195 SAY Transform(SA1->A1_CGC,If(Len(Alltrim(SA1->A1_CGC))>12,"@R 99.999.999/9999-99","@R 999.999.999-99"))   OF oDlgTitAbe PIXEL COLOR CLR_BLACK
	@ aPos[1,1]+005,aPos[1,2]+255 SAY STR0024 OF oDlgTitAbe PIXEL COLOR CLR_BLUE

	If lA1_IBGE
		@ aPos[1,1]+005,aPos[1,2]+270 SAY VAM->VAM_DDD PICTURE "@!" OF oDlgTitAbe PIXEL COLOR CLR_BLACK
	EndIf
	@ aPos[1,1]+005,aPos[1,2]+278 SAY If(Substr(SA1->A1_TEL,3,1)==" ",Substr(SA1->A1_TEL,3,12),SA1->A1_TEL)  PICTURE "@!" OF oDlgTitAbe PIXEL COLOR CLR_BLACK
	
	
	@ aPos[2,1],aPos[2,2] TO aPos[2,3],aPos[2,4] LABEL STR0026	 OF oDlgTitAbe PIXEL

	@ aPos[2,1]+007,aPos[2,2]+002 LISTBOX oLbTitAbe FIELDS HEADER "",STR0028,STR0029,STR0030,STR0031,STR0032,STR0033,STR0034,STR0103,STR0035,cTitCampo1 COLSIZES 10,100,35,35,40,51,51,51,51,100,150 SIZE aPos[2,4]-7,aPos[2,3]-aPos[2,1]-9 OF oDlgTitAbe PIXEL ON DBLCLICK FS_DBLCLICK(1,oLbTitAbe:nAt)	
	oLbTitAbe:SetArray(aTitAbe)
	oLbTitAbe:bLine := { || { If(aTitAbe[oLbTitAbe:nAt,9],oOk,oNo),;
	aTitAbe[oLbTitAbe:nAt,1] ,;
	Dtoc(aTitAbe[oLbTitAbe:nAt,2]) ,;
	Dtoc(aTitAbe[oLbTitAbe:nAt,3]) ,;
	FG_AlinVlrs(Transform(aTitAbe[oLbTitAbe:nAt,4],"@E 999999")) ,;
	FG_AlinVlrs(Transform(aTitAbe[oLbTitAbe:nAt,5],"@E 999,999,999.99")) , ;
	FG_AlinVlrs(Transform(aTitAbe[oLbTitAbe:nAt,6],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aTitAbe[oLbTitAbe:nAt,7],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aTitAbe[oLbTitAbe:nAt,12],"@E 999,999,999.99")) ,;
	aTitAbe[oLbTitAbe:nAt,8] ,;
	aTitAbe[oLbTitAbe:nAt,10] }}                                                                                                                                                                                                                             
	
	@ aPos[2,1]+008,aPos[2,2]+002 CHECKBOX oMarcarA VAR lMarcarA PROMPT "" ; // STR0025 ;
	OF oDlgTitAbe ;
	ON CLICK If( FS_TIK( "aTitAbe" , lMarcarA ) , .t. , ( lMarcarA:=!lMarcarA , oMarcarA:Refresh() ) ) ;
	SIZE 07,07 PIXEL COLOR CLR_BLUE
	
	@ aPos[3,1],aPos[3,2] TO aPos[3,3],aPos[3,4] LABEL STR0027	 OF oDlgTitAbe PIXEL
	
	@ aPos[3,1]+007,aPos[3,2]+002 LISTBOX oLbTitPag FIELDS HEADER "",STR0028,STR0029,STR0030,STR0036,STR0031,STR0032,STR0037,STR0038,cTitCampo2 COLSIZES 10,100,35,35,35,40,51,51,100,150 SIZE aPos[3,4]-7,aPos[3,3]-aPos[3,1]-9 OF oDlgTitAbe PIXEL ON DBLCLICK FS_DBLCLICK(2,oLbTitPag:nAt)
	oLbTitPag:SetArray(aTitPag)
	oLbTitPag:bLine := { || { If(aTitPag[oLbTitPag:nAt,9],oOk,oNo),;
	aTitPag[oLbTitPag:nAt,1] ,;
	Dtoc(aTitPag[oLbTitPag:nAt,2]) ,;
	Dtoc(aTitPag[oLbTitPag:nAt,3]) ,;
	Dtoc(aTitPag[oLbTitPag:nAt,4]) ,;
	FG_AlinVlrs(Transform(aTitPag[oLbTitPag:nAt,5],"@E 999999")) , ;
	FG_AlinVlrs(Transform(aTitPag[oLbTitPag:nAt,6],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aTitPag[oLbTitPag:nAt,7],"@E 999,999,999.99")) ,;
	aTitPag[oLbTitPag:nAt,8] ,;
	aTitPag[oLbTitPag:nAt,10] }}
	
	@ aPos[3,1]+008,aPos[3,2]+002 CHECKBOX oMarcarP VAR lMarcarP PROMPT "" ; // STR0025 ;
	OF oDlgTitAbe ;
	ON CLICK If( FS_TIK( "aTitPag" , lMarcarP ) , .t. , ( lMarcarP:=!lMarcarP , oMarcarP:Refresh() ) ) ;
	SIZE 07,07 PIXEL COLOR CLR_BLUE
	
	nCol := ( aPos[4,4] / 6 )
	
	@ aPos[4,1],aPos[4,2]+(nCol*0) TO aPos[4,3],aPos[4,2]+(nCol*1)-2 LABEL STR0039 OF oDlgTitAbe PIXEL  //caixa 1
	@ aPos[4,1]+008,aPos[4,2]+(nCol*0)+013 SAY FG_AlinVlrs("( " + Transform(nQtdTot,"@E 99999") + " )") OF oDlgTitAbe PIXEL COLOR CLR_BLACK
	@ aPos[4,1]+018,aPos[4,2]+(nCol*0)+001 SAY FG_AlinVlrs(Transform(nValTot,"@E 9999,999,999.99")) OF oDlgTitAbe PIXEL COLOR CLR_BLUE
	
	@ aPos[4,1],aPos[4,2]+(nCol*1) TO aPos[4,3],aPos[4,2]+(nCol*2)-2 LABEL STR0040 OF oDlgTitAbe PIXEL  //caixa 2
	@ aPos[4,1]+008,aPos[4,2]+(nCol*1)+013 SAY FG_AlinVlrs("( " + Transform(nQtdPag,"@E 99999") + " )") OF oDlgTitAbe PIXEL COLOR CLR_BLACK
	@ aPos[4,1]+018,aPos[4,2]+(nCol*1)+001 SAY FG_AlinVlrs(Transform(nValPag,"@E 9999,999,999.99")) OF oDlgTitAbe PIXEL COLOR CLR_BLUE
	
	@ aPos[4,1],aPos[4,2]+(nCol*2) TO aPos[4,3],aPos[4,2]+(nCol*3)-2 LABEL STR0041 OF oDlgTitAbe PIXEL  //caixa 3
	@ aPos[4,1]+008,aPos[4,2]+(nCol*2)+013 SAY FG_AlinVlrs("( " + Transform(nQtdAbe,"@E 99999") + " )") OF oDlgTitAbe PIXEL COLOR CLR_BLACK
	@ aPos[4,1]+018,aPos[4,2]+(nCol*2)+001 SAY FG_AlinVlrs(Transform(nValAbe,"@E 9999,999,999.99")) OF oDlgTitAbe PIXEL COLOR CLR_BLUE
	
	@ aPos[4,1],aPos[4,2]+(nCol*3) TO aPos[4,3],aPos[4,2]+(nCol*4)-2 LABEL STR0042 OF oDlgTitAbe PIXEL  //caixa 4
	@ aPos[4,1]+008,aPos[4,2]+(nCol*3)+013 SAY FG_AlinVlrs("( " + Transform(nQtdAVe,"@E 99999") + " )") OF oDlgTitAbe PIXEL COLOR CLR_BLACK
	@ aPos[4,1]+018,aPos[4,2]+(nCol*3)+001 SAY FG_AlinVlrs(Transform(nValAVe,"@E 9999,999,999.99")) OF oDlgTitAbe PIXEL COLOR CLR_BLUE
	
	@ aPos[4,1],aPos[4,2]+(nCol*4) TO aPos[4,3],aPos[4,2]+(nCol*5)-2 LABEL STR0043 OF oDlgTitAbe PIXEL  //caixa 5
	@ aPos[4,1]+008,aPos[4,2]+(nCol*4)+013 SAY FG_AlinVlrs("( " + Transform(nQtdAtr,"@E 99999") + " )") OF oDlgTitAbe PIXEL COLOR CLR_BLACK
	@ aPos[4,1]+018,aPos[4,2]+(nCol*4)+001 SAY FG_AlinVlrs(Transform(nValAtr,"@E 9999,999,999.99")) OF oDlgTitAbe PIXEL COLOR CLR_RED
	
	@ aPos[4,1],aPos[4,2]+(nCol*5) TO aPos[4,3],aPos[4,2]+(nCol*6)-2 LABEL STR0044 OF oDlgTitAbe PIXEL  //caixa 6
	@ aPos[4,1]+008,aPos[4,2]+(nCol*5)+001 SAY FG_AlinVlrs(Transform(nValAJr-nValAtr,"@E 9999,999,999.99")) OF oDlgTitAbe PIXEL COLOR CLR_RED
	@ aPos[4,1]+018,aPos[4,2]+(nCol*5)+001 SAY FG_AlinVlrs(Transform(nValAJr,"@E 9999,999,999.99")) OF oDlgTitAbe PIXEL COLOR CLR_RED
	
	DEFINE SBUTTON FROM aPos[1,1]+006,aPos[1,4]-70 TYPE 6 ACTION (oDlgTitAbe:End(),FS_IMP_OFC020()) ENABLE OF oDlgTitAbe
	DEFINE SBUTTON FROM aPos[1,1]+006,aPos[1,4]-30 TYPE 2 ACTION oDlgTitAbeOK:End() ENABLE OF oDlgTitAbeOK
	
	@ aPos[1,1],aPos[1,4]-75 TO aPos[1,3],aPos[1,4]-40 LABEL STR0045 OF oDlgTitAbe PIXEL  //caixa botao imprimir
	@ aPos[1,1],aPos[1,4]-35 TO aPos[1,3],aPos[1,4] LABEL STR0046 OF oDlgTitAbe PIXEL  //caixa botao sair
	
	ACTIVATE MSDIALOG oDlgTitAbe
	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  | FS_DBLCLICK   º Autor ³ Andre Luis / Manoelº Data ³05/06/12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Seleciona titulos de Abatimento do titulo selecionado       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                  
Static Function FS_DBLCLICK(nTp,nLinha)
Local ni := 0
If nTp == 1 // Em Aberto
	If !Empty( aTitAbe[nLinha,1] )
		aTitAbe[nLinha,9] := !aTitAbe[nLinha,9]
		If aTitAbe[nLinha,5] > 0
			For ni := 1 to len(aTitAbe)
				If aTitAbe[nLinha,11] == aTitAbe[ni,11]
					aTitAbe[ni,9] := aTitAbe[nLinha,9]
				EndIf
			Next		
		EndIf
	EndIf
	oLbTitAbe:Refresh()
Else // Pagos
	If !Empty( aTitPag[nLinha,1] )
		aTitPag[nLinha,9] := !aTitPag[nLinha,9]
		If aTitPag[nLinha,6] > 0
			For ni := 1 to len(aTitPag)
				If aTitPag[nLinha,11] == aTitPag[ni,11]
					aTitPag[ni,9] := aTitPag[nLinha,9]
				EndIf
			Next		
		EndIf
	EndIf
	oLbTitPag:Refresh()
EndIf
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  | FS_IMP_OFC020 º Autor ³ Andre Luis Almeida º Data ³20/05/02 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Alerta sobre a Impressao e Impressao dos Titulos em Aberto   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_IMP_OFC020 // *** IMPRESSAO DOS TITULOS EM ABERTO ***
Local cDesc1	 := STR0047
Local cDesc2	 := ""
Local cDesc3	 := ""
Local cAlias	 := "SE1"
Local ni        := 0
Local nCopias   := 0
Local nTotAba := 0
Local aSM0     := {}
Private nLin  	 := 1
Private aReturn := { STR0099, 1,STR0100, 1, 2, 1, "",2 }  //Zebrado # Administracao
Private cTamanho:= "G"           // P/M/G
Private Limite  := 80           // 80/132/220
Private aOrdem  := {}            // Ordem do Relatorio
Private cTitulo := STR0047
Private cNomProg:= "OFIOC020"
Private cNomeRel:= "OFIOC020"
Private nLastKey:= 0
Private cabec1  := ""
Private cabec2  := ""
Private nCaracter:=18
Private cbTxt   := Space(10)
Private cbCont  := 0
Private cString := "SE1"
Private Li      := 80
Private m_Pag   := 1
Private lAbortPrint := .f.
Private nTotTiV , nTotTit , nTotDes , nTotAcr
Private nJurCalc := 0
Private nMulCalc := 0
Private nTotRec  := 0
Private nImpr    := 1
Private cConteud := ""
Private nNroFol  := 1

If nQtdAbe > 0 .or. nQtdPag > 0
	
	cRecibo := STR0005
	cTipAbe := STR0048
	cTipAtr := STR0048
	cImpAbe := "NAO"

	For ni:=1 to Len(aTitAbe)
		If aTitAbe[ni,4] >= 0 // EM ABERTO
			If !aTitAbe[ni,9]
				cTipAbe := STR0049
			Else
				cImpAbe := "SIM"
				nTotRec += aTitAbe[ni,6] + aTitAbe[ni,7] + aTitAbe[ni,12]
				nJurCalc+= aTitAbe[ni,7]
				nMulCalc+= aTitAbe[ni,12]
			EndIf
		Else                	// EM ATRASO
			If !aTitAbe[ni,9]
				cTipAtr := STR0049
			Else
				cImpAbe := "SIM"
				nTotRec += aTitAbe[ni,6] + aTitAbe[ni,7] + aTitAbe[ni,12]
				nJurCalc+= aTitAbe[ni,7] 
				nMulCalc+= aTitAbe[ni,12]
			EndIf
		EndIf
		If aTitAbe[ni,9] .and. aTitAbe[ni,5] < 0
			nTotAba += ( aTitAbe[ni,5] * (-1) )
		Endif
	Next
	cTipPag := STR0048
	cImpPag := "NAO"
	For ni:=1 to Len(aTitPag)
		If !aTitPag[ni,9]
			cTipPag := STR0049
		Else
			cImpPag := "SIM"
		EndIf
	Next
	
	If cImpAbe == "SIM" .or. cImpPag == "SIM"
		lRecibo := .f.
		If cImpAbe == "SIM"
			nOpca := 0
			nTotTit:=nTotRec
			nTotDes:=0
			nTotAcr:=0
			nTotTiV:= ( nTotTit - nJurCalc - nMulCalc )
			DEFINE MSDIALOG oDlgRec TITLE STR0047 From 5,25 to 13,108 of oMainWnd
			
			@ 014,017 SAY STR0050 OF oDlgRec SIZE 155,10 PIXEL COLOR CLR_BLACK
			@ 012,172 MSCOMBOBOX oSN VAR cRecibo ITEMS aSN SIZE 23,08 VALID (nTotAcr:=0,nTotDes:=0,nTotRec:=nTotTit) OF oDlgRec PIXEL COLOR CLR_HBLUE
			@ 028,031 SAY STR0051 OF oDlgRec SIZE 55,10 PIXEL COLOR CLR_BLACK
			@ 028,082 SAY STR0052 OF oDlgRec SIZE 55,10 PIXEL COLOR CLR_BLACK
			@ 028,126 SAY STR0102 OF oDlgRec SIZE 55,10 PIXEL COLOR CLR_BLACK
			@ 028,178 SAY STR0053 OF oDlgRec SIZE 45,10 PIXEL COLOR CLR_BLACK
			@ 028,218 SAY STR0054 OF oDlgRec SIZE 35,10 PIXEL COLOR CLR_BLACK
			@ 028,262 SAY STR0055 OF oDlgRec SIZE 47,10 PIXEL COLOR CLR_BLACK

			@ 036,016 MSGET oTotTiV VAR nTotTiV  PICTURE "@E 99,999,999.99" SIZE 45,4 OF oDlgRec PIXEL COLOR CLR_BLACK WHEN .f.
			@ 036,066 MSGET oTotTiJ VAR nJurCalc PICTURE "@E 99,999,999.99" SIZE 45,4 OF oDlgRec PIXEL COLOR CLR_BLACK WHEN .f.
			@ 036,116 MSGET oTotTiJ VAR nMulCalc PICTURE "@E 99,999,999.99" SIZE 45,4 OF oDlgRec PIXEL COLOR CLR_BLACK WHEN .f.
			@ 036,166 MSGET oTotAcr VAR nTotAcr  PICTURE "@E 99,999,999.99" VALID FS_VAL_DESC("+") SIZE 45,4 OF oDlgRec PIXEL COLOR CLR_HBLUE
			@ 036,216 MSGET oTotDes VAR nTotDes  PICTURE "@E 99,999,999.99" VALID FS_VAL_DESC("-") SIZE 45,4 OF oDlgRec PIXEL COLOR CLR_HBLUE
			@ 036,266 MSGET oTotRec VAR nTotRec  PICTURE "@E 99,999,999.99" SIZE 45,4 OF oDlgRec PIXEL COLOR CLR_BLACK WHEN .f.
			DEFINE SBUTTON FROM 011,283 TYPE 1 ACTION ( nOpca:=1 , oDlgRec:End()) ENABLE OF oDlgRec PIXEL
			
			@ 006,009 TO 053,320 LABEL "" OF oDlgRec PIXEL  //caixa 1
			
			ACTIVATE MSDIALOG oDlgRec CENTER
			If cRecibo == STR0004
				lRecibo := .t.
			EndIf
		EndIf
		
		If nOpca == 1
			
			cNomeRel := SetPrint(cAlias,cNomeRel,,@cTitulo,cDesc1,cDesc2,cDesc3,.f.,,.t.,cTamanho)
			If nLastKey == 27
				Return
			EndIf
			
			nImpr := 1
			If lRecibo .and. aReturn[5] # 1
				nImpr := GetNewPar("MV_COFC020",1) // Nro de Copias qdo for emitir Recibo na Impressora.
			EndIf
			
			nNroFol := 1
			For nCopias := 1 to nImpr
				
				nTit    := 0
				nTotVlT := 0
				nTotVlS := 0
				nTotVlJ := 0
				nTotVlM := 0
				
				nAtit   := 0
				nATotVlT:= 0
				nATotVlS:= 0
				nATotVlJ:= 0
				nATotVlM:= 0
				
				cIdeTit := ""
				cCabTit := ""
				
				Do While File(__RELDIR+cNomeRel+".##R")
					Dele File &(__RELDIR+cNomeRel+".##R")
				EndDo
				SetDefault(aReturn,cAlias)
				Set Printer to &cNomeRel
				Set Printer On
				Set Device  to Printer
				
				nLin := cabec(ctitulo,cabec1,cabec2,cnomprog,ctamanho,nCaracter) + 1
				@ nLin++ , 00 psay Repl("*",220)
				nLin++
				
				If lRecibo
					If SX6->(DbSeek(xFilial("SX6")+"MV_NRREC"))
						cConteud := left(SX6->X6_CONTEUD,6)
						If cConteud # "      "
							If nNroFol == 1
								cConteu := strzero(val(SX6->X6_CONTEUD)+1,6)
								RecLock("SX6",.f.)
								SX6->X6_CONTEUD := cConteud
								MsUnlock()
							EndIf
							@ nLin++,60 psay STR0056+space(17)+STR0096+cConteud
							If nNroFol == 1
								@ nLin++,60 psay STR0097
							Else
								@ nLin++,60 psay STR0098
							EndIf
							nNroFol++
						Else
							@ nLin++,60 psay STR0056
						EndIf
					Else
						@ nLin++,60 psay STR0056
					EndIf
					nLin++
					@ nLin++ , 00 psay Repl("*",220)
					nLin++
					cVlExtenso := Extenso(nTotRec,.f.,1)
					cRecibo := space(10) + STR0057 + Alltrim(SA1->A1_NOME) + "," + If(Len(Alltrim(SA1->A1_CGC))>12,STR0058,STR0059) + Transform(SA1->A1_CGC,If(Len(Alltrim(SA1->A1_CGC))>12,"@R 99.999.999/9999-99","@R 999.999.999-99"))
					cRecibo += STR0060 + Alltrim(Transform(nTotRec,"@E 999999,999.99")) + " ( " + cVlExtenso + " ). "+STR0061
					@ nLin++,00 psay subs(cRecibo,  1,131)
					@ nLin++,00 psay subs(cRecibo, 132,160)
					nLin++
					@ nLin++ , 00 psay STR0062
					nLin++
				Else
					@ nLin++ , 01 psay STR0063 + SA1->A1_COD+"-"+SA1->A1_LOJA +"  "+ SA1->A1_NOME
					@ nLin++ , 01 psay If(Len(Alltrim(SA1->A1_CGC))>12,STR0064,STR0065) + Transform(SA1->A1_CGC,If(Len(Alltrim(SA1->A1_CGC))>12,"@R 99.999.999/9999-99","@R 999.999.999-99"))
					@ nLin++ , 01 psay STR0066 + If(lA1_IBGE,"(" + VAM->VAM_DDD + ") ","") + If(Substr(SA1->A1_TEL,3,1)==" ",Substr(SA1->A1_TEL,3,12),SA1->A1_TEL)
					@ nLin++ , 01 psay STR0067 + left(SA1->A1_END,If(lNroEnd,36,42)) +	If(lNroEnd,","+ SA1->A1_NUMERO,"") +" - "+ left(SA1->A1_BAIRRO,23)
					@ nLin++ , 01 psay STR0068 + Transf(SA1->A1_CEP, "@R 99999-999") + STR0069 + If(lA1_IBGE,Alltrim(VAM->VAM_DESCID)+" - "+VAM->VAM_ESTADO,Alltrim(SA1->A1_MUN)+" - "+SA1->A1_EST)
					@ nLin++ , 01 psay STR0104 + SA1->A1_EMAIL
					nLin++
					@ nLin++ , 00 psay Repl("*",220)
				EndIf
				
				If Len(aTitAbe) > 0 .and. !Empty(aTitAbe[1,1])
					
					cFase := "0"
					
					For ni:=1 to Len(aTitAbe)
						If aTitAbe[ni,9]
							If ( (cFase == "0") .and. (aTitAbe[ni,3] >= dPergDat) ) .and. !lRecibo
								cFase := "1"
								If nTit > 0
									nLin++
   								@ nLin++ , 00 psay STR0070+"     (" + Transform(nTit,"@E 99999") + STR0071 + " )      " + Transform(nTotVlT,"@E 999999,999.99") + Transform(nTotVlS,"@E 999999,999.99") + Transform(nTotVlJ,"@E 9999,999.99")+ Transform(nTotVlM,"@E 9999,999.99")
									@ nLin++ , 45 psay repl("-",48)
									@ nLin++ , 03 psay STR0072 + Transform(dPergDat,"@D") + space(25) + Transform(nTotVlS+nTotVlJ+nTotVlM,"@E 9999,999,999,999.99")
									nLin++
									nAtit   := nTit
									nATotVlT:= nTotVlT
									nATotVlS:= nTotVlS
									nATotVlJ:= nTotVlJ
									nATotVlM:= nTotVlM
									nTotVlT := 0
									nTotVlS := 0
									nTotVlJ := 0      
									nTotVlM := 0
									nTit    := 0
								EndIf
							EndIf
							If aTitAbe[ni,4] >= 0
								cPosNeg := "+"
							Else
								cPosNeg := "-"
							EndIf
							If cCabTit # cPosNeg .and. !lRecibo
								cCabTit := cPosNeg
								If cCabTit=="-"
									nLin++
									@ nLin++ , 00 psay STR0073 + cTipAtr + repl("=",180)
									nLin++
									@ nLin++ , 00 psay STR0062
									nLin++
								Else
									nLin++
									@ nLin++ , 00 psay STR0074 + cTipAbe + repl("=",180)
									nLin++
									@ nLin++ , 00 psay STR0062
									nLin++
								EndIf
							EndIf
							nTit++
							nTotVlT += aTitAbe[ni,5]
							nTotVlS += aTitAbe[ni,6]
							nTotVlJ += aTitAbe[ni,7] 
							nTotVlM += aTitAbe[ni,12] 
							
							If nLin >= 55
								nLin := cabec(ctitulo,cabec1,cabec2,cnomprog,ctamanho,nCaracter) + 1
								If !lRecibo
									@ nLin++ , 00 psay If(cFase=="0",STR0075,STR0076) +"   -   "+STR0077
									nLin++
								EndIf
								@ nLin++ , 00 psay STR0062
								nLin++
							EndIf

							cIdeTit := substr(aTitAbe[ni,1],1,3) + " " + substr(aTitAbe[ni,1],5,09) + " " + substr(aTitAbe[ni,1],15,3)

							@ nLin++ , 00 psay cIdeTit + " " + Transform(aTitAbe[ni,2],"@D") + " " + Transform(aTitAbe[ni,3],"@D") + " " ;
							+ Transform(aTitAbe[ni,4],"@E 99999") + Transform(aTitAbe[ni,5],"@E 999999,999.99") ;
							+ Transform(aTitAbe[ni,6],"@E 999999,999.99") + Transform(aTitAbe[ni,7],"@E 9999,999.99") + Transform(aTitAbe[ni,12],"@E 9999,999.99")+ "  " + left(aTitAbe[ni,8],3) + Space(2) + Alltrim(aTitAbe[ni,10])//Carla 29/10/10- adicionado filial

						EndIf
					Next
					
					If nTit > 0
						nLin++
						If !lRecibo
							If cFase == "0"
								@ nLin++ , 00 psay STR0070+"     (" + Transform(nTit,"@E 99999") + STR0071 + " )      " + Transform(nTotVlT,"@E 999999,999.99") + Transform(nTotVlS,"@E 999999,999.99") + Transform(nTotVlJ,"@E 9999,999.99")+ Transform(nTotVlM,"@E 9999,999.99")
								@ nLin++ , 45 psay repl("-",48)
								@ nLin++ , 03 psay STR0072 + Transform(dPergDat,"@D") + space(25) + Transform(nTotVlS+nTotVlJ+nTotVlM,"@E 9999,999,999,999.99")
								nLin++                                                                                                                   
								nAtit   := nTit
								nATotVlT:= nTotVlT
								nATotVlS:= nTotVlS
								nATotVlJ:= nTotVlJ
								nATotVlM:= nTotVlM
								nTotVlT := 0
								nTotVlS := 0
								nTotVlJ := 0 
								nTotVlM := 0
								nTit    := 0
							Else
								@ nLin++ , 00 psay STR0078+"     (" + Transform(nTit,"@E 99999") + STR0071 + " )      " + Transform(nTotVlT,"@E 999999,999.99") + Transform(nTotVlS,"@E 999999,999.99") + Transform(nTotVlJ,"@E 9999,999.99")+ Transform(nTotVlM,"@E 9999,999.99")
								nLin++
							EndIf
							@ nLin++ , 00 psay repl("=",220)
							nLin++
							nLin++
							If nLin >= 60
								nLin := cabec(ctitulo,cabec1,cabec2,cnomprog,ctamanho,nCaracter) + 1
								nLin++
							EndIf
							@ nLin++ , 49 psay STR0079
							nLin++
						Else
							If nLin >= 50
								nLin := cabec(ctitulo,cabec1,cabec2,cnomprog,ctamanho,nCaracter) + 1
								nLin++
								@ nLin++ , 49 psay STR0079
								nLin++
							EndIf
						EndIf
						@ nLin++ , 00 psay STR0080+" (" + Transform(nTit+nATit,"@E 99999") + STR0071 + " )          " + Transform(nTotVlT+nATotVlT,"@E 999999,999.99") + Transform(nTotVlS+nATotVlS,"@E 999999,999.99") + Transform(nTotVlJ+nATotVlJ,"@E 9999,999.99") + Transform(nTotVlM+nATotVlM,"@E 9999,999.99")
						@ nLin++ , 46 psay repl("-",47)
						@ nLin++ , 47 psay STR0081+space(5)+Transform(nTotVlS+nATotVlS+nTotVlJ+nATotVlJ+nTotAba+nTotVlM+nATotVlM,"@E 99,999,999,999.99")
						@ nLin++ , 46 psay repl("-",47)
						@ nLin++ , 47 psay STR0081+space(5)+Transform(nTotVlS+nATotVlS+nTotVlJ+nATotVlJ+nTotAba+nTotVlM+nATotVlM,"@E 99,999,999,999.99")
						If nTotAcr > 0
							@ nLin++ , 47 psay STR0082+Transform(nTotAcr,"@E 9999,999,999,999.99")
						EndIf
						If nTotDes > 0
							@ nLin++ , 47 psay STR0083+Transform(nTotDes,"@E 9999,999,999,999.99")
						EndIf
						If nTotAba > 0
							@ nLin++ , 47 psay STR0101+Transform(nTotAba,"@E 99,999,999,999.99")
						EndIf
						If lRecibo                      
						
							aSM0 := FWArrFilAtu(cEmpAnt,cFilAnt) // Filial Origem (Filial logada)
							cBkpFil := SM0->(Recno())     
						    dbSelectArea("SM0")
						    dbSetOrder(1)
						    dbSeek(aSM0[1]+aSM0[2])
							@ nLin++ , 47 psay STR0084+space(11)+Transform(((nTotTit+nTotAcr)-nTotDes),"@E 9999,999,999,999.99")
							@ nLin++ , 46 psay repl("-",47)
							nLin++
							@ nLin++,00 psay STR0085
							nLin++
							nLin++
							@ nLin++,00 psay Alltrim(SM0->M0_CIDENT) + "-" + Alltrim(SM0->M0_ESTENT) + ", " + strzero(day(dDatabase),2) + STR0086 + FG_CMONTH(dDatabase) + STR0086 + strzero(year(dDatabase),4)
							nLin++
							nLin++
							nLin++
							@ nLin++,00 psay repl("-",44)
							@ nLin++,05 psay aSM0[7]
							SM0->(DbGoto(cBkpFil))

							If ExistBlock("OC020LQT")
								ExecBlock("OC020LQT",.f.,.f.)
							EndIf
							
						Else
							@ nLin++ , 47 psay STR0087+space(11)+Transform(((nTotTit+nTotAcr)-nTotDes),"@E 9999,999,999,999.99")
							@ nLin++ , 46 psay repl("-",47)
						EndIf
					EndIf
				EndIf
				If cImpPag == "SIM"
					If Len(aTitPag) > 0 .and. !Empty(aTitPag[1,1])
						cFase  := "0"
						nTotVlS:= 0
						nTotVlJ:= 0
						nATit  += nTit
						nTit   := 0
						For ni:=1 to Len(aTitPag)
							If aTitPag[ni,9]
								If cFase == "0"
									If nATit > 0
										nLin := cabec(ctitulo,cabec1,cabec2,cnomprog,ctamanho,nCaracter) + 1
									EndIf
									cFase := "1"
									nLin++
									@ nLin++ , 00 psay STR0088 + cTipPag + repl("=",184)
									nLin++
									@ nLin++ , 00 psay STR0089
									nLin++
								EndIf
								nTit++
								nTotVlS += aTitPag[ni,6]
								nTotVlJ += aTitPag[ni,7]
								If nLin >= 55
									nLin := cabec(ctitulo,cabec1,cabec2,cnomprog,ctamanho,nCaracter) + 1
									@ nLin++ , 00 psay STR0077
									nLin++
									@ nLin++ , 00 psay STR0089
									nLin++
								EndIf
								//									cIdeTit := substr(aTitPag[ni,1],1,3) + " " + substr(aTitPag[ni,1],5,11) + " " + substr(aTitPag[ni,1],17,2)
								cIdeTit := substr(aTitPag[ni,1],1,3) + " " + substr(aTitPag[ni,1],5,09) + " " + substr(aTitPag[ni,1],15,3)
								@ nLin++ , 00 psay cIdeTit + " " + Transform(aTitPag[ni,2],"@D") + " " + Transform(aTitPag[ni,3],"@D") + " " ;
								+ Transform(aTitPag[ni,4],"@D") + "  " + Transform(aTitPag[ni,5],"@E 999999") + "  " ;
								+ Transform(aTitPag[ni,6],"@E 999999,999.99") +"    "+ Transform(aTitPag[ni,7],"@E 9999,999.99") + "  " + left(aTitPag[ni,8],3) + Space(2) + Alltrim(aTitPag[ni,10]) //Carla 29/10/10- adicionado filial
							EndIf
						Next
						nLin++
						@ nLin++ , 00 psay STR0090+" (" + Transform(nTit,"@E 99999") + STR0071+" )                         " + Transform(nTotVlS,"@E 999999,999.99") +"    "+ Transform(nTotVlJ,"@E 9999,999.99")
						nLin++
						@ nLin++ , 00 psay repl("=",220)
					EndIf
				EndIf
				
				nLin := 80
				
			Next
			
			Ms_Flush()
			Set Printer to
			Set Device  to Screen
			If aReturn[5] == 1
				OurSpool( cNomeRel )
			EndIf
			
		EndIf
		
	Else
		
		MsgAlert(STR0091,STR0095)
		
	EndIf
	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |    FS_TIK     º Autor ³ Andre Luis Almeida º Data ³20/05/02 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tik no listbox                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_TIK( cTipo , lMarcar )
Local ni := 0
Default lMarcar := .f.
If cTipo == "aTitAbe"
	If !Empty(aTitAbe[1,1])
		For ni := 1 to Len(aTitAbe)
			If lMarcar
				aTitAbe[ni,9] := .t.
			Else
				aTitAbe[ni,9] := .f.
			EndIf
		Next
	EndIf
	lMarcarA := lMarcar
	oLbTitAbe:SetFocus()
	oLbTitAbe:Refresh()
ElseIf cTipo == "aTitPag"
	If !Empty(aTitPag[1,1])
		For ni := 1 to Len(aTitPag)
			If lMarcar
				aTitPag[ni,9] := .t.
			Else
				aTitPag[ni,9] := .f.
			EndIf
		Next
	EndIf
	lMarcarP := lMarcar
	oLbTitPag:SetFocus()
	oLbTitPag:Refresh()
EndIf
Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |  FS_VAL_DESC  º Autor ³ Andre Luis Almeida º Data ³20/05/02 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validacao do Acrescimo / Desconto                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_VAL_DESC(cTipo)
Local lRet := .f.
If cTipo == "+"
	If nTotAcr >= 0
		If ( nTotDes < ( nTotTit + nTotAcr ) )
			nTotRec := ( ( nTotTit + nTotAcr ) - nTotDes )
			lRet := .t.
		Else
			MSGAlert(STR0092,STR0095)
			nTotRec := nTotTit
			nTotAcr := 0
			nTotDes := 0
			oTotDes:SetFocus()
			oTotAcr:SetFocus()
		EndIf
	EndIf
ElseIf cTipo == "-"
	If nTotDes >= 0
		If ( nTotDes < ( nTotTit + nTotAcr ) )
			If ( ( nJurCalc + nTotAcr ) < nTotDes )
				If MSGYESNO(STR0093,STR0095)
					nTotRec := ( ( nTotTit + nTotAcr ) - nTotDes )
				Else
					nTotDes := 0
					nTotAcr := 0
					nTotRec := nTotTit
					oTotDes:SetFocus()
					oTotAcr:SetFocus()
				EndIf
			Else
				nTotRec := ( ( nTotTit + nTotAcr ) - nTotDes )
			EndIf
			lRet := .t.
		Else
			MSGAlert(STR0094,STR0095)
			nTotRec := nTotTit
			nTotDes := 0
			nTotAcr := 0
			oTotDes:SetFocus()
			oTotAcr:SetFocus()
		EndIf
	EndIf
EndIf
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |    MenuDef    º Autor ³ Andre Luis Almeida º Data ³20/05/02 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Montagem do MenuDef ( aRotina )                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()
Local aRotina := { { STR0002 ,"axPesqui", 0 , 1},;  && Pesquisar
{ STR0003 ,"Processa( {|| FS_M_CJRCAL() } )", 0 , 2} }  && Visualizar
Return aRotina
