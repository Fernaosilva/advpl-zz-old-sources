#INCLUDE "CALA02.ch"
#include "rwmake.ch"

/*/
Funcao:         CALA02
Ult. Alteracao: Fernando Roquete
Data:           16.04.03
Descricao:      Gera estrutura do Produto
/*/

Template Function Cala02()

Local N1 := 0, N2 := 0, Masc_Grade := ""
Private Tab_Mat := "", TamP := 0, TamL := 0, TamC := 0, ZeroLin := "", ZeroCol := ""
Private bBloco

CHKTEMPLATE("CAL")

Masc_Grade := GetMv("MV_MASCGRD")
n1         := AT(",", Masc_Grade)
TamP       := Val(Left(Masc_Grade, n1 - 1))           //.. Tamanho da Referencia
n2         := AT(",", SubStr(Masc_Grade, n1 + 1))
Taml       := Val(Substr(Masc_Grade, n1 + 1, n2 - 1)) //.. Tamanho das Linhas
TamC       := Val(Substr(Masc_Grade, n1 + n2 + 1))    //.. Tamanho das Colunas
Tab_Mat    := Left(GetMv("MV_TAMMP"), 2)
ZeroLin    := Replicate("0", TamL)
ZeroCol    := Replicate("0", TamC)

aTamSX3      :=TamSX3("G1_QUANT")
_nDecimal    :=aTamSX3[2]
_Apropri     :=GetMV("MV_LOCPROC")

cPerg := "CALA02"
ValidPerg()
Pergunte("CALA02", .F.)


@ 000, 000 TO 400, 500 DIALOG DCAL0021 TITLE STR0001 //"Geracao das composicoes -Ficha Tecnica"
@ 010, 010 BITMAP SIZE 075, 045 FILE STR0002 //"CALCADOS.bmp"
@ 060, 005 Say Replicate("_", 070)
@ 070, 010 Say STR0003 //"         Efetuar a Geracao das composicoes dos produtos  para  cada"
@ 080, 010 Say STR0004 //"Variacao de cor e Tamanho das Referencias , conforme os lancamentos"
@ 090, 010 Say STR0005 //"Efetuados na  Ficha Tecnica  "
@ 100, 005 Say Replicate("_", 070)
@ 120, 010 BUTTON STR0024  SIZE 100, 030 ACTION Pergunte("CALA02", .T.) //"_Parametros"
@ 120, 130 BUTTON STR0025       SIZE 100, 030 ACTION LGeracao(Mv_Par01,Mv_Par01) //"_Geracao"
@ 250, 005 Say Replicate("_", 070)
@ 160, 010 BUTTON STR0026          SIZE 100, 030 ACTION LGeraExclu() //"_Exclui"
@ 160, 130 BUTTON STR0027        Size 100, 015 ACTION Close(DCAL0021) //"_Retorna"
ACTIVATE DIALOG DCAL0021 CENTERED
Return

Static Function LGeraExclu()
Processa({|| PApaga(Alltrim(Mv_Par01),Alltrim(Mv_Par01)+"ZZZZZ")}, STR0006, STR0007) //"Estornando geracao anterior"###"Aguarde....."
Return

Static Function LGeracao(cCodIni, cCodFim)
Local lEnd := .F.
Pergunte("CALA02", .F.)
Mv_Par02:=1
_LibPla :=GetMv("MV_LIBPROC")

If Alltrim(_LibPla)=="L"
	dbSelectArea("SX6")
	dbSetorder(1)
	dbSeek("  "+SubStr("MV_LIBPRO"+Space(10),1,10),.F.)
	If Found()
		RecLock("SX6",.F.)
		SX6->X6_Conteud := "U"
		MsUnlock()
	Endif
	
	Processa({|| PApaga(Alltrim(Mv_Par01),Alltrim(Mv_Par01)+"ZZZZZ")}, STR0006, STR0007) //"Estornando geracao anterior"###"Aguarde....."
	Processa({|| PGeracao(Alltrim(Mv_Par01),Alltrim(Mv_Par01)+"ZZZZZ")}, STR0008, STR0007) //"Gerando estrutura"###"Aguarde....."
	
	dbSelectArea("SX6")
	dbSetorder(1)
	dbSeek("  "+SubStr("MV_LIBPROC"+Space(10),1,10),.F.)
	If Found()
		RecLock("SX6",.F.)
		SX6->X6_Conteud := "L"
		MsUnlock()
	Endif
Else
	MsgStop(STR0009) //"Aguarde... este processo esta em uso por outra estacao."
Endif
Return

Static Function PApaga(cCodIni, cCodFim)
Local  _Alias,_Recno

DbSelectArea("SG1")
DbSetOrder(1)
DbSeek(xFilial("SG1") + cCodIni, .T.)
Procregua(Reccount())

While !Eof() .And.   SG1->G1_Filial  ==xFilial("SG1") .And.;
	SG1->G1_COD >= cCodIni         .And.;
	SG1->G1_COD <= cCodFim
	
	_Alias :=Select()
	_Recno:=recno()
	
	If  Mv_Par02==1
		PApaga(SG1->G1_Comp,SG1->G1_Comp)
	Endif
	
	dbSelectArea(_Alias)
	dbgoto(_Recno)
	
	Reclock("SG1",.F.)
	Dbdelete()
	MsUnlock()
	Dbskip()
	IncProc()
End

Return

Static Function PGeracao(cCodIni, cCodFim)
Local I
Local RefOri, aVarCons, NumsInf, Cor, Tam, nTamProd
Local nRecSb1,  Prod_Prim, Per_Cons, RefComp, CorComp, TamComp
Local CodComp, VarCons, wCod_Prod , nAchei, cTam , xTam
Local cTCoord , wTam , TamMin , TamMax , _CoefVar, Componente
Local vConsumo, VariaTam, cComPon , _nConBase, _ConSumo , nRecLal, nRecLak, nRecSb1Cmp,nRecSb4

DbSelectArea("SB1")
DbSetOrder(1)
DbSeek( xFilial("SB1") + cCodIni,.T. )
ProcRegua(Reccount())

While !eof() .And. SB1->B1_Filial == xFilial("SB1") .And.;
	SB1->B1_Cod  >= cCodIni          .And.;
	SB1->B1_Cod  <= cCodFim
	
	If Substr(SB1->B1_Cod, TamP + 1, TamL + TamC) == ZeroLin + ZeroCol
		DbSelectArea("SB1")
		DbSkip()
		Loop
	Endif
	
	DbSelectArea("SB4")
	DbSetOrder(1)
	If SB1->B1_TIPO == "PA"  .OR. SB1->B1_TIPO == "PI"
		If !DbSeek(xFilial("SB4") + Left(SB1->B1_Cod, TamP))
			MsgBox(STR0010+Left(SB1->B1_Cod, TamP),STR0011,"INFO") //"Erro. Produto nao cadastrado na tabela SB4: "###"Informando..."
			dbSelectArea("SB1")
			dbSkip()
			Loop
		Endif
	EndIf
	
	DbSelectArea( "SB1")
	Cor            := Substr(b1_Cod,tamp+1,Taml) + Space(6 - Taml)
	Tam           := Substr(B1_Cod,tamP+Taml+1,TamC)  //... Tamanho da Referencia
	nRecSb1    := Recno()
	Prod_Prim  := Sb1->B1_Cod
	VariaTam   := 0
	cComPon   := ""
	Per_Cons   :=0
	
	DbSelectArea("LAL")
	DbSetOrder(1)
	DbSeek( xFilial("LAL") + Left(Prod_Prim,Tamp) )
	While !eof() .And. LAL->LAL_Filial               ==xFilial("LAL") .And.;
		Left(LAL_CODREF,TamP) == Left(Prod_Prim,Tamp)
		For I :=1 to 12
			vConsumo := "SB4->B4_CON" + Alltrim(Str(I))
			If ! Empty(&(VConsumo))
				dbSelectArea("LAM")
				dbSetorder(1)
				dbSeek(xFilial("LAM") + &(VConsumo) + Tam,.F.)
				If Found()
					If &("LAL->LAL_CON" + AllTrim(Str(I))) > 0.00
						Per_Cons := LAM->LAM_Perc      // % variavel do tamanho
						VariaTam := i
					EndIf
				Endif
			Endif
		Next
		DbSelectArea("LAL")
		
		CorComp  := SubStr(LAL->LAL_Cod, TamP + 1, TamL)
		CodComp := LAL->LAL_ComPon
		CodMp     := LAL->LAL_Cod
		
		If CorComp == ZeroLin
			wCod_Prod := Left(Prod_Prim,Tamp) + Space(9 - Tamp)
			dbSelectArea("LAK")
			dbSetorder(1)
			dbseek( xFilial("LAK") + SubStr(wCod_Prod+Space(09),1,9) + SubStr(Cor+Space(06),1,6) + SubStr(CodComp+Space(15),1,15),.F. )
			If Found()
				CorComp := Left(LAK->LAK_Ccoord,tamL)
				RefComp  := Left(LAK->LAK_Mp,tamP) + Space(9 - Tamp)
				TamComp := Substr(LAK->LAK_Mp,TamP+TamL+1,TamC)
			Else
				dbSelectArea("LAL")
				dbSkip()
				Loop
			Endif
		Endif
		
		DbSelectArea("SB1")
		Dbseek( xFilial("SB1") + Left(RefComp,TamP) )
		
		DbSelectArea("SB4")
		DbSetOrder(1)
		nRecPASb4 := RecNo()
		If DbSeek( xFilial("SB4") + Left(RefComp,TamP))
			VarCons := B4_VarCons
		Endif
		DbGoTo(nRecPASb4)
		
		If TamComp == ZeroCol
			nAchei := 1
			cTam   := alltrim(tam)
			DbSelectArea("SB1")
			Dbseek( xFilial("SB1") + Left(RefComp,TamP)  + Left(CorComp,Taml),.T.)
			While !eof() .And. SB1->B1_Filial==xFilial("SB1") .And.;
				Left(SB1->B1_Cod,TamP+Taml) == Left(RefComp,TamP)+ Left(CorComp,Taml)  // Verifica apenas produto principal + cor
				xTam := Substr(SB1->B1_Cod , Tamp+TamL + 1, TamC )
				If xTam <> ZeroCol
					nAchei := 2
					DbSelectArea('SBV') 
					DbSetOrder(1)
					If !DbSeek( xFilial("SBV") + Tab_Mat +  xTam )
						MsgBox(Substr(cUsuario,7,13) + STR0012 + tab_mat+xTam+"-"+sb1->b1_cod,STR0011,"INFO") //", Nao localizei na tabela de materiais a chave "###"Informando..."
					EndIF
					
					n1 := At("(",BV_Descri)
					n2 := At(")",BV_Descri)
					cTCoord := Substr(BV_Descri,n1+1 , n2-n1-1)
					
					While .t. .and. n1 > 0
						n1 := At(",",cTCoord)
						If N1 == 0
							wTam := Trim( cTCoord)
							cTCoord := ""
						Else
							wTam := Left( cTCoord,N1-1)
							cTCoord := Substr(cTCoord,n1+1)
						Endif
						
						If "/"$(wTam)                  //  Nova Rotina
							If cTam$(wTam)
								TamComp := Left(BV_Chave,TamC)
								nAchei := 3
								Exit
							Endif
						Else
							n1 := At("..",wTam)
							If n1 == 0
								TamMin := Trim(wTam)
								TamMax := TamMin
							Else
								TamMin := Left(wTam,N1-1)
								TamMax := Trim( Substr(wTam,N1+2) )
							Endif
							
							If TamMin <= cTam .and. TamMax >= cTam
								TamComp := Left(BV_Chave,TamC)
								nAchei := 3
								Exit
							Endif
						Endif
						
						If Len(cTCoord) == 0
							exit
						Endif
					End
				EndIf
				
				If nAchei == 3
					Exit
				Endif
				
				dbSelectArea("SB1")
				dbSkip()
			End
			
			If nAchei == 2
				MsgBox(Substr(cUsuario,7,13) + STR0013+ RefComp+ CorComp +STR0014+Left(Prod_Prim,Tamp)+STR0015+cTam,STR0011,"INFO") //", Nao localizei na tabela de materiais, tamanhos utilizados neste materiail "###" que corresponda ao produto acabado "###"Tamanho:"###"Informando..."
			Endif
		Endif
		
		/*... Buscando a variacao de consumo de materiais quando estes
		variam por tamanho
		....*/
		
		_CoefVar :=0
		If VarCons == "S"
			/*...
			- Produto varia o Consumo Conforme o tamanho do
			da referencia
			- a Descricao da tabela especifica o percentual da
			variacao 80,00...100,00...120,00(em %)
			...*/
			_CoefVar := Per_Cons
			
			If  _CoefVar==0
				MsgBox(STR0016+Prod_Prim+STR0017+Tam) //"Erro. Nao existe tabela de tamanho - Produto:"###" -Tamanho:"
			Endif
		Else
			_CoefVar := 100
		Endif
		
		Componente := Left(RefComp,Tamp) + Left(CorComp,Taml) + Left(TamComp,TamC)
		Componente := Componente + Space( 15 - Len(Componente) )
		DbSelectArea('SB1')
		If !DbSeek( xFilial("SB1") + Componente )
			MsgStop(STR0018+ Componente+STR0019+Prod_Prim) //"ERRO. Componente nao cadastrado:"###" do Produto PAI: "
		Endif
		
		If VariaTam > 0
			_nConBase := "LAL->LAL_Con"+Alltrim(Str(VariaTam))
			_ConSumo  := (&(_nConBase) * (_CoefVar/100) )
		Else
			_ConSumo  := 0
		Endif
		
		
		If SB1->B1_TIPO == "PI"
			nRecLal          := LAL->(RecNo())
			nRecLak         := LAK->(RecNo())
			nRecSb1Cmp  := SB1->(RecNo())
			nRecSb4        := SB4->(RecNo())
			
			PGeracao(SB1->B1_COD, SB1->B1_COD)
			
			SB1->(DbGoTo(nRecSb1Cmp))
			SB4->(DbGoTo(nRecSb4))
			LAL->(DbGoTo(nRecLal))
			LAK->(DbGoTo(nRecLak))
		EndIf
		
		_TipoPA :=""
		dbSelectArea("SB1")
		dbSetorder(1)
		dbSeek(xFilial("SB1")+SubStr(Prod_Prim+Space(15),1,15),.F.)
		If Found()
			_TipoPA:=SB1->B1_Tipo
		Endif
		
		_Compon:=SubStr(Alltrim(LAL->LAL_Compon)+Space(03),1,3)
		
		dbSelectArea("SG1")
		dbSetOrder(1)
		dbSeek( xFilial("SG1") +SubStr(Prod_Prim+Space(15),1,15)+SubStr(Componente+Space(15),1,15)+_Compon,.F.)
		If ! Found()
			Reclock("SG1",.t.)
			Sg1->g1_Filial     := xFilial("SG1")
			Sg1->g1_Cod      := SubStr(Prod_Prim+Space(15),1,15)
			Sg1->g1_Comp   := SubStr(Componente+Space(15),1,15)
			Sg1->g1_Trt        := _Compon
			Sg1->g1_ini        := Ctod("01/01/80")
			Sg1->g1_Fim      := Ctod("31/12/20")
			Sg1->G1_Observ := LAL->LAL_Comple
			Sg1->g1_FixVar  := "V"
		Else
			Reclock("SG1",.F.)
		Endif
		If _TipoPA=="PA"
			Sg1->g1_quant  := Sg1->g1_quant + _consumo
		Else
			Sg1->g1_quant  := _consumo
		Endif
		MsUnlock()
		
		dbSelectArea("LAL")
		dbSkip()
	Enddo
	
	GeraMOD(Prod_Prim)   // Gera Mao Obra Direta
	
	dbSelectArea("SB1")
	dbGoto(nRecSb1)
	dbSkip()
	IncProc()
EndDo

Return


STATIC FUNCTION  GeraMOD(_Produto)
If SubStr(_Produto,8,5)<>"00000"
	DbSelectArea("SG2")
	DbSetOrder(1)
	DbSeek( xFilial("SG2")+_Produto,.F.)
	While !Eof() .And. SG2->G2_Filial     ==xFilial("SG2") .And.;
		SG2->G2_Produto ==_Produto
		If Sg2->G2_TemPad > 0
			dbSelectArea("SH1")
			dbSetOrder(1)
			dbSeek( xFilial("SH1") + SG2->G2_Recurso )
			If Found()
				dbSelectArea("SB1")
				dbSetOrder(1)
				dbSeek( xFilial("SB1") + "MOD" + Sh1->H1_CCusto )
				If Found()
					dbSelectArea("SG1")
					Reclock("SG1", .T.)
					Sg1->g1_Filial     := xFilial("SG1")
					Sg1->g1_Cod      := _Produto
					Sg1->g1_Comp   := "MOD" + Sh1->H1_CCusto
					Sg1->g1_Trt        := "001"
					Sg1->g1_quant    := Sg2->G2_TemPad
					Sg1->g1_ini        := Ctod("01/01/80")
					Sg1->g1_Fim      := Ctod("31/12/20")
					Sg1->g1_FixVar  := "V"
					MsUnlock()
				Endif
			Endif
		Endif
		dbSelectArea("SG2")
		dbSkip()
	Enddo
Endif

RETURN


STATIC FUNCTION  ValidPerg()
Local i, j
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs:={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01",STR0020,STR0020,STR0020,"mv_ch1","C",9,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","L42",""}) //"Referencia              ?"
AADD(aRegs,{cPerg,"02",STR0021,STR0021,STR0021,"mv_ch2","N",1,0,0,"C","","mv_par02",STR0022,STR0022,STR0022,"","",STR0023,STR0023,STR0023,"","","","","","","","","","","","","","","","","",""}) //"Exclui todos/niveis  ?"###"Sim"###"Nao"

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

