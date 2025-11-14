#include "fivewin.ch"
#include "tbiconn.ch"

/*
+----------------------------------------------------------------------------+
+ Função	 | Flxref	| Autor | Marcelo Lopes 		  | Data : 14/07/00  +
+----------------------------------------------------------------------------+
+ Descrição  | Fluxo de Caixa determinando a data inicial                    +
+----------------------------------------------------------------------------+
+ Parâmetros | Empresa, Filial e Data Referência                             + 
+----------------------------------------------------------------------------+
+ Sintaxe	 | Flxref()											             +
+----------------------------------------------------------------------------+
+ Uso		 | Genérico 										             +
+----------------------------------------------------------------------------+
*/
Template Function EISFLUXO(ParWF)
LOCAL oVbx
LOCAL oDlg
LOCAL oFluxo
LOCAL oSimul
LOCAL nTamCol := 0

PRIVATE aSimul 	:= {	{ Ctod("") , 0 , space(6) , space(20) }    }
PRIVATE aContas	:= {}
PRIVATE aReturn	:= { "", 1,"", 0 ,0 ,0 ,"",1 }
PRIVATE aVendas	:= {}
PRIVATE adVendas		:= {}
PRIVATE adCompras 	:= {}
PRIVATE aCompras		:= {}
PRIVATE aAvFluxo		:= {}
PRIVATE nDisponivel  := 0
PRIVATE nBancos	   := 0
PRIVATE aBancos	   := {}
PRIVATE nCaixas    	:= 0
PRIVATE nAtrPagar  	:= 0
PRIVATE nAtrReceber  := 0
PRIVATE nComissoes	:= 0
PRIVATE dDataAte
PRIVATE nRegs	   	
PRIVATE cErros 	   := ""
PRIVATE cCadastro 	:= ""
PRIVATE lInverte		:= .F.
PRIVATE cArqSE1      := ""
PRIVATE cArqSE2		:= ""
PRIVATE cArqSEG		:= ""
PRIVATE cArqSEH      := ""

//----------------------------------------------------------------+
// Vari veis utilizadas para parametros						      +	  
//----------------------------------------------------------------+
mv_par01 := 30			// Numero de dias   					  +
mv_par02 := 1   		// Moeda                                  +
mv_par03 := 1  			// Filial ou Empresa                      +
mv_par04 := 0			// Considera Pedido de Vendas             +
mv_par05 := 0			// Considera Pedido de Compras            +
mv_par06 := 0			// Considera Titulos em Atraso            +
mv_par07 := 0			// Considera Comissoes                    +
mv_par08 := 1			// Considera Saldos Bancários             +
//----------------------------------------------------------------+

If Select("SX6") <> 0  //Menu

   dDataRef := dDataBase	

   If !MsgYesNo("Deseja Gerar o Arquivo?","Fluxo de Caixa")
     Return .f.
   Endif

Else  //Job
  Prepare Environment Empresa ParWF[1] Filial ParWF[2]
  
  if Len(ParWF) < 3
	dDataRef := dDataBase      
  else
    dDataRef := ctod(ParWF[3])    	
  endif 
 
Endif
  
ChkTemplate("VIFLUXO")

nRegs := SM0->(Reccount())

//dDataref  := dDataEis
dDataIni := dDataref
dDataAte := dDataini + mv_par01
//dDataFin := dDataref + mv_par01

//----------------------------------------------------------------+
// Cria Arquivo Temporario                                        +
//----------------------------------------------------------------+
aCampos := {}
aAdd(aCampos, {"DataRef"  ,"D",08,00})
aAdd(aCampos, {"cSaldo"   ,"N",11,02})
aAdd(aCampos, {"cPagar"   ,"N",11,02})
aAdd(aCampos, {"cReceber" ,"N",11,02})
aAdd(ACampos, {"cDispon"  ,"N",11,02})
_cdir := ALLTRIM(getmv("MV_EISDIR"))

/*cNomeArq :=_cDir+"FLUXOEIS"

if FILE(cNomeArq + ".DBF")

  Ferase(cNomeArq+".DBF")
//  Ferase(cIndex+OrdBagExt())
endif

if !File(cNomeArq + ".DBF")
  DBCreate(cNomeArq,aCampos,"DBFCDXADS")
endif  

cEIS := cNomeArq

USE &cEis ALIAS EIS SHARED NEW VIA "DBFCDXADS" */

_cNomeArq := "FLUXOEIS"

#IFDEF TOP
  IF TCCanOpen(_cNomeArq)
     TCDelFile(_cNomeArq)
  ENDIF
  DBCreate(_cNomeArq,aCampos, "TOPCONN")
  DbUseArea(.T.,"TOPCONN",_cNomeArq,"EIS")
#ELSE
//  if FILE(_cNomeArq + ".DBF")
//     Ferase(cIndex+OrdBagExt())
//  endif

  if !File(_cNomeArq + ".DBF")
     DBCreate(_cNomeArq,aCampos,"DBFCDXADS")
  endif  
  cEIS := _cNomeArq
  USE &cEis ALIAS EIS SHARED NEW VIA "DBFCDXADS" 
#ENDIF  

DBSelectArea("EIS")

cIndex  := CriaTrab(nil,.f.)
// cria indice para a tabela de trabalho
IndRegua("EIS",cIndex,"Dtos(DataRef)" ,,,"Selecionando Registros...",.F.)
DBGoTop()

If mv_par01 == 0
	mv_par01 := 1
EndIf

fc020Inds()
fc020Vencidos()
fc020Comis()

If fc020Disp() != 1
	dbSelectArea("SE1")
	RetIndex("SE1")
	dbSeek(xFilial())

	dbSelectArea("SE2")
	RetIndex( "SE2" )
	dbSeek(xFilial())

	dbSelectArea("SA6")
	RetIndex( "SA6" )
	dbSeek(xFilial())

	dbSelectArea("SEG")
	RetIndex( "SEG" )
	dbSeek(xFilial())

	dbSelectArea("SEH")
	RetIndex( "SEH" )
	dbSeek(xFilial())

	#IFNDEF PROTHEUS
		InterruptUnRegister()
	#ENDIF

	Return

Endif

Processa({|lEnd| fc020array()})  // Chamada com regua

#IFNDEF PROTHEUS
	InterruptRegister({|| GpfControl() })
#ENDIF

//oMainWnd:CoorsUpdate()	// Atualiza as corrdenadas da Janela MAIN

dbSelectArea("SE1")
RetIndex( "SE1" )
Set Filter To
Ferase(cArqSE1+OrdBagExt())
dbSelectArea("SE2")
RetIndex( "SE2" )
Set Filter To
Ferase(cArqSE2+OrdBagExt())
dbSelectArea("SA6")
RetIndex( "SA6" )
Set Filter To
dbSelectArea("SEG")
RetIndex( "SEG" )
Set Filter To
Ferase(cArqSEG+OrdBagExt())
dbSelectArea("SEH")
RetIndex( "SEH" )
Set Filter To
Ferase(cArqSEH+OrdBagExt())

#IFNDEF PROTHEUS
	InterruptUnRegister()
#ENDIF

dbSelectArea("EIS")
DBCloseArea()


ConOut(" Template Fluxo de Caixa Gerado ")
Return NIL

/*/
+----------------------------------------------------------------------------+
+ Função	 |fc020Inds | Autor | Wagner Xavier 		  | Data | 02/01/96  +
+----------------------------------------------------------------------------+
+ Descrição  |Monta os indices condicionais								     +
+----------------------------------------------------------------------------+
+ Sintaxe	 |fc020Inds()											         +
+----------------------------------------------------------------------------+
*/

Static Function FC020INDS()

LOCAL nIndSE1, nIndSE2, nIndSEG, nIndSEH

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica n£mero de filiais do sistema 							  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SM0")
dDataAte := dDataini + mv_par01
If mv_par03 == 2 .and. nRegs > 1
	//
	// Contas a Receber
	//
	dbSelectArea("SE1")
	cArqSE1 := CriaTrab("",.f.)
	IndRegua("SE1",cArqSE1,"DTOS(E1_VENCREA)+E1_NOMCLI+E1_PREFIXO+E1_NUM+E1_PARCELA",,,)
	dbCommit()
	nIndSE1 := RetIndex("SE1") + 1
	#IFNDEF TOP
		dbSetIndex(cArqSE1+OrdBagExt())
	#ENDIF
	dbSetOrder(nIndSE1)
	//
	// Contas a Pagar
	//
	dbSelectArea("SE2")
	cArqSE2 := criatrab("",.f.)
	IndRegua("SE2",cArqSE2,"DTOS(E2_VENCREA)+E2_NOMFOR+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO",,,)
	dbCommit()
	nIndSE2 := RetIndex("SE2") + 1
	#IFNDEF TOP
		dbSetIndex(cArqSE2+OrdBagExt())
	#ENDIF
	dbSetOrder(nIndSE2)
	//
	// Aplica‡”es e Emprestimos
	//
	dbSelectArea("SEG")
	cArqSEG := criatrab("",.f.)
	IndRegua("SEG",cArqSEG,"DTOS(EG_DATARES)+EG_BANCO+EG_AGENCIA+EG_CONTA",,,)
	dbCommit()
	nIndSEG := RetIndex("SEG") + 1
	#IFNDEF TOP
		dbSetIndex(cArqSEG+OrdBagExt())
	#ENDIF
	dbSetOrder (nIndSEG)

	dbSelectArea("SEH")
	cArqSEH := criatrab("",.f.)
	IndRegua("SEH",cArqSEH,"EH_STATUS+EH_BANCO+EH_AGENCIA+EH_CONTA",,,)
	dbCommit()
	nIndSEH := RetIndex("SEH") + 1
	#IFNDEF TOP
		dbSetIndex(cArqSEH+OrdBagExt())
	#ENDIF
	dbSetOrder(nIndSEH)

EndIf

/*
+----------------------------------------------------------------------------+
+ Função	 |fc020venc | Autor | Wagner Xavier 		  | Data | 02/01/96  +
+----------------------------------------------------------------------------+
+ Descrição  | Mostra os titulos Vencidos até dDataBase-1 					 +
+----------------------------------------------------------------------------+
+ Sintaxe	 |fc020Venc()											         +
+----------------------------------------------------------------------------+
*/

Static Function FC020VENCIDOS()
LOCAL dDataVenc

If ! (mv_par03 == 2 .and. nRegs > 1 )
	SE1->(dbSetOrder(7))
	SE2->(dbSetOrder(3))
Endif

dbSelectArea("SE2")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Soma Titulos vencidos - a receber e a pagar						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par06 == 1	 // Considera titulos em atraso
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma Contas a pagar vencida pela data de Vencimento			³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dDataVenc := dDataini-1
	dbSelectArea("SE2")
	If mv_par03 == 1
		SE2->(dbSeek(cFilial+DtoS(CtoD("01/01/60")),.T.))
	Else
		SE2->(dbSeek(DtoS(CtoD("01/01/60")),.t.))
	EndIF
	While ! SE2->(EOF()) .And. SE2->E2_VENCREA <= dDataVenc
		IF mv_par03 == 1 .and. SE2->E2_FILIAL != cFilial
			Exit
		EndIF
		If SE2->E2_TIPO == "PA "
			SE2->(dbSkip())
			Loop
		EndIF
		If SE2->E2_SALDO == 0
			SE2->(dbSkip())
			Loop
		EndIF
		If SE2->E2_FLUXO == "N"
			dbSkip()
			Loop
		EndiF
		nSaldo:=xMoeda(SE2->E2_SALDO+SE2->E2_ACRESC,SE2->E2_MOEDA,mv_par02,SE2->E2_VENCREA)
		If Substr(SE2->E2_TIPO,3,1) == "-" .or. SE2->E2_TIPO $ MV_CPNEG
			nAtrPagar -= nSaldo
		Else
			nAtrPagar += nSaldo
		Endif
		SE2->(dbSkip())
	Enddo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma Contas a receber vencida pela data de Vencimento		³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	dbSelectArea("SE1")
	If mv_par03 == 1
		SE1->(dbseek(cFilial+Dtos(CtoD("01/01/60")) ,.t.))
	Else
		SE1->(dbSeek(DtoS(CtoD("01/01/60")),.t.))
	Endif
	While ! SE1->(EOF()) .and. SE1->E1_VENCREA <= dDataVenc
		If mv_par03 == 1 .and. cFilial != SE1->E1_FILIAL
			Exit
		Endif
		If SubStr(SE1->E1_TIPO,1,2) == "RA"  .or. SE1->E1_TIPO == "IR-"
			SE1->(dbSkip())
			Loop
		Endif
		If SE1->E1_SALDO == 0
			dbSkip()
			Loop
		Endif
		If SE1->E1_FLUXO == "N"
			dbSkip()
			Loop
		EndIF
		IF SE1->E1_SITUACA != "2" .And. SE1->E1_SITUACA != "7"
			If Substr(SE1->E1_TIPO,3,1) = "-" .or. SE1->E1_TIPO $ MV_CRNEG
				nAtrReceber -= (xMoeda(SE1->E1_SALDO-SE1->E1_IRRF,SE1->E1_MOEDA,mv_par02,DataValida(SE1->E1_VENCTO,.T.)))
			Else
				nAtrReceber += (xMoeda(SE1->E1_SALDO-SE1->E1_IRRF,SE1->E1_MOEDA,mv_par02,DataValida(SE1->E1_VENCTO,.T.)))
			Endif
		Endif
		SE1->(dbSkip())
	Enddo
	If nAtrReceber # 0 .or. nAtrPagar # 0
//		MsgAlert(OemToAnsi(STR0015) + Transform(nAtrPagar,"@E 99999,999,999.99")+Chr(13)+OemToAnsi(STR0016) + Transform(nAtrReceber,"@E 99999,999,999.99"),OemToAnsi(STR0017) ) //"Total de Atrasados a Pagar   : "###"Total de Atrasados a Receber : "###"Titulos Atrasados"
	Endif
Endif

nDisponivel:=nAtrReceber-nAtrPagar
Return nil

/*
+----------------------------------------------------------------------------+
+ Função    |fc020Comis| Autor | Wagner Xavier			  | Data | 02/01/96  |
+----------------------------------------------------------------------------+
+ Descrição |Mostra as comissões a serem pagas 						         +
+----------------------------------------------------------------------------+
+ Sintaxe	|fc020Comis() 												     +
+----------------------------------------------------------------------------+
*/

Static Function Fc020Comis()

If mv_par07 == 1
	dbSelectArea("SE3")
	If mv_par03 == 2 .and. nRegs > 1
		dbGoTop()
	Else
		dbSeek(xFilial())
	End
	While !Eof()
		If mv_par03 == 1 .and. E3_FILIAL != xFilial()
			Exit
		End

		If Empty(SE3->E3_DATA)
			nComissoes += xMoeda(SE3->E3_COMIS,1,mv_par02)
		End
		dbSkip()
	End
	If nComissoes # 0
//		MsgAlert(OemToAnsi(STR0018) + Transform(nComissoes,"@E 99999,999,999.99"),OemToAnsi(STR0019) ) //"Comiss”es a Pagar : "###"Comiss”es"
	End
	nDisponivel-=nComissoes
End
Return Nil

/*
+----------------------------------------------------------------------------+
+ Função	 |fc020Disp | Autor | Wagner Xavier 		  | Data | 02/01/96  +
+----------------------------------------------------------------------------+
+ Descrição  |Calcula a disponibilidade imediata						     +
+----------------------------------------------------------------------------+
+ Sintaxe	 |fc020Disp()												     +
+----------------------------------------------------------------------------+
*/

Static Function FC020DISP(oFluxo,oVbx)
LOCAL cMarca	 := GetMark()
LOCAL aCampos	:= {	 {"OK"        ,"C",02,0 },;
	{"BANCO"     ,"C",03,0 },;
	{"AGENCIA"   ,"C",06,0 },;
	{"CONTA"     ,"C",06,0 },;
	{"NREDUZ"    ,"C",15,0 },;
	{"SALATUA"   ,"N",17,2 } }

LOCAL cArqTrab := CriaTrab( aCampos )
Local oDlg,oSalBancos,oSalCaixas
Local nOpca 	 := 1
LOCAL cTMPBanco, cTMPAgencia, cTMPConta, cTMPNome, nTMPSaldo := 0
Local dTMPData
Local nIndSE8 := 0
Local cIndSE8 := ""
Local lSldBco := .F.
Local cBancoCx

cBancoCx := GetMV("MV_CARTEIR")

dbUseArea( .T.,, cArqTrab, "TMP", if(.F. .OR. .F., !.F., NIL), .F. )
//Index on Banco To &cArqTrab
IndRegua("TMP",cArqTrab,"BANCO",,,)
dbSetIndex( cArqTrab +OrdBagExt())
dbSelectArea( "TMP" )

nCaixas	:= 0
nBancos	:= 0
aBancos  := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Considera ou n„o saldos banc rios. 							  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par08 == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra o arquivo de bancos											  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( MV_PAR03 == 2 ) // Por Empresa
		dbSelectArea("SE8")
		cIndSE8 := CriaTrab(,.F.)
		IndRegua("SE8",cIndSE8,"E8_BANCO+E8_AGENCIA+E8_CONTA+Dtos(E8_DTSALAT)",,,)
		nIndSE8 := RetIndex("SE8")	
		nIndSE8++
		#IFNDEF TOP
			dbSetIndex(cIndSE8+ordBagExt())
		#ENDIF
	Else
		nIndSE8 := 1	
	EndIf
	dbSelectarea("SA6")
	dbSetOrder(1)
	If ( MV_PAR03 == 1 )
		dbSeek( xFilial() )
	Else
		dbGotop()
	EndIf
	While !Eof() .and. If( MV_PAR03==1,A6_FILIAL == xFilial("SA6"),.T.)
		If ( SA6->A6_FLUXCAI $ "S " )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica banco a banco a disponibilidade imediata				  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SE8")
			dbSetOrder( nIndSE8 )

			cTMPBanco  := SA6->A6_COD
			cTMPAgencia:= SA6->A6_AGENCIA
			cTMPConta  := SA6->A6_NUMCON
			cTMPNome   := SA6->A6_NREDUZ
			lSldBco    := .F.
			If ! dbSeek(If(MV_PAR03==1,xFilial(),"")+SA6->A6_COD+SA6->A6_AGENCIA+SA6->A6_NUMCON+DtoS(dDataini),.T.)
				dbSkip(-1)
				dTMPData := SE8->E8_DTSALAT
				While ( !Bof() .And. If(MV_PAR03 == 1,xFilial()==SE8->E8_FILIAL,.T.) .And.;
						SA6->a6_COD+SA6->A6_AGENCIA+SA6->A6_NUMCON ==;
						SE8->E8_BANCO+SE8->E8_AGENCIA+SE8->E8_CONTA .And.;
						SE8->E8_DTSALAT == dTMPData )
					dbSkip( -1 )
					lSldBco := .T.
				End				
				If ( lSldBco )
					dbSkip(1)
				EndIf		
			EndIf

			If ( !Eof() .And. SA6->A6_COD+SA6->A6_AGENCIA+SA6->A6_NUMCON == ;
					SE8->E8_BANCO+SE8->E8_AGENCIA+SE8->E8_CONTA .And.;
					If(mv_par03==1,xFilial("SE8") == SE8->E8_FILIAL,.T.) .And. ;
					SE8->E8_DTSALAT <= dDataini )

				nTMPSaldo := SE8->E8_SALATUA

				If SubStr(cTMPBanco,1,2) == "CX" .or. cTMPBanco$cBancoCx
					nCaixas += xMoeda( nTMPSaldo, 1 , mv_par02 )
				Else
					nBancos += xMoeda( nTMPSaldo, 1 , mv_par02 )
				EndIf
				aadd(aBancos,{cTMPBanco+cTMPAgencia+cTMPConta,cTMPNome,nTMPSaldo})

				RecLock( "TMP", .T. )
				TMP -> OK	:= cMarca
				TMP -> BANCO	:= cTMPBanco
				TMP -> AGENCIA := cTMPAgencia
				TMP -> CONTA	:= cTMPConta
				TMP -> NREDUZ  := cTMPNome
				TMP -> SALATUA := nTMPSaldo
				MsUnlock()
			EndIf	
		EndIf	
		dbSelectArea("SA6")
		dbSkip()
	EndDo
	If ( !Empty(cIndSE8) )
		dbSelectArea("SE8")
		RetIndex("SE8")
		dbClearFilter()	
		Ferase(cIndSE8+OrdBagExt())
	EndIf

	TMP ->( dbGotop() )
Endif
dbSelectArea("TMP")
dbCloseArea()
fErase( cArqTrab + ".DBF" )
fErase( cArqTrab + OrdBagExt() )

dbSelectArea("SA6")

Return nOpca

/*
+----------------------------------------------------------------------------+
+ Função    |Fc020Array| Autor | Valter G. Nogueira Jr | Data | 16/03/94     +
+----------------------------------------------------------------------------+
+ Descrição |Monta o array principal para montagem do Browse. 			     +
+----------------------------------------------------------------------------+
+ Uso	    V³Finc020														 +
+----------------------------------------------------------------------------+
*/

Static Function FC020ARRAY(oFluxo,oVbx)
LOCAL j
LOCAL nDias 	:=dDataAte - dDataini
LOCAL dDataVenc
LOCAL nDiasInt
LOCAL nJurDiario
LOCAL nValJuros
LOCAL nValGanho
LOCAL nEl
Local cNomeArq

cSuf := Str(mv_par02,1)

dDataAte:=dDataini + mv_par01				//Data Final do Fluxo

ProcRegua(SE1->(RecCount())+SE2->(RecCount())+SEG->(RecCount())+;
	SEH->(RecCount())+SC6->(RecCount())+SC7->(RecCount()))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ler carteira de Pedidos de Venda e Compra 						³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF Len(aVendas) == 0 //so a primeira vez
	If mv_par04 == 1
		fc020Venda()
		IncProc()
	End
End
IF Len(aCompras) == 0
	If mv_par05 == 1
		fc020Compra()
		IncProc()
	End
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe programa externo - importacoes					³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File("AVFLUXO.EXE")
	cNomeArq:=CriaTrab(Nil,.F.)
	WaitRun("AVFLUXO.EXE " + cNomeArq, 1)
	FC020AVFluxo(cNomeArq)					// Cria array para exibir no fluxo
Endif

aContas := {}

For j:=1 To nDias
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma Contas a pagar pela data de Vencimento 						³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dDataVenc := dDataini+j-1
	Aadd(aContas,{dDataVenc,0,0,0 })
	dbSelectArea("SE2")
	If mv_par03 == 2 .and. nRegs > 1
		SE2->(dbSeek(DtoS(dDataVenc),.T.))
	Else
		SE2->(dbSetOrder(3))
		SE2->(dbSeek(cFilial+DtoS(dDataVenc),.T.))
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma todos titulos a pagar com o mesmo vencimento 				³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While ! SE2->(EOF()) .And. SE2->E2_VENCREA == dDataVenc

		If mv_par03 == 1 .and. SE2->E2_FILIAL != cFilial
			Exit
		End

		If SE2->E2_TIPO == "PA "
			SE2->(dbSkip())
			Loop
		End

		IF SE2->E2_SALDO == 0
			SE2->(dbSkip())
			Loop
		End

		If SE2->E2_FLUXO == "N"
			dbSkip()
			Loop
		End

		nSaldo:=xMoeda(SE2->E2_SALDO+SE2->E2_ACRESC,SE2->E2_MOEDA,mv_par02,SE2->E2_VENCREA)

		If Substr(SE2->E2_TIPO,3,1) = "-" .or. SE2->E2_TIPO $ MV_CPNEG
			aContas[j][2] -= nSaldo
		Else
			aContas[j][2] += nSaldo
		End
		SE2->(dbSkip())
	End
	IncProc()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe emprestimo a pagar no dia						³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SEG")
	If mv_par03 == 2 .and. nRegs > 1
		SEG->(dbSeek(DtoS(dDataVenc)))
	Else
		SEG->(dbSetOrder(2))
		SEG->(dbSeek(cFilial+Dtos(dDataVenc)))
	Endif

	While ! SEG->(Eof()) .and. SEG->EG_DATARES == dDataVenc

		If mv_par03 == 1 .and. SEG->EG_FILIAL != cFilial
			Exit
		End

		IF SEG->EG_TIPO != "EMP"
			SEG->(dbSkip())
			Loop
		End

		nDiasInt := SEG->EG_DATARES-SEG->EG_DATA //Dias de Intervalo
		nJurDiario:= SEG->EG_TAXA/nDiasInt			//Juros Diario
		nValJuros := SEG->EG_VALOR+((SEG->EG_VALOR*nJurDiario)/100)*nDiasInt
		nValGanho := nValJuros- SEG->EG_VALOR
		nValJuros -= nValGanho* SEG->EG_IMPOSTO/100 //Impostos
		aContas[j][2] += xMoeda(nValJuros,1,mv_par02,dDataVenc)
		dbSelectArea("SEG")
		SEG->(dbSkip( ) )
	End
	IncProc()

	dbSelectArea("SEH")
	If mv_par03 == 2 .and. nRegs > 1
		SEH->(dbSeek("A"))
	Else
		SEH->(dbSetOrder(2))
		SEH->(dbSeek(xFilial("SEH")+"A"))
	EndIf

	While ( !SEH->(Eof()) .And.;
			If(MV_PAR03==1,xFilial("SEH")==SEH->EH_FILIAL,.T.) .And.;
			SEH->EH_STATUS == "A" )
		If ( SEH->EH_APLEMP == "EMP" )
			If ( Empty(SEH->EH_DATARES) .And. J==1 ) .Or.;
					( SEH->EH_DATARES == dDataVenc )
				nValJuros := xMoeda(SEH->EH_SALDO,SEH->EH_MOEDA,1)
			Else
				nValjuros := 0
			EndIf
			If ( (Empty(SEH->EH_DATARES) .And. J==1 ) .Or.;
					( SEH->EH_DATARES == dDataVenc) )
				aValAplic := Fa171Calc(dDataVenc)
				nValJuros += aValAplic[2,2]
			EndIf
			IF mv_par02 == 1
				aContas[j][2] += nValJuros
			Else
				dbSelectArea("SM2")
				HelpMoeda(mv_par02,dDataVenc,"NOTAXAS")
				aContas[j][2] += nValJuros/&('SM2->M2_MOEDA'+cSuf)
			EndIf
		EndIf
		dbSelectArea("SEH")
		SEH->(dbSkip( ) )
	EndDo
	IncProc()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma Contas a receber pela data de Vencimento				  	   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SE1")	
	If mv_par03 == 2 .and. nRegs > 1
		SE1->(dbSeek(DTOS(dDataVenc) ,.T.))
	Else
		SE1->(dbSetOrder( 7 ))
		SE1->(dbSeek(cFilial+DtoS(dDataVenc),.T.))
	Endif

	While ! SE1->(EOF()) .and. SE1->E1_VENCREA == dDataVenc

		If mv_par03 == 1 .and. cFilial != SE1->E1_FILIAL
			Exit
		End

		If Subs(SE1->E1_TIPO,1,2) == "RA" .OR. SE1->E1_TIPO == "IR-"
			SE1->(dbSkip())
			Loop
		End

		If SE1->E1_SALDO == 0
			dbSkip()
			Loop
		End

		IF SE1->E1_FLUXO == "N"
			dbSkip()
			Loop
		End

		IF SE1->E1_SITUACA != "2" .And. SE1->E1_SITUACA != "7"
			IF Substr(SE1->E1_TIPO,3,1) = "-" .or. SE1->E1_TIPO $ MV_CRNEG
				aContas[j][3] -= xMoeda(SE1->E1_SALDO-SE1->E1_IRRF,SE1->E1_MOEDA,mv_par02,DataValida(SE1->E1_VENCTO,.T.))
			Else
				aContas[j][3] += xMoeda(SE1->E1_SALDO-SE1->E1_IRRF,SE1->E1_MOEDA,mv_par02,DataValida(SE1->E1_VENCTO,.T.))
			End
		End
		SE1->(dbSkip())
	End
	IncProc()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe emprestimo a pagar no dia						³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SEG")
	If mv_par03 == 2 .and. nRegs > 1
		SEG->(dbSeek(Dtos(dDataVENC)))
	Else
		SEG->(dbSetOrder(2))
		SEG->(dbSeek(cFilial+Dtos(dDataVenc)))
	Endif

	While ! SEG->(Eof()) .and. SEG->EG_DATARES == dDataVenc

		If mv_par03 == 1 .and. SEG->EG_FILIAL != cFilial
			Exit
		End

		IF SEG->EG_TIPO = "EMP"
			SEG->(dbSkip())
			Loop
		End

		nDiasInt := SEG->EG_DATARES-SEG->EG_DATA //Dias de Intervalo
		nJurDiario:= SEG->EG_TAXA/nDiasInt			//Juros Diario
		nValJuros := SEG->EG_VALOR+((SEG->EG_VALOR*nJurDiario)/100)*nDiasInt
		nValGanho := nValJuros- SEG->EG_VALOR
		nValJuros -= nValGanho* SEG->EG_IMPOSTO/100 //Impostos
		aContas[j][3] += xMoeda(nValJuros,1,mv_par02,dDataVenc)
		dbSelectArea("SEG")
		SEG->(dbSkip())
	End
	dbSelectArea("SEH")
	If ( MV_PAR03 == 2 .and. nRegs > 1 )
		SEH->(dbSeek("A"))
	Else
		SEH->(dbSetOrder(2))
		SEH->(dbSeek(xFilial("SEH")+"A"))
	EndIf
	While (!SEH->(Eof()) .And.;
			If(MV_PAR03==1,xFilial("SEH")==SEH->EH_FILIAL,.T.) .And.;
			SEH->EH_STATUS=="A" )
		IF ( SEH->EH_APLEMP != "EMP" )
			If ( Empty(SEH->EH_DATARES) .And. J==1 ) .Or.;
					( SEH->EH_DATARES == dDataVenc )
				nValJuros := SEH->EH_SALDO
			Else
				nValjuros := 0
			EndIf
			If ( (Empty(SEH->EH_DATARES) .And. J==1 ) .Or.;
					( SEH->EH_DATARES == dDataVenc) )
				aValAplic := Fa171Calc(dDataVenc)
				nValJuros += aValAplic[5]-aValAplic[2]-aValAplic[3]-aValAplic[4]
			EndIf
			If ( MV_PAR02 == 1 )
				aContas[j][3] += nValJuros
			Else
				dbSelectArea("SM2")
				HelpMoeda(mv_par02,dDataVenc,"NOTAXAS")
				aContas[j][3] += nValJuros/&('SM2->M2_MOEDA'+cSuf)
			EndIf
		EndIf
		dbSelectArea("SEH")
		dbSkip()
	EndDo

	nEl := 0
	IF Len(aVendas)>0
		nEl := Ascan(adVendas,dDataVenc)
	End
	IF nEl != 0 .and. mv_par04 == 1
		aContas[j][3]+= aVendas[nEl][2]
	End

	nEl := 0
	IF Len(aCompras) > 0
		nEl := Ascan(adCompras,dDataVenc)
	End

	IF nEl != 0 .and. mv_par05 == 1
		IF mv_par02 == 1
			aContas[j][2] += aCompras[nEl][2]
		Else
			dbSelectArea("SM2")
			HelpMoeda(mv_par02,dDataVenc,"NOTAXAS")
			aContas[j][2] += aCompras[nEl][2]/&('SM2->M2_MOEDA'+cSuf)
		End
	End

	nEl := 0
	IF Len(aAvfluxo) > 0
		nEl := Ascan(aAvFluxo,{|x| x[1] == dDataVenc})
	End
	IF nEl != 0 .and. mv_par05 == 1
		IF mv_par02 == 1
			aContas[j][2] += aAvFluxo[nEl][2]
		Else
			dbSelectArea("SM2")
			HelpMoeda(mv_par02,dDataVenc,"NOTAXAS")
			aContas[j][2] += aAvFluxo[nEl][2]/&('SM2->M2_MOEDA'+cSuf)
		End
	End

Next j

if oFluxo != nil
	SetGraph(oVbx)
	oFluxo:SetArray(aContas)
	If (Len(aContas) < 1)
		Help(" ", 1, "FC020DIAS")
		Return(.F.)
	EndIf
	oFluxo:bLine	:= { || {DtoC(aContas[oFluxo:nAt,1]),;
		AjustRIGHT(aContas[oFluxo:nAt,2]),;
		AjustRIGHT(aContas[oFluxo:nAt,3]),;
		AjustRIGHT(aContas[oFluxo:nAt,4]) } }
	#IFNDEF PROTHEUS
		InValidateRect(oFluxo:hWnd,.t.)
		oFluxo:BeginPaint()
		oFluxo:Paint()
		oFluxo:EndPaint()
	#ENDIF
	oFluxo:Refresh()
End
fc020Saldo()

/*
+----------------------------------------------------------------------------+
+ Função    |fc020Saldo| Autor | Wagner Xavier			  | Data | 			 +
+----------------------------------------------------------------------------+
+ Descrição |Monta colunas de Disponibilidades								 +
+----------------------------------------------------------------------------+
+ Sintaxe	| fc020Saldo()												     +
+----------------------------------------------------------------------------+
+    Uso	| FINC020														 +
+----------------------------------------------------------------------------+
*/

static Function FC020SALDO()

Local j
nDisponivel := (nBancos + nCaixas + nAtrReceber - nAtrPagar - nComissoes) // Saldo Inicial
Dataj := dDataIni


For j := 1 To Len(aContas)  

RecLock( "EIS", .T. )

EIS->dataref  := Dataj
EIS->cSaldo   := nDisponivel
EIS->cPagar   := aContas[j][2]
EIS->cReceber := aContas[j][3]

nDisponivel := nDisponivel-aContas[j][2]+aContas[j][3]

EIS->cDispon := nDisponivel

Dataj := Dataj + 1
dbskip()
Next j
Return

/*
+----------------------------------------------------------------------------+
+ Função	 | SetGraph | Autor | Ary Medeiros			  | Data |			 +
+----------------------------------------------------------------------------+
+ Descrição  | Inicializa dados do Grafico								     +
+----------------------------------------------------------------------------+
+   Uso		 | FINC020												         +
+----------------------------------------------------------------------------+
*/

Static Function SETGRAPH(oVbx)
Local i, nMaxValor := 0, nEscala

*** Recurso n„o utilizado...?!
*** VBXArrayAT(oVbx:hCtl,15,1,nMakeLong(1,Len(aContas)))

GRF_InitData(oVbx,1,2,1,nDbl2Flt(2013262335),2)

CursorWait()

For i:= 0 to Len(aContas)-1
	GRF_SetData(oVbx,;										// Objeto
		0,;											// Serie
		i,;											// Ponto (Coluna)
		nDbl2Flt(aContas[i+1,4]),;				// Altura da Coluna
		Substr(DTOC(aContas[i+1,1]),1,5))	// Caption da Coluna
	If ABS(aContas[i+1,4]) > nMaxValor
		nMaxValor=ABS(aContas[i+1,4])
	EndIf
Next i

Cursorarrow()

nEscala := Len(AllTrim(Str(Int(nMaxValor))))
nEscala := 10**(nEscala-if(nEscala>2,1,nEscala))

GRF_EndData(oVbx,nDbl2Flt(nEscala),0,0,0)

Return nil

/*
F U N € A O de C O M P A T I B I L I Z A € A O !!
*/
Static Function FA040OK()
Local nLaco
//Return .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for altera‡Æo ou exclusÆo, lˆ do array.		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( cParametro $ "AE" )
	dData		:= aSimul[ oSimul:nAt , 1 ]
	dDtOrig    := aSimul[ oSimul:nAt , 1 ]			
	nValor	:= aSimul[ oSimul:nAt , 2 ]
	nValOrig := nValor := aSimul[ oSimul:nAt , 2 ]
	nValue	:= IIf( aSimul[ oSimul:nAt , 3 ] == "Receit" , 1 , 2 )
	nTipoOrig	:= IIf( aSimul[ oSimul:nAt , 3 ] == "Receit" , 1 , 2 )
	cHistorico := aSimul[ oSimul:nAt , 4 ]
	lEdita	:= Iif( cParametro == "A", .T. , .F. )
Endif

If nOpc == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se for inclusÆo, procura um espa‡o ou		³
	//³ abre uma linha nova no array.					³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cParametro == "I"
		If Len( aSimul ) == 1
			If Empty( aSimul[1,1] )
				nPointer := 1
			Else
				Aadd( aSimul, { Ctod("") , 0 , space(6) , space(20) } )
				nPointer := 2
			Endif
		Else
			Aadd( aSimul, { Ctod("") , 0 , space(6) , space(20) } )
			nPointer := Len( aSimul )
		Endif
		oSimul:SetArray(aSimul)
		oSimul:bLine	 := { || {DtoC(aSimul[oSimul:nAt,1]), ;
			xPadR(Transform(aSimul[oSimul:nAt,2],"@E 99999,999,999.99"),70), ;
			aSimul[oSimul:nAt,3] ,;
			aSimul[oSimul:nAt,4] } }
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³  Se for altera‡Æo ou exclusÆo, subtrai o valor do fluxo 	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cParametro $ "AE"
		nPointer := oSimul:nAt
		nElem := dDtOrig-dDataini+1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³	Vˆ pelo tipo original para gravar depois com a altera‡Æo de tipo	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF nTipoOrig == 1
			aContas[nElem][3] -= nValorig
		Else
			aContas[nElem][2] -= nValorig
		End
	Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Se for inclusÆo ou altera‡Æo lan‡a o valor no fluxo  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cParametro $ "IA"
		aSimul[ nPointer,1 ] := dData
		aSimul[ nPointer,2 ] := nValor
		aSimul[ nPointer,3 ] := Iif( nValue == 1, "Receit" , "Despes" )
		aSimul[ nPointer,4 ] := cHistorico

		nElem := dData-dDataini+1
		IF nValue == 1
			aContas[nElem][3] += nValor
		Else
			aContas[nElem][2] += nValor
		End
		aSort( aSimul,,, {|a,b| a[1] < b[1] })
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³  Se for exclusÆo, remove fisicamente a linha	 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIF cParametro == "E"
		nPointer := oSimul:nAt
		aTemp := aClone( aSimul )
		aSimul := {}
		For nlaco := 1 to Len( aTemp )
			If nlaco # nPointer .And. !Empty(aTemp[nLaco,1])
				aadd( aSimul,{ aTemp[nLaco,1] , aTemp[nLaco,2] , aTemp[nlaco,3] , aTemp[nlaco,4] } )
			Endif
		EndFor
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³  Se o array da simula‡Æo estiver zerado, cria uma linha em branco para ³
		//³  que o listbox possa funcionar. 														³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len( aSimul ) == 0
			Aadd( aSimul, { Ctod("") , 0 , space(6) , space(20) } )
		Endif			
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os list-boxes e o	³
	//³ grafico.						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSimul:SetArray( aSimul )
	oSimul:bLine	:= { || {DtoC(aSimul[oSimul:nAt,1]), ;
		xPadR(Transform(aSimul[oSimul:nAt,2],"@E 99999,999,999.99"),70), ;
		aSimul[oSimul:nAt,3] ,;
		aSimul[oSimul:nAt,4]  } }
	fc020Saldo()
	oSimul:Refresh(.f.)
	oFluxo:Refresh(.f.)
	SetGraph(oVbx)
Endif
SetFocus(nFocus)
Return Nil

/*
+----------------------------------------------------------------------------+
+ Função    |FC020REST  | Autor ³ Vinicius Barreira 	  | Data | 16/01/96  +
+----------------------------------------------------------------------------+
+ Descrição | Restaura 	simulações do disco. 								 +
+----------------------------------------------------------------------------+
+    Uso	| FINC020														 +
+----------------------------------------------------------------------------+
*/

Static Function FC020REST( oSimul,oFluxo,oVbx )
Local cFile 	:= ""
Local cArquivo := ""
Local nElemen := 0
Local xBuffer := ""
Local nLaco 	:= 0
Local nLaco2	:= 0
Local dData 	:= Ctod("")
Local nValor	:= 0
Local cTipo 	:= ""
Local cHistor := ""

If !Empty( cFile )
	If File( cFile )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³  Se j  houver uma simula‡…o em mem¢ria, pergunta se ³
		//³  haver  sobreposi‡Æo.										³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF !Empty( aSimul[1,1] )
			For nLaco := 1 to Len( aSimul )
				For nlaco2 := 1 to Len( aContas )
					If aContas[nLaco2,1] == aSimul[nLaco,1]
						IF Left( aSimul[nLaco,3], 1 ) == "D"
							aContas[nLaco2][2] -= aSimul[nlaco,2]
						Else
							aContas[nLaco2][3] -= aSimul[nLaco,2]
						EndIf
					Endif
				EndFor
			EndFor
		Endif

		aSimul := {  { Ctod("") , 0 , space(6) , space(20) }    }
		oSimul:SetArray(aSimul)
		oSimul:bLine	 := { || {DtoC(aSimul[oSimul:nAt,1]), ;
			xPadR(Transform(aSimul[oSimul:nAt,2],"@E 99999,999,999.99"),70), ;
			aSimul[oSimul:nAt,3] ,;
			aSimul[oSimul:nAt,4] } }
		nHdl:=FOPEN(cFile,0+64)
		nLidos:=0
		FSEEK(nHdl,0,0)
		nTamArq:=FSEEK(nHdl,0,2)
		FSEEK(nHdl,0,0)
		While nLidos < nTamArq
			xBuffer:=Space(45)
			FREAD(nHdl,@xBuffer,45)
			dData 	:= ctod( Subst( xBuffer,01,08) )
			nValor	:= val( Subst( xBuffer,09,09) )
			cTipo 	:= Subst( xBuffer,19,06 )
			cHistor := Subst( xBuffer,25,20 )
			cSimMoeda:= Subst( xBuffer,45,01 )

			If ( dData >= dDataini .And. dData <= dDataini+MV_PAR01 )
				If Len( aSimul ) == 1
					If Empty( aSimul[1,1] )
						nPointer := 1
					Else
						Aadd( aSimul, { Ctod("") , 0 , space(6) , space(20) } )
						nPointer := 2
					Endif
				Else
					Aadd( aSimul, { Ctod("") , 0 , space(6) , space(20) } )
					nPointer := Len( aSimul )
				Endif
				oSimul:SetArray( aSimul )
				aSimul[nPointer,1] := dData
				aSimul[nPointer,2] := xMoeda( nValor , Int(Val(cSimMoeda)) , mv_par02 )
				aSimul[nPointer,3] := cTipo
				aSimul[nPointer,4] := cHistor
			EndIf	

			nLidos += 45
		EndDo
		FCLOSE(nHdl)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se Houver conte£do, atualiza os saldos	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len( aSimul ) == 0
			aSimul := { 	{ Ctod("") , 0 , space(6) , space(20) }    }
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Procura coincidencias de datas entre os arrays do 			³
			//³ fluxo e da simula‡Æo. Em ambas a data est  na primeira		³
			//³ coluna. 																	³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nLaco := 1 to Len( aSimul )
				For nlaco2 := 1 to Len( aContas )
					If aContas[nLaco2,1] == aSimul[nLaco,1]
						IF Left( aSimul[nLaco,3], 1 ) == "D"
							aContas[nLaco2][2] += aSimul[nlaco,2]
						Else
							aContas[nLaco2][3] += aSimul[nLaco,2]
						EndIf
					Endif
				EndFor
			EndFor
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza os list-boxes e o	 ³
		//³ grafico.							³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oSimul:SetArray( aSimul )
		oSimul:bLine	 := { || {DtoC(aSimul[oSimul:nAt,1]), ;
			xPadR(Transform(aSimul[oSimul:nAt,2],"@E 99999,999,999.99"),70), ;
			aSimul[oSimul:nAt,3] ,;
			aSimul[oSimul:nAt,4] } }
		fc020Saldo()
		oSimul:Refresh(.f.)
		oFluxo:Refresh(.f.)
		SetGraph(oVbx)
	Endif
Endif

/*
+----------------------------------------------------------------------------+
+ Função    |FC020SALVA | Autor | Vinicius Barreira 	  | Data | 16/01/96  +
+----------------------------------------------------------------------------+
+ Descrição |  Salva simulações do disco. 				       		         +
+----------------------------------------------------------------------------+
+    Uso	| FINC020													     +
+----------------------------------------------------------------------------+
*/

Static Function FC020SALVA( oSimul,oFluxo,oVbx )
LOCAL oDlg
LOCAL oText
LOCAL cArquivo := space(8)
LOCAL nLaco := 0
LOCAL nHdl	:= 0

If Empty( aSimul[1,1] )
	Return Nil
Endif

If !Empty( cArquivo ) .and. Left( Alltrim( cArquivo ) ,1) # "*"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Verifica se o arquivo j  existe e pergunta se  ³
	//³	quer sobrepor. 										 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cArquivo := Alltrim( cArquivo )

	If Right( cArquivo,4 ) # ".SIM"
		cArquivo += ".SIM"
	Endif

//	IF File(cArquivo)
//		
//	Endif

	nHdl:=MSFCREATE(cArquivo,0)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ao se gravar o arquivo de simula‡Æo, desligo a op‡Æo de ano³
	//³	com 4 digitos para que uma simula‡Æo possa ser restaurada³
	//³	por qualquer usu rio, utilizando ele 2 ou 4 digitos/ano  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF Len(DTOC(dDataini)) > 10
		SET CENTURY OFF
	Endif
	For nLaco := 1 to Len( aSimul )
		cCampo := dtoc(aSimul[nLaco,1]) + Str(aSimul[nLaco,2],10,2) + ;
			aSimul[nLaco,3] + aSimul[nLaco,4] + Str(mv_par02,1,0)
		Fwrite( nHdl,cCampo,Len(cCampo) )
	Next
	FCLOSE(nHdl)
	IF Len(DTOC(dDataIni)) > 10
		SET CENTURY ON
	Endif

Endif

Return Nil

/*
+----------------------------------------------------------------------------+
+ Função    |FC020NOVA  | Autor | Vinicius Barreira 	  | Data | 16/01/96  +
+----------------------------------------------------------------------------+
+ Descrição | Reseta simula‡äes da mem¢ria. 				   				 +
+----------------------------------------------------------------------------+
+    Uso	| FINC020														 +
+----------------------------------------------------------------------------+
*/

Static Function FC020NOVA( oSimul,oFluxo,oVbx )
Local nLaco := 0
Local nElemen := 0
If Empty( aSimul[1,1] )
	Return Nil
Endif

/*
+----------------------------------------------------------------------------+
+ Função    |FC020PSIMU | Autor | Vinicius Barreira 	  | Data | 18/01/96  +
+----------------------------------------------------------------------------+
+ Descrição | Imprime a Simulação da mem¢ria.								 +
+----------------------------------------------------------------------------+
+    Uso	| FINC020														 +
+----------------------------------------------------------------------------+
*/

Static Function FC020PSIMU()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis 														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc3 := ""
Local cString:= "SE1"
Private aLinha :={}
Private cabec1,cabec2,nLastKey:=0,titulo,wnrel,tamanho:="P"
Private nomeprog :="FINC020"

If Empty( aSimul[1,1] )
	Return Nil
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao dos cabecalhos													³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cabec2:= ""

wnrel:="FINC020"            //Nome Default do relatorio em Disco
wnrel:=SetPrint(cString,wnrel,"",@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|lEnd| FC020PSIOK(@lEnd,wnRel,cString)},Titulo)

Return

/*
+----------------------------------------------------------------------------+
+  Função    |FC020PSIOK | Autor | Vinicius Barreira 	  | Data | 18/01/96  +
+----------------------------------------------------------------------------+
+ Descrição  | Imprime a Simulaçao da mem¢ria.								 +
+----------------------------------------------------------------------------+
+     Uso	 | FINC020														 +
+----------------------------------------------------------------------------+
*/

Static Function FC020PSIOK(lEnd,wnRel,cString )
Local nLaco := 0
Local nTotReceitas := 0
Local nTotDespesas := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt  := Space(10)
cbcont := 00
li  := 80
m_pag  := 01

/*
+----------------------------------------------------------------------------+
+   Função   | FC020PFLUX | Autor | Vinicius Barreira 	  | Data | 18/01/96  +
+----------------------------------------------------------------------------+
+ Descrição  | Imprime o Fluxo de Caixa									     +
+----------------------------------------------------------------------------+
+    Uso	 | FINC020														 +
+----------------------------------------------------------------------------+
*/

Static Function FC020PFLUX()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis 														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc2 :=""
Local cDesc3 :=""
Local cString:="SE1"

Private aLinha :={}
//Private aReturn:={OemToAnsi(STR0084),1,OemToAnsi(STR0085),1,2,1,"",1} //"Zebrado"###"Administracao"
//Private cPerg  :=""
Private cabec1,cabec2,nLastKey:=0,titulo,wnrel,tamanho:="P"
Private nomeprog :="FINC020"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao dos cabecalhos													³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cabec2:= ""

wnrel:="FINC020"            //Nome Default do relatorio em Disco
wnrel:=SetPrint(cString,wnrel,"",@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|lEnd| FC020PFLOK(@lEnd,wnRel,cString)},Titulo)

Return

/*
+----------------------------------------------------------------------------+
+  Função    |FC020PFLOK | Autor | Vinicius Barreira 	   Data | 18/01/96   +
+----------------------------------------------------------------------------+
+  Descrição | Imprime o Fluxo de Caixa.									 +
+----------------------------------------------------------------------------+
+    Uso	 | FINC020														 +
+----------------------------------------------------------------------------+
*/

Static Function FC020PFLOK(lEnd,wnRel,cString )
Local nLaco := 0
Local nTotReceitas := 0
Local nTotDespesas := 0
Local nDisponivel  := 0
Local cBancoCx		 := GetMV("MV_CARTEIR")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt  := Space(10)
cbcont := 00
li  := 80
m_pag  := 01

SetRegua( Len( aContas ) )

If mv_par08 == 1
	For nLaco := 1 To Len(aBancos)
		If ( aBancos[nLaco,3] != 0 )
			If ( li > 58 )
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
			EndIf
			If ( Left( aBancos[nLaco,1] ,2 ) # "CX" .and. !(aBancos[nLaco,1]$cBancoCx))
				li++
				@li, 0 PSAY Substr(aBancos[nLaco,2],1,30)
				@li,40 PSAY aBancos[nLaco,3] Picture TM(aBancos[nLaco,3],16)
			Else
				li++
				@li, 0 PSAY Substr(aBancos[nLaco,2],1,30)
				@li,40 PSAY aBancos[nLaco,3] Picture TM(aBancos[nLaco,3],16)
			Endif	
		EndIf
	Next nLaco
	If ( li > 55 )
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	EndIf

EndIf


nDisponivel := (nBancos+nCaixas)
nDisponivel += (nAtrReceber - nAtrPagar - nComissoes)

li++
For nLaco := 1 to Len( aContas )


/*
	IF lEnd
		@PROW()+1,001 PSAY OemToAnsi(STR0088)	//"CANCELADO PELO OPERADOR"
		lContinua := .F.
		Exit
	EndIF

	IncRegua()

	If li > 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	End
*/
	nDisponivel -= aContas[nlaco,2]
	nDisponivel += aContas[nLaco,3]
	nTotDespesas += aContas[ nLaco,2 ]
	nTotReceitas += aContas[ nLaco,3 ]

EndFor

If li > 55
	cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
End

/*
+----------------------------------------------------------------------------+
+  Função    |FC020FILTRO| Autor | Vinicius Barreira 	  | Data | 18/01/96  +
+----------------------------------------------------------------------------+
+  Descrição | Processa a fltragem dos dados do SE1 e do SE2.				 +
+----------------------------------------------------------------------------+
+    Uso	 | FINC020														 +
+----------------------------------------------------------------------------+
*/

Static Function FC020FILTRO(oSimul,oFluxo,oVbx)
Local nOpc := 1,nLaco,nLaco2
Local oDLg, lOk := .f., cAlias, cFiltra

dDataAte := dDataIni + mv_par01

if lOk .And. .Not.Empty( cFiltra )
	CursorWait()
	Set Filter To &cFiltra //TESTAR
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criar array para Browse dos totais Diarios							³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aContas := {}
	Processa({|lEnd| fc020array(oFluxo,oVbx)})  // Chamada com regua

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Procura coincidencias de datas entre os arrays do			³
	//³ fluxo e da simula‡Æo. Em ambas a data est  na primeira 	³
	//³ coluna.																	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nLaco := 1 to Len( aSimul )
		For nlaco2 := 1 to Len( aContas )
			If aContas[nLaco2,1] == aSimul[nLaco,1]
				IF Left( aSimul[nLaco,3], 1 ) == "D"
					aContas[nLaco2][2] += aSimul[nlaco,2]
				Else
					aContas[nLaco2][3] += aSimul[nLaco,2]
				EndIf
			Endif
		EndFor
	EndFor

	oFluxo:SetArray(aContas)
	oFluxo:bLine	:= { || {DtoC(aContas[oFluxo:nAt,1]),;
		Transform(aContas[oFluxo:nAt,2],"@E 99999,999,999.99") ,;
		Transform(aContas[oFluxo:nAt,3],"@E 99999,999,999.99") ,;
		Transform(aContas[oFluxo:nAt,4],"@E 99999,999,999.99") } }

	oSimul:Refresh(.f.)
	oFluxo:Refresh(.f.)
	SetGraph(oVbx)
	CursorArrow()
Endif

Return nil

/*/
+----------------------------------------------------------------------------+
+  Função    | FC020ANA | Autor | Vinicius Barreira	  | Data | 18/01/96      +
+----------------------------------------------------------------------------+
+  Descrição | Mostra Tela Analitica do Dia									 +
+----------------------------------------------------------------------------+
+  Sintaxe	 | FC020ANA()													 +
+----------------------------------------------------------------------------+
+    Uso	 | Genérico 													 +
+----------------------------------------------------------------------------+
*/

Static Function fc020Ana( oFluxo )
LOCAL dData 	:= ctod(""),nDiasInt,nJurDiario,nValJuros,nValGanho := 0
LOCAL aReceber := {} , aPagar := {},nReceber := 0,nPagar := 0,nEl  := 0
LOCAL cfiltro := "" , cChave := "", nFocus := GetFocus()
LOCAL oDlg,oLbx1,oLbx2,oCursor, oFont := TFont():New( "Mono AS", 6, 15 )

CursorWait()
nPosicao := oFluxo:nAt
dData := aContas[ nPosicao , 1 ]

cSuf := Str(mv_par02,1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ler Contas a Receber 													  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE1")
If mv_par03 == 2 .and. nRegs > 1
	dbSeek(DTOS(dData))
Else
	dbSetOrder( 7 )
	dbseek(cFilial+DTOS(dData))
Endif

While ! SE1->(Eof()) .and. SE1->E1_VENCREA == dData

	IF mv_par03 == 1 .and. SE1->E1_FILIAL != cFilial
		Exit
	Endif

	If Subs(SE1->E1_TIPO,1,2) == "RA" .OR. SE1->E1_TIPO == "IR-"
		SE1->(dbSkip())
		Loop
	End

	If SE1->E1_SALDO == 0
		dbSkip()
		Loop
	Endif

	IF SE1->E1_FLUXO == "N"
		dbSkip()
		Loop
	EndIf


	IF SE1->E1_SITUACA != "2" .and. SE1->E1_SITUACA != "7"
		IF mv_par02 == 1
			AADD(aReceber,SE1->E1_PREFIXO+" "+SE1->E1_TIPO+" "+PADR(SE1->E1_NUM,12)+"  "+;
				SE1->E1_PARCELA+" "+ PADC(DTOC(SE1->E1_EMISSAO),12)+" "+;
				PADL(SE1->E1_CLIENTE,20)+" "+	Subs(SE1->E1_NOMCLI,1,15)+" "+;
				PADR(Transf(Moeda(SE1->E1_SALDO-SE1->E1_IRRF,1,"R",DataValida(SE1->E1_VENCTO,.T.)),"@E 9,999,999,999.99"),17))
		Else
			AADD(aReceber,SE1->E1_PREFIXO+" "+SE1->E1_TIPO+" "+PADL((SE1->E1_NUM+"  "+;
				SE1->E1_PARCELA),14)+"  "+ PADC(DTOC(SE1->E1_EMISSAO),12)+" "+PADL(SE1->E1_CLIENTE,20)+" "+;
				Subs(SE1->E1_NOMCLI,1,15)+" "+;
				PADR(Transf(Moeda(SE1->E1_SALDO-SE1->E1_IRRF,mv_par02,"R",DataValida(SE1->E1_VENCTO,.T.)),"9,999,999,999.99"),17))
		End
		IF Substr(SE1->E1_TIPO,3,1) == "-" .or. SE1->E1_TIPO $ MV_CRNEG
			IF mv_par02 == 1
				nReceber -= Moeda(SE1->E1_SALDO,1,"R",DataValida(SE1->E1_VENCTO,.T.))
			Else
				nReceber -= Moeda(SE1->E1_SALDO,mv_par02,"R",DataValida(SE1->E1_VENCTO,.T.))
			End
		Else
			IF mv_par02 == 1
				nReceber += Moeda(SE1->E1_SALDO-SE1->E1_IRRF,1,"R",DataValida(SE1->E1_VENCTO,.T.))
			Else
				nReceber += Moeda(SE1->E1_SALDO-SE1->E1_IRRF,mv_par02,"R",DataValida(SE1->E1_VENCTO,.T.))
			End
		End
	End
	dbSkip()
End

IF Len(aVendas)>0
	nEl := Ascan(adVendas,dData)
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe aplica‡„o a ser resgatada no dia			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SEG")
If mv_par03 == 2 .and. nRegs > 1
	SEG->(dbSeek(Dtos(dData)))
Else
	SEG->(dbSetOrder(2))
	SEG->(dbSeek(cFilial+Dtos(dData)))
Endif

While ! SEG->(Eof()) .And. SEG->EG_DATARES == dData

	IF mv_par03 == 1 .and. SEG->EG_FILIAL != cFilial
		Exit
	End

	IF SEG->EG_TIPO = "EMP"
		SEG->(dbSkip())
		Loop
	End

	nValJuros := 0
	nDiasInt  := SEG->EG_DATARES-SEG->EG_DATA //Dias de Intervalo
	nJurDiario:= SEG->EG_TAXA/nDiasInt 	//Juros Diario
	nValJuros := SEG->EG_VALOR+((SEG->EG_VALOR*nJurDiario)/100)*nDiasInt
	nValGanho := nValJuros-SEG->EG_VALOR
	nValJuros -= nValGanho*SEG->EG_IMPOSTO/100 //Impostos

	IF mv_par02 == 2
		dbSelectArea("SM2")
		HelpMoeda(mv_par02,dData,"NOTAXAS")
		nValJuros := nValJuros/&('SM2->M2_MOEDA'+cSuf)
	End

	dbSelectArea("SEG")
	nReceber += nValJuros
	dbSkip()
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ler Contas a Pagar													  	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE2")
If mv_par03 == 2 .and. nRegs > 1
	SE2->(dbSeek(DTOS(dData)))
Else
	SE2->(dbSetOrder(3))
	SE2->(dbSeek(cFilial+DTOS(dData)))
End

While ! SE2->(Eof()) .And. SE2->E2_VENCREA == dData

	IF mv_par03 == 1 .and. SE2->E2_FILIAL != cFilial
		Exit
	End

	If SE2->E2_TIPO == "PA "
		SE2->(dbSkip())
		Loop
	End

	IF SE2->E2_SALDO == 0
		SE2->(dbSkip())
		Loop
	End

	If SE2->E2_FLUXO == "N"
		dbSkip()
		Loop
	EndiF

	nSaldo:=xMoeda(SE2->E2_SALDO+SE2->E2_ACRESC,SE2->E2_MOEDA,mv_par02,dData)
	AADD(aPagar,E2_PREFIXO+" "+E2_TIPO+" "+E2_NUM+IIF(Len(E2_NUM)>6," ","    ")+;
		E2_PARCELA+"  "+DTOC(E2_EMISSAO)+" "+E2_FORNECE+" "+Subs(E2_NOMFOR,1,15)+" "+;
		Transf(nSaldo,"@E 9,999,999,999.99"))
	IF Substr(SE2->E2_TIPO,3,1) = "-" .or. SE2->E2_TIPO $ MV_CPNEG
		nPagar -= nSaldo
	Else
		nPagar += nSaldo
	End
	dbSkip( )
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe emprestimo a pagar no dia.						³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SEG")
If mv_par03 == 2 .and. nRegs > 1
	SEG->(dbSeek(Dtos(dData)))
Else
	SEG->(dbSetOrder(2))
	SEG->(dbSeek(cFilial+Dtos(dData)))
EndIF

While ! SEG->(Eof()) .And. SEG->EG_DATARES == dData

	IF mv_par03 == 1 .and. SEG->EG_FILIAL != cFilial
		Exit
	End

	IF SEG->EG_TIPO != "EMP"
		SEG->(dbSkip())
		Loop
	End

	nValJuros := 0
	nDiasInt  := SEG->EG_DATARES-SEG->EG_DATA //Dias de Intervalo
	nJurDiario:= SEG->EG_TAXA/nDiasInt 	//Juros Diario
	nValJuros := SEG->EG_VALOR+((SEG->EG_VALOR*nJurDiario)/100)*nDiasInt
	nValGanho := nValJuros-SEG->EG_VALOR
	nValJuros -= nValGanho*SEG->EG_IMPOSTO/100 //Impostos
	IF mv_par02 == 2
		dbSelectArea("SM2")
		HelpMoeda(mv_par02,dData,"NOTAXAS")
		nValJuros := nValJuros/&('SM2->M2_MOEDA'+cSuf)
	End
	dbSelectArea("SEG")
	nPagar += nValJuros
	dbSkip()
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Rotina Implementada para Tratar o SEH.             			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SEH")
If mv_par03 == 2 .and. nRegs > 1
	SEH->(dbSeek("A"))
Else
	SEH->(dbSetOrder(2))
	SEH->(dbSeek(xFilial("SEH")+"A"))
EndIf

While ! SEH->(Eof())
	If SEH->EH_DATARES != dData
		SEH->(dbSkip())	
		Loop
	End

	IF mv_par03 == 1 .and. SEH->EH_FILIAL != cFilial
		Exit
	End

	IF SEH->EH_TIPO != "EMP"
		SEH->(dbSkip())
		Loop
	End

	nValJuros := 0
	nDiasInt  := SEH->EH_DATARES - SEH->EH_DATA               //Dias de Intervalo
	nJurDiario:= SEH->EH_TAXA/nDiasInt 	                    //Juros Diario
	nValJuros := SEH->EH_VALOR+((SEH->EH_VALOR*nJurDiario)/100)*nDiasInt
	nValGanho := nValJuros - SEH->EH_VALOR
	nValJuros -= nValGanho*SEH->EH_IMPOSTO / 100              //Impostos

	IF mv_par02 == 2
		dbSelectArea("SM2")
		HelpMoeda(mv_par02,dData,"NOTAXAS")
		nValJuros := nValJuros/&('SM2->M2_MOEDA'+cSuf)
	End

	dbSelectArea("SEH")
	nPagar += nValJuros
	SEH->(dbSkip())
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fim da Implementa‡Æo do SEH.                    				  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nEl:=0
IF Len(aCompras)>0
	nEl:=Ascan(adCompras,dData)
End
IF nEl != 0
	IF mv_par02==1
		nPagar+=aCompras[nEl][2]
	Else
		dbSelectArea("SM2")
		HelpMoeda(mv_par02,aCompras[nEl][1],"NOTAXAS")
		nPagar+=aCompras[nEl][2]/&('SM2->M2_MOEDA'+cSuf)
	End
End

nEl:=0
IF Len(aAvFluxo)>0
	nEl:=Ascan(aAvFluxo,{|x|x[1] == dData})
End
IF nEl != 0
	IF mv_par02==1
		nPagar+=aAvFluxo[nEl][2]
	Else
		dbSelectArea("SM2")
		HelpMoeda(mv_par02,aAvFluxo[nEl][1],"NOTAXAS")
		nPagar+=aAvFluxo[nEl][2]/&('SM2->M2_MOEDA'+cSuf)
	End
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preenche o array com uma linha para que o listbox possa funcionar.		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cReceb := aReceber[1]
cPagar := aPagar[1]

/*/
+----------------------------------------------------------------------------+
+  Função    |FC020ZOREC| Autor | Vinicius Barreira	  | Data | 19/01/96      +
+----------------------------------------------------------------------------+
+  Descrição | Mostra Detalhe do titulo da tela analitica - A receber.	     +
+----------------------------------------------------------------------------+
+   Sintaxe	 | FC020ZOREC() 											     +
+----------------------------------------------------------------------------+
+    Uso	 | Generico 													 +
+----------------------------------------------------------------------------+
*/

Static Function FC020ZOREC(oLbx2,aReceber)
Local cChave	 := ""
Local nPonteiro := ""

nPonteiro := oLbx2:GetPos()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao d  acesso a visualiza‡Æo, pois o primeiro registro do array ³
//³ apenas ‚ o cabe‡alho.														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nPonteiro == 1
	Return Nil
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indice do SE1: Filial + Prefixo + Num + Parcela + Tipo	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cChave := aReceber[ nPonteiro ]
cChave := Subst( cChave,1,3 ) + Subst( cChave,9,6 ) + ;
	Subst( cChave,16,1 ) + Subst( cChave,5,3 )
dbSelectArea("SE1")
If mv_par03 == 2 .and. nRegs > 1
	dbSeek( cChave )
Else
	dbSetOrder( 1 )
	dbseek( cFilial+cChave )
End

Return Nil

/*
+----------------------------------------------------------------------------+
+ Função    |FC020ZOPAG | Autor | Vinicius Barreira	  | Data | 19/01/96      +
+----------------------------------------------------------------------------+
+ Descrição | Mostra Detalhe do titulo da tela analitica - A Pagar .	     +
+----------------------------------------------------------------------------+
+ Sintaxe	| FC020ZOPAG() 													 +
+----------------------------------------------------------------------------+
+   Uso	    | Gen‚rico 												         +
+----------------------------------------------------------------------------+
*/

Static Function FC020ZOPAG(oLbx1,aPagar)
Local cChave	 := ""
Local nPonteiro := ""

nPonteiro := oLbx1:GetPos()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao d  acesso a visualiza‡Æo, pois o primeiro registro do array ³
//³ apenas ‚ o cabe‡alho.														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nPonteiro == 1
	Return Nil
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indice do SE1: Filial + Prefixo + Num + Parcela + Tipo	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cChave := aPagar[ nPonteiro ]
cChave := Subst( cChave,1,3 ) + Subst( cChave,9,6 ) + ;
	Subst( cChave,16,1 ) + Subst( cChave,5,3 )
dbSelectArea("SE2")
If mv_par03 == 2 .and. nRegs > 1
	dbSeek( cChave )
Else
	dbSetOrder( 1 )
	dbseek( cFilial+cChave )
Endif
Return Nil

/*/
+----------------------------------------------------------------------------+
+  Função    |AjustRIGHT | Autor | Vinicius Barreira	  | Data | 23/01/96  +
+----------------------------------------------------------------------------+
+  Descrição |Alinha valores numericos em um list-box.						 +
+----------------------------------------------------------------------------+
+  Sintaxe	 |BancDisplay													 +
+----------------------------------------------------------------------------+
*/

Static Function AjustRIGHT(nValor)
cReturn := Transform(nValor,"@E 99,999,999.99")
nTamanho := GETTextWidth(0,"99.999.999,99")
While GETTextWidth(0,cReturn) < nTamanho
	cReturn:= " "+cReturn
End
Return cReturn

/*/
+----------------------------------------------------------------------------+
+  Função    |BancDispla| Autor | Vinicius Barreira	  | Data | 23/01/96      +
+----------------------------------------------------------------------------+
+  Descrição |Mostra a disponibilidade imediata 					         +
+----------------------------------------------------------------------------+
+  Sintaxe	 |BancDisplay													 +
+----------------------------------------------------------------------------+
*/

Static Function BancDisplay( cMarca,lInverte,oSalBancos,oSalCaixas,oDlg )
Local cBancoCx
cBancoCx := GEtMv("MV_CARTEIR")

If ( IsMark("OK",cMarca,lInverte) )
	If ( Left( TMP->BANCO ,2 ) # "CX" .and. !(TMP->BANCO$cBancoCx))
		nBancos += xMoeda( TMP->SALATUA , 1 , mv_par02 )
	Else
		nCaixas += xMoeda( TMP->SALATUA , 1 , mv_par02 )
	Endif
	// O Recno do Arquivo Deve coincidir com o numero da Matriz
	aBancos[TMP->(Recno()),3] += xMoeda( TMP->SALATUA , 1 , mv_par02 )
Else
	If ( Left( TMP->BANCO ,2 ) # "CX" .and. !(TMP->BANCO$cBancoCx))
		nBancos -= xMoeda( TMP->SALATUA , 1 , mv_par02 )
	Else
		nCaixas -= xMoeda( TMP->SALATUA , 1 , mv_par02 )
	EndIf
	// O Recno do Arquivo Deve coincidir com o numero da Matriz
	aBancos[TMP->(Recno()),3] -= xMoeda( TMP->SALATUA , 1 , mv_par02 )
EndIf

oSalBancos:Refresh()
oSalCaixas:Refresh()
oDlg:Refresh()
Return Nil

/*/
+----------------------------------------------------------------------------+
+   Função  |BancDispla| Autor | Vinicius Barreira	  | Data | 23/01/96      |
+----------------------------------------------------------------------------+
+ Descrição |Mostra a disponibilidade imediata 								 |
+----------------------------------------------------------------------------+
+  Sintaxe	|BancDisplay												     +
+----------------------------------------------------------------------------+
*/

Static Function FC020Pergunte(oSimul,oFluxo,oVbx)

If Pergunte ( "FIC020",.t. )
	CursorWait()
	/* 	aContas	:= {} */
	aVendas  := {}
	adVendas  := {}
	adCompras	 := {}
	aCompras  := {}
	nDisponivel := 0
	nBancos  := 0
	nCaixas  := 0
	nAtrPagar	 := 0
	nAtrReceber := 0
	nComissoes  := 0

	fc020Inds()
	fc020Vencidos()
	fc020Comis()
	fc020Disp()
	Processa({|lEnd| fc020array(oFluxo,oVbx)})  // Chamada com regua

	aSimul	 := { { Ctod("") , 0 , space(6) , space(20) } }
	oSimul:SetArray( aSimul )
	oSimul:bLine	:= { || {DtoC(aSimul[oSimul:nAt,1]), ;
		xPadR(Transform(aSimul[oSimul:nAt,2],"@E 99999,999,999.99"),70), ;
		aSimul[oSimul:nAt,3] ,;
		aSimul[oSimul:nAt,4]  } }
	oSimul:Refresh(.f.)
	oFluxo:Refresh(.f.)
	SetGraph(oVbx)
End

/*/
+----------------------------------------------------------------------------+
+  Função    |BancDispla | Autor | Vinicius Barreira	  | Data | 23/01/96  +
+----------------------------------------------------------------------------+
+  Descrição |Mostra a disponibilidade imediata 							 +
+----------------------------------------------------------------------------+
+  Sintaxe	 ZBancDisplay													 +
+----------------------------------------------------------------------------+
*/
Static Function FC020Inverte( cMarca )
RecLock( "TMP" )
IF TMP->OK == cMarca
	TMP->OK := "  "
	MsUnLock()
Else
	TMP->OK := cMarca
	MsUnLock()
EndIf

/*/
+----------------------------------------------------------------------------+
+  Função	 |BancDispla| Autor | Vinicius Barreira	  | Data | 23/01/96      +
+----------------------------------------------------------------------------+
+  Descrição |Mostra a disponibilidade imediata 							 +
+----------------------------------------------------------------------------+
+   Sintaxe	 |BancDisplay												     +
+----------------------------------------------------------------------------+
*/

Static Function GPFControl()
Help(" ",1,"PROBSHARD")
Final("Imcompatibilidade de Hardware")

/*/
+----------------------------------------------------------------------------+
+  Função	 |FC020AVFLU| Autor | Pilar S. Albaladejo   | Data | 27/03/97    +
+----------------------------------------------------------------------------+
+  Descrição |Monta array a partir de executavel gerado fora do sistema      +
+----------------------------------------------------------------------------+
+  Sintaxe	 | 																 +
+----------------------------------------------------------------------------+
*/

Static Function FC020AvFluxo(cNomeArq)

Local cAlias := Alias(), nElem
Local dData, nValTot

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abre arquivo gerado pela rotina externa (avfluxo.exe) 		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea (.T.,,cNomeArq,"cNomeArq", NIL, .F.)
dbSelectArea("cNomeArq")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³gera matriz  para exibir no fluxo de caixa							³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ! Eof()
	dData 	:= WKVENCTO
	nValTot := WKVALOR
	nElem := Ascan(aAvFluxo,{|x| x[1] == DataValida(WKVENCTO)})
	If nElem != 0
		aAvFluxo[nElem][2]+=WKVALOR
	Else
		AADD(aAvFluxo,{DataValida(WKVENCTO),WKVALOR})
	EndIf
	dbSkip()
End

dbSelectArea("cNomeArq")
dbCloseArea()
Ferase(cNomeArq+".DBF")          // Elimina arquivos de Trabalho
Ferase(cNomeArq+OrdBagExt())		// Elimina arquivos de Trabalho

dbSelectArea(cAlias)
Return .T.



/*
+----------------------------------------------------------------------------+
+  Função    | InitGraph | Autor | Ary Medeiros			  | Data | 			 +
+----------------------------------------------------------------------------+
+  Descrição | Monta o ToolBar na Tela 										 +
+----------------------------------------------------------------------------+
+  Revisão   | Revis„o em 27.05.99 por J£lio Wittwer para chamar fun‡”es     +
+            | gr ficas gerericas criadas para compatibilizar Advanced       +
+            | com Protheus.                                                 +
+----------------------------------------------------------------------------+
+   Uso	     | FINC020													     +
+----------------------------------------------------------------------------+
*/

Static Function INITGRAPH(oVbx,oDlg)

GRF_ChartType(oVbx,2)
GRF_Chart3D(oVbx,.t.)
GRF_FixedGap(oVbx,36)

/*
----------------------- Chamadas condensadas na GRF_WinSet() ------------
oVbx:TopGap := 20
oVbx:LeftGap := 60
oVbx:BottomGap := 30
oVbx:RightGap := 15
oVbx:Grid := 1
oVbx:WallWidth := 4
oVbx:Style := nDbl2Flt(2013262335)
--------------------------------------------------------------------------
*/

**********************************************************************
* AQUI! Funcao Winset no Protheus seta coordenadas da Janela do gr fico,
* mas no advanced seta propriedades internas do gr fico.
*

#IFNDEF PROTHEUS

	GRF_WinSet(oVbx,20,60,30,15,1,4,nDbl2Flt(2013262335))

#ELSE

	GRF_WinSet(	oVbx,;
		40,;							// nTop
		int(((oDlg:nWidth)/2)+20),;  // nLeft
		int(((oDlg:nHeight)/2)-15),; // nBottom
		int(oDlg:nWidth-20),0,0,0)   // nRight

#ENDIF

Return NIL


#IFNDEF PROTHEUS

	* ----------------------------------------------------------------------------
	* Funcoes Gr ficas compatibilizadas no ADVANCED
	* Uso exclusivo do FINC020.PRW
	*
	* Recebem como primeiro parƒmetro o Objeto oVBX gerado.
	* Apenas compiladas na Vers„o WINDOWS!
	* Para a Vers„o PROTHEUS, as funcoes foram colocadas na MatxFunc.PRX
	* Para uso gen‚rico.
	* ----------------------------------------------------------------------------

	Static Function GRF_ChartType(oHandle,nTipo)
	oHandle:ChartType := nTipo
	Return NIL

	Static Function GRF_FixedGAP(oHandle,nParam)
	oHandle:FixedGAP := nParam
	Return NIL

	Static Function GRF_Chart3D(oHandle,lSeta3D)
	oHandle:Chart3D := lSeta3D
	Return NIL

	Static Function GRF_InitData( oHandle, P1, P2, P3, P4, P5 )
	VBXArrayAT(oHandle:hCtl,15,1,P1)
	VBXArrayAT(oHandle:hCtl,15,3,P2)
	VBXArrayAT(oHandle:hCtl,15,5,P3)
	oHandle:Style 		:= P4
	oHandle:Decimals	:= P5
	Return NIL

	Static Function GRF_SetData(oHandle,nSerie,nColuna,nValor,cCaption)
	oHandle:ThisSerie  := nSerie
	oHandle:ThisPoint  := nColuna
	VBXArrayAT(oHandle:hCtl,17,nColuna,nValor)
	VBXArrayAT(oHandle:hCtl,70,nColuna,cCaption)
	Return NIL

	Static Function GRF_EndData(oHandle,nScale,P1,P2,P3)
	VBXArrayAT(oHandle:hCtl,26,3,nScale)
	VBXArrayAT(oHandle:hCtl,16,1,P1)
	VBXArrayAT(oHandle:hCtl,16,3,P2)
	VBXArrayAT(oHandle:hCtl,16,5,P3)
	Return NIL

	Static Function GRF_WinSet(oHandle,nTop,nLeft,nBottom,nRight,nGrid,nWall,nStyle)
	oHandle:TopGap 	:= nTop
	oHandle:LeftGap 	:= nLeft
	oHandle:BottomGap := nBottom
	oHandle:RightGap 	:= nRight
	oHandle:Grid 		:= nGrid
	oHandle:WallWidth := nWall
	oHandle:Style 		:= nStyle
	Return NIL

#ENDIF

#IFDEF PROTHEUS

	Static Function nDbl2Flt(nNumero)	
	* ----------------------------------------------------------------------
	*	N„o implementada no protheus, e desnecess ria para parametriza‡„o
	*	Gr fica no PRotheus.
	* ----------------------------------------------------------------------
	Return nNumero

#ENDIF

User Function Tst_Fluxo()
   T_EISFLUXO({'01','01'})   
Return .T.