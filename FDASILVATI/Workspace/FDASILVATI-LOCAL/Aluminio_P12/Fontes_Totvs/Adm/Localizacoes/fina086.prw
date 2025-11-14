#include "FINA086.CH"
#Include "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#define CRLF Chr(13)+Chr(10)

Static lFWCodFil := FindFunction("FWCodFil")

// 17/08/2009 - Compilacao para o campo filial de 4 posicoes 
// 18/08/2009 - Compilacao para o campo filial de 4 posicoes
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FINA086   ³ Autor ³ Bruno Sobieski         ³ Data ³ 20.01.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³  Cancelacion de la orden de Pago.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±    
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³04.06.99³Melhor³No dejar cancelar OP si alguno de sus    ³±±
±±³              ³05.07.99³Melhor³Acierto en la generacion del archivo de  ³±±
±±³              ³        ³      ³trabajo.                                 ³±±
±±³Bruno         ³19.11.99³Melhor³Atualizacao A1_SALDUP quando usado CT.   ³±±
±±³Bruno         ³19.11.99³Melhor³Considerar parametro MV_CPNEG.           ³±±
±±³Wagner Montenegro ³08.06.10³Melhor³Alterado tratamento no cancelamento  ³±±
±±³                  ³        ³      ³da ITF no cancelamento da OP e corrig³±±
±±³                  ³        ³      ³ido contabilização do ITF.           ³±±
±±³Mayra Camargo ³09/05/13³Melhor³Se encontro error al revisar llamado     ³±±
±±³              ³        ³      ³TF2479. MarkBrow() no seleccionaba regs. ³±±
±±³              ³        ³      ³Se corrigio cambiando param. "" por null ³±±
±±³Emanuel V.V.  ³22/07/14³Melhor³TPMRHJ - Verifica si tiene retencion de  ³±±
±±³              ³        ³      ³IB y es de la provincia de Rio Negro     ³±±
±±³              ³        ³      ³para saber si procede anulacion o no.    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Fina086(nOpcAuto)        

Local aStru, cQuery, cArqTrab, cNomeArq, cChave, nIndex, cResultPE, nI
Local	aCpos		:= {}
Local aCampos		:= {} 
Local lF086NP1	:= ExistBlock ("F086NP1")
Local lF086NP2	:= ExistBlock ("F086NP2")
Local aCores		:= {}
Local cLayoutEmp 	:= ""
Local lGestao		:= .F.
Local cCompSE2	:= ""

Private lFilCanc, lDigita, lAglutina,lInverte, lExclui, nDecs
Private cMarcaTR, cCadastro	:= OemToAnsi(STR0012), aPos	:= {  8,  4, 11, 74 }
Private cLibOrd	:= Alltrim(GetMV("MV_LIBORD")) 
Private cCodDiario :=""
Private aFlagCTB := {}
Private lUsaFlag	:= SuperGetMV( "MV_CTBFLAG" , .T. /*lHelp*/, .F. /*cPadrao*/)

Private lMsfil:= .F.
Private lOrdPDesc := .F.

If cPaisLoc == "ARG"
	cLayoutEmp 	:= FWSM0Layout()
	lGestao		:= Iif( lFWCodFil, ( "E" $ cLayoutEmp .And. "U" $ cLayoutEmp ), .F. )	// Indica se usa Gestao Corporativa
	If lFWCodFil .And. lGestao
		cCompSE2 := FwModeAccess("SE2",1) + FwModeAccess("SE2",2) + FwModeAccess("SE2",3)
	Else
		cCompSE2 := If(Empty(xFilial("SE2")),"CCC","EEE")
	Endif
	If cCompSE2 == "CCC"
		If FindFunction("F850MSFIL") .And. !F850MsFil()
			Return()
		Endif
	Endif
Endif
 
AjustaSX1()

If !pergunte("PAG018")
   Return
Endif

lFilCanc := If( Mv_Par01==1,.T.,.F.)
lDigita  := If( mv_par02==1,.T.,.F.)
lAglutina:= If( mv_par03==1,.T.,.F.)
nDecs    := MsDecimais(mv_par06)

AADD(aCampos,{ "MARK"     , "C", 2, 0 })
AADD(aCampos,{ "NUMERO"   , "C", TamSX3("EK_ORDPAGO")[1], TamSX3("EK_ORDPAGO")[2] })
AADD(aCampos,{ "PROVEEDOR", "C", TamSX3("EK_FORNECE")[1], TamSX3("EK_FORNECE")[2] })
AADD(aCampos,{ "SUCURSAL" , "C", TamSX3("EK_LOJA")[1], TamSX3("EK_LOJA")[2] })
AADD(aCampos,{ "TOTALBRUT", "N", 17, nDecs})
If cPaisLoc $ "ARG|URU|BOL|PTG|ANG|PER"
	AADD(aCampos,{ "TOTALRET" , "N", 17, nDecs })
Endif
AADD(aCampos,{ "TOTALDESC", "N", 17, nDecs })
AADD(aCampos,{ "TOTALREDU", "N", 17, nDecs })
AADD(aCampos,{ "TOTALDESP", "N", 17, nDecs })
AADD(aCampos,{ "TOTALNETO", "N", 17, nDecs })
AADD(aCampos,{ "EMISION"  , "D",  8, 0 })
AADD(aCampos,{ "CANCELADA", "C",  1, 0 })
AADD(aCampos,{ "PODE" 	  , "C",  1, 0 })

If cPaisLoc $ "ARG|DOM|EQU|PER"
	AADD(aCampos,{ "SITUACAO" 	  , "C",  2, 0 })
EndIf

If cPaisLoc $ "ARG" .And. AliasInDic("FJB") .And. AliasInDic("FJC") .And. AliasInDic("FJD")
	AADD(aCampos,{ "PGTOELT" , "C",  1, 0 })	
EndIf
 
If cPaisLoc $ "MEX|ARG|PER" .and. lF086NP1
  aCampos := ExecBlock ("F086NP1",.F.,.F.,aCampos)
EndIf 

cNomeArq:=CriaTrab(aCampos)
dbUseArea(.T.,, cNomeArq,"TRB",.F.,.F.)
IndRegua("TRB",cNomeArq,"NUMERO",,,OemToAnsi(STR0001)) //"Seleccionando Registros..."

DbSelectArea("SEK")

#IFDEF TOP
	If TcSrvType() != "AS/400"
		aStru	:=	DbStruct()
		dbCloseArea()
		dbSelectArea("SA1")
	
		cQuery:= " SELECT * FROM " + RetSqlName("SEK") + " WHERE"
		cQuery+= " EK_FILIAL = '" + xFilial("SEK") + "'"
		cQuery+= " AND EK_ORDPAGO BETWEEN '"+mv_par04+"' AND '" +mv_par05+"'"
		If ExistBlock("FA086FLT")
			cResultPE := ExecBlock("FA086FLT",.F.,.F.)
			If ValType(cResultPE) == "C"
				cQuery += cResultPE
			EndIf
		EndIf	
		cQuery+= " AND D_E_L_E_T_ <> '*'"
		cQuery+= " ORDER BY EK_FILIAL,EK_ORDPAGO"
		cQuery:= ChangeQuery(cQuery)
	
		MsAguarde({ | | dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'SEK', .F., .T.) },OemToAnsi(STR0060),OemToAnsi(STR0001))
		
		For nI := 1 to Len(aStru)
			If aStru[ni,2] != 'C'
				TCSetField('SEK', aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])
			Endif
		Next
	Else
#ENDIF
		cArqTrab	:= Criatrab(NIL,.F.)
		cChave	:=	"EK_ORDPAGO"
		cCond		:= "EK_ORDPAGO>='"+mv_par04+"' .And. EK_ORDPAGO<='"+mv_par05+"' .And. EK_FILIAL=='"+xFilial("SEK")+"'"
		If ExistBlock("FA086FLT")
			cResultPE := ExecBlock("FA086FLT",.F.,.F.)
			If ValType(cResultPE) == "C"
				cCond += cResultPE
			EndIf
		EndIf	
		IndRegua("SEK",cArqTrab,cChave,,cCond,OemToAnsi(STR0001))
		dbCommit()	
		nIndex := RetIndex("SEK")
		dbSelectArea("SEK")
		#IFNDEF TOP
			DbSetIndex(cArqTrab+OrdBagExt())
		#ENDIF
		dbSetOrder(nIndex+1)
		dbGoTop()
#IFDEF TOP
	EndIf
#ENDIF

Processa({|| GeraTRB() })

#IFDEF TOP
	dbSelectArea("SEK")
	dbCloseArea()
	ChKFile("SEK")
#ENDIF

dbSelectArea("SEK")
RetIndex("SEK")
dbSetOrder(1)
DbClearFilter()

DbSelectArea("TRB")
DbGoTop()

If BOF() .and. EOF()
	Help(" ",1,"RECNO")
Else
	aCpos:={}
	AADD(aCpos,{ "MARK"     , "","" })
	AADD(aCpos,{ "NUMERO"   , "", OemToAnsi(STR0003) }) //"Ord. de PAgo"
	AADD(aCpos,{ "PROVEEDOR", "", OemToAnsi(STR0004) }) //"Proveedor"
	AADD(aCpos,{ "SUCURSAL" , "", OemToAnsi(STR0005) }) //"Suc."
	AADD(aCpos,{ "TOTALBRUT", "", OemToAnsi(STR0006),PesqPict("SEK","EK_VALOR",17,mv_par06) }) //"Total Bruto"
	If cPaisLoc $ "ARG|URU|BOL|PTG|ANG|PER"
		AADD(aCpos,{ "TOTALRET" , "", OemToAnsi(STR0007),PesqPict("SEK","EK_VALOR",17,mv_par06) }) //"Retenciones"
	Endif
	AADD(aCpos,{ "TOTALDESC", "", OemToAnsi(STR0008),PesqPict("SEK","EK_VALOR",17,mv_par06) }) //"Total Desc. PAs"
	AADD(aCpos,{ "TOTALREDU", "", OemToAnsi(STR0009),PesqPict("SEK","EK_VALOR",17,mv_par06) }) //"Total Reducido"
	AADD(aCpos,{ "TOTALNETO", "", OemToAnsi(STR0010),PesqPict("SEK","EK_VALOR",17,mv_par06) }) //"Total Neto"
	AADD(aCpos,{ "EMISION"  , "", OemToAnsi(STR0011) }) //"Emitida" 
	If cPaisLoc $ "ARG|DOM|EQU|PER"
		AADD(aCpos,{ "SITUACAO" , "", OemToAnsi("Estatus"),"@!" }) //"Status"
	Endif  
   
	If cPaisLoc $ "MEX|ARG|PER" .and. lF086NP2
		aCpos := ExecBlock ("F086NP2",.F.,.F.,aCpos)
	EndIf

	PRIVATE aRotina := MenuDef()
		
	If cPaisLoc $ "ARG|DOM|EQU|PER"                         
		
		lInverte:=.F.
		cMarcaTR := GetMark()

		fa086MBrow("TRB","MARK","SITUACAO",aCpos,cMarcaTR,nOpcAuto)
		
	Else
		cMarcaTR := GetMark()
		MarkBrow("TRB","MARK","CANCELADA+PODE",aCpos,,cMarcaTR,,,,,IIf( cPaisLoc=="COS","ValidCH('TRB')",Nil) )
	EndIf	
ENDIF

dbSelectArea("TRB")
DbCloseArea()
Ferase(cNomeArq+GetDBExtension())
Ferase(cNomeArq+OrdBagExt())
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GeraTRB  ³ Autor ³ Bruno Sobieski        ³ Data ³ 12/07/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Genera el archivo de trabajo.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FINA086                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraTRB()
Local cForAnt, cFornePg, cLojaAnt, cLojaPg, cPode, cOrdAnt, nTB, nTR, nDe, nRe
Local cSituacao := "01"
Local cPgtoElt  := ""          
Local aRegs 		:= {}
Local lCanPar		:= .F.
Local lF086NP3  	:= ExistBlock ("F086NP3")

dbSelectArea("SEK")
SEK->(DbGoTop())
ProcRegua(Reccount())
DO WHILE SEK->(!EOF())

	IF !(lFilCanc.And.EK_CANCEL)//.And.lEsUltimo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento de OPs agrupadas.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SEK->(FieldPos("EK_FORNEPG"))>0 .and. SEK->(FieldPos("EK_LOJAPG"))>0
		   If !Empty(EK_FORNEPG)
  		      cForAnt   := EK_FORNEPG
		      cLojaAnt  := EK_LOJAPG
		   Else   
		       cForAnt   := EK_FORNECE
		       cLojaAnt  := EK_LOJA
		   Endif
		Else
			cForAnt   := EK_FORNECE
		   cLojaAnt  := EK_LOJA   
		Endif
		DbSelectArea("TRB")
		If !dbSeek(SEK->EK_ORDPAGO)
			Reclock("TRB",.T.)
			TRB->PROVEEDOR:=cForAnt
			TRB->SUCURSAL :=cLojaAnt
			TRB->EMISION  :=SEK->EK_DTDIGIT
			TRB->NUMERO   :=SEK->EK_ORDPAGO
			TRB->CANCELADA:=IIF(SEK->EK_CANCEL,"S","")
			If cPaisLoc $ "MEX|ARG|PER" .and. lF086NP3
			  ExecBlock ("F086NP3",.F.,.F.,"TRB")
			EndIf
			MsUnlock()
		EndIf
		nTB		:= 0
		nTR		:= 0
		nDe		:= 0
		nRe		:= 0
		cPode		:= ""
		DbSelectArea("SEK")
		cOrdAnt	:= EK_ORDPAGO
		Do While EK_ORDPAGO==cOrdAnt.And.!EOF()
			IncProc()
			If EK_TIPODOC=="TB"
    	        If Alltrim(EK_TIPO)$("PA"+MV_CPNEG)
					nDe	+=	IIf(MV_par06==1,EK_VLMOED1,xMoeda(EK_VALOR,Max(Val(EK_MOEDA),1),mv_par06,EK_DTDIGIT,nDecs+1))
				Elseif EK_TIPO $ MVABATIM
					nRe	+=	IIf(MV_par06==1,EK_VLMOED1,xMoeda(EK_VALOR,Max(Val(EK_MOEDA),1),mv_par06,EK_DTDIGIT,nDecs+1))
				ElseIf cPaisLoc $"DOM|COS"
      				nTB	+=	IIf(MV_par06==1,EK_VALORIG,xMoeda(EK_VALOR,Max(Val(EK_MOEDA),1),mv_par06,EK_DTDIGIT,nDecs+1))
      				nDe	+=	IIf(MV_par06==1,EK_VALORIG - EK_VALOR,xMoeda(EK_VALORIG - EK_VALOR,Max(Val(EK_MOEDA),1),mv_par06,EK_DTDIGIT,nDecs+1))
  					nDe +=  IIf(MV_par06==Val(EK_MOEDA),EK_DESCONT,xMoeda(EK_DESCONT,Max(Val(EK_MOEDA),1),mv_par06,EK_DTDIGIT,nDecs+1))
				Else
					nTB	+=	IIf(MV_par06==1,EK_VLMOED1,xMoeda(EK_VALOR,Max(Val(EK_MOEDA),1),mv_par06,EK_DTDIGIT,nDecs+1))
				    nDe +=  IIf(MV_par06==Val(EK_MOEDA),EK_DESCONT,xMoeda(EK_DESCONT,Max(Val(EK_MOEDA),1),mv_par06,EK_DTDIGIT,nDecs+1))
				Endif
			ElseIf EK_TIPODOC=="RG"
				nTR	+=	IIf(MV_par06==1,EK_VLMOED1,xMoeda(EK_VALOR,Max(Val(EK_MOEDA),1),mv_par06,EK_DTDIGIT,nDecs+1))
			Elseif EK_TIPODOC=="PA"
				nTB	+= IIf(MV_par06==1,EK_VLMOED1,xMoeda(EK_VALOR,Max(Val(EK_MOEDA),1),mv_par06,EK_DTDIGIT,nDecs+1))
			Elseif EK_TIPODOC=="DE"
				nTB	+= IIf(MV_par06==1,EK_VLMOED1,xMoeda(EK_VALOR,Max(Val(EK_MOEDA),1),mv_par06,EK_DTDIGIT,nDecs+1))
			ElseIf EK_TIPODOC	==	"CP".And.EK_TIPO<>"VC "
				If SEK->(FieldPos("EK_FORNEPG"))>0 .and. SEK->(FieldPos("EK_LOJAPG"))>0
				   If !Empty(EK_FORNEPG)
						cFornePg	:= EK_FORNEPG
						cLojaPg	:= EK_LOJAPG
				   Else   
						cFornePg	:= EK_FORNECE
						cLojaPg	:= EK_LOJA
				   Endif
				Else
					cFornePg	:= EK_FORNECE
					cLojaPg	:= EK_LOJA
				EndIf    
                
				If cPaisLoc=="EQU" .AND. SA6->(FieldPos("A6_NUMCH")) > 0  
					SE2->(DbSetOrder(RETORDEM("SE2","E2_FILIAL+E2_ORDPAGO")))
					If SE2->(DbSeek(xFilial("SE2")+SEK->EK_ORDPAGO))
						Do while !SE2->(EOF()).And. AllTrim(SE2->E2_ORDPAGO)==AllTrim(SEK->EK_ORDPAGO)
							If AllTrim(SE2->E2_TIPO) ==  "CH"		
								If !lCanPar
									If  cPode <>"N"
										cPode := If(SE2->E2_VALOR==SE2->E2_SALDO,"","N")
										Exit
									EndIf	
								EndIf 
							EndIf
							SE2->(DBSkip())
						Enddo
			   		EndIf
                Else 
					DbSelectArea("SE2")
					DbSetOrder(6)                      //E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
					DbSeek(xFilial("SE2")+cFornePg+cLojaPg+Iif(cPaisLoc=="EQU" .AND. Alltrim(SEK->EK_TIPO)=="CH",PADR(POSICIONE("SEF",RETORDEM("SEF","EF_FILIAL+EF_BANCO+EF_AGENCIA+EF_CONTA+EF_TITULO"),XFILIAL("SEF")+SEK->(EK_BANCO+EK_AGENCIA+EK_CONTA+EK_ORDPAGO),"EF_PREFIXO"),TamSX3("EK_PREFIXO")[1]),SEK->EK_PREFIXO)+;
					SEK->EK_NUM+SEK->EK_PARCELA+SEK->EK_TIPO,.F.)
					/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					  ³Quando o cliente tiver feito cancelamento parcial da ordem de³
					  ³pago nao podera cancela-la ate desfaze-lo Bops 68189.        ³
					  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
					If !lCanPar
						If cPode <>"N"
							If !SE2->(Found())
								cPode := ""
							Else
								cPode := If(SE2->E2_VALOR==SE2->E2_SALDO,"","N")
							Endif
						EndIf	
					EndIf 
				Endif	
				
				//Controle de Conc. Bancária
				If cPaisLoc $ "ARG"
					aAdd(aRegs,{SEK->EK_PREFIXO,SEK->EK_NUM,SEK->EK_PARCELA,SEK->EK_TIPO,SEK->EK_FORNECE,SEK->EK_LOJA,SEK->EK_BANCO,SEK->EK_AGENCIA,SEK->EK_CONTA})
				EndIf
								
			Endif
			If (cPaisLoc == "CHI" .Or. cPaisLoc == "BRA") .And. !Empty(SEK->EK_CANPARC)
				cPode	:= "N"
				lCanPar	:= .T.
			EndIf			
			If (!Empty(SEK->EK_DTREC) .and. cLibOrd=="S")
				cPode:= "N"
			Endif
			If GetMV("MV_DATAFIN") >= SEK->EK_DTDIGIT 
				cPode:= "N"
			Endif 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verificar se o documento foi ajustado por diferencia ³
			//³de cambio com data posterio a OP                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cPaisLoc $ "ARG|BOL"
				SIX->(DbSetOrder(1))
				If SIX->(DbSeek('SFR'))
					DbSelectArea('SFR')
					DbSetOrder(1)
					DbSeek(xFilial()+"2"+SEK->EK_PREFIXO+SEK->EK_NUM+SEK->EK_PARCELA+SEK->EK_TIPO+SEK->EK_FORNECE+SEK->EK_LOJA+Dtos(SEK->EK_DTDIGIT),.T.)
					If FR_FILIAL==xFilial() .And.	FR_CHAVOR==SEK->EK_PREFIXO+SEK->EK_NUM+SEK->EK_PARCELA+SEK->EK_TIPO+SEK->EK_FORNECE+SEK->EK_LOJA.And.;
						SEK->EK_DTDIGIT <= SFR->FR_DATADI
						cPode	:=	'N'
					Endif			
				Endif
			Endif
          If cPaisLoc $ "ARG|DOM|EQU"
               		If SEK->EK_TIPODOC == "CP" .and. AllTrim(SEK->EK_TIPO) == "CH"	   
               			//Verificar Status do Cheque para verificar se é possível cancelar a Ordem de Pago.
               			If fa086VldSIX()
                  			cSituacao := "01"
			      			SEF->(dbOrderNickName("EQU09"))
               	  			If SEF->(dbSeek(xFilial("SEF")+SEK->EK_BANCO+SEK->EK_AGENCIA+SEK->EK_CONTA+SEK->EK_ORDPAGO))
                     			While ! SEF->(Eof()) .and. SEF->EF_BANCO == SEK->EK_BANCO ;
                     	 			.and. SEF->EF_AGENCIA == SEK->EK_AGENCIA ;
                     	 			.and. SEF->EF_CONTA == SEK->EK_CONTA ;  	
                     	 			.and. AllTrim(SEF->EF_TITULO) == AllTrim(SEK->EK_ORDPAGO)
                    		 		
                    		 		If SEF->EF_STATUS == "02"		//Cheque Vinculado.
                      	 				cSituacao := "03"
                     	 				Exit                    	   
                     		 		ElseIf SEF->EF_STATUS == "03" .and. !SEF->EF_IMPRESS =="S"	//Cheque Emitido.
                     	 				cSituacao := "04"
                     	 				Exit
                     	 			ElseIf SEF->EF_STATUS == "03" .and. SEF->EF_IMPRESS =="S"	//Cheque Emitido.
                     	 				cSituacao := "01"
                     	 				Exit
                     	 			ElseIf SEF->EF_STATUS == "04"	//Cheque Compensado.                     	 	
                     	    			cSituacao := "05"
                     	    			Exit
                     	 			EndIf
                     	 			SEF->(dbSkip())        
                     			End	    
                  			EndIf
               			EndIf
					EndIf
               		//Verificar Status das Retenções para verificar se é possível cancelar a Ordem de Pago.
					If SEK->EK_TIPODOC == "RG" .And. cPaisLoc="ARG"
						If xPsqSE2TX()  
							cSituacao := "05"
						EndIf
					EndIf
               	
          	EndIf
          	
	       //Ordem de Pago em Lote
			If cPaisLoc $ "ARG" .And. AliasInDic("FJB") .And. AliasInDic("FJC") .And. AliasInDic("FJD") .And. SEK->EK_TIPODOC == "CP" 
				dbSelectArea("FJB")
				FJB->(dbSetOrder(1))
				If FJB->(dbSeek(xFilial("FJB")+SEK->EK_BANCO+SEK->EK_AGENCIA+SEK->EK_CONTA+SEK->EK_NUMLOT))
					If (FJB->FJB_STATUS $ "1|3|4|6")
						dbSelectArea("FJC")
						FJC->(dbSetOrder(1))
						If FJC->(dbSeek(xFilial("FJC")+SEK->EK_BANCO+SEK->EK_AGENCIA+SEK->EK_CONTA+SEK->EK_NUMLOT+SEK->EK_ORDPAGO))
							If FJC->FJC_STATUS == "1" //Ativa
								cSituacao 	:= "07"	
								cPode		:= "N"
							EndIf 		
						EndIf
					EndIf		
				EndIf
				
				If SEK->EK_PGTOELT == "1" .And. Empty(cPgtoElt)
					cPgtoElt := "S" 	
				EndIf   
				 
			EndIf
          	   
			DbSelectArea("SEK")
			SEK->(dbSkip())
		Enddo
		
		//Conciliação Bancária
		If cPaisLoc $ "ARG"
			If FindFunction("F472VldConc")
				If F472VldConc(aRegs)
					cSituacao := "06"		
				EndIf
			EndIf		
		EndIf
		
		Reclock("TRB")
		TRB->PODE			:=	cPode
		TRB->TOTALBRUT	+=	nTB
		If cPaisLoc $ "ARG|URU|BOL|PTG|ANG|PER"
			TRB->TOTALRET +=	nTR
		Endif
		TRB->TOTALDESC	+=	nDe
		TRB->TOTALREDU	+=	nRe
		TRB->TOTALNETO	+=	(nTB-nTR-nDe-nRe)
		If cPaisLoc $ "ARG|DOM|EQU|PER"
			If cSituacao $ "01|03|04|05|06|07" .and. TRB->CANCELADA <> "S"   
				If  cPaisLoc $ "EQU" .and. cPode =="N"
					TRB->SITUACAO := "02"   //No se puede cancelar hasta ANULAR CHEQUE
				Else
					TRB->SITUACAO := cSituacao 
				Endif
			Else  
				TRB->SITUACAO := "02" 
			EndIf		
		EndIf	
		If cPaisLoc $ "ARG" .And. AliasInDic("FJB") .And. AliasInDic("FJC") .And. AliasInDic("FJD")
			TRB->PGTOELT := cPgtoElt
		EndIf
		MsUnlock()
		cSituacao 	:= "01"
		cPgtoElt	:= ""
		DbSelectArea("SEK")
	Else
	    IncProc()
	    SEK->(DbSkip())
	Endif
EndDo
Return

/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ PAGO019  ¦ Autor ¦ BRUNO SOBIESKI        ¦ Data ¦ 20.01.99 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ CANCELACION DE LA ORDEN DE PAGO                            ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ Pago018                                                    ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦  DATA    ¦ BOPS ¦                  ALTERACAO                          ¦¦¦
¦¦+----------+------+-----------------------------------------------------¦¦¦
¦¦¦20.05.99	 ¦Melhor¦Desmarcado de los elementos despues de cancelados,   ¦¦¦
¦¦¦        	 ¦      ¦ inclusion de una Regla de Procesamiento y acierto en¦¦¦
¦¦¦        	 ¦      ¦ la grabacion de la fecha de baja.                   ¦¦¦
¦¦¦04.06.99	 ¦Melhor¦Considerar titulos tipo AB- .                        ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Function fa086Cancel()
Local lExclui:=.T.
If ExistBlock("FA086OK")
	lExclui := ExecBlock("FA086OK",.F.,.F.)
Endif

If lExclui .And. ( FindFunction( "UsaSeqCor" ) .And. UsaSeqCor() )
	cCodDiario := CTBAVerDia() 
Endif
    
If lExclui

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa a gravacao dos lancamentos do SIGAPCO          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PcoIniLan("000313")
	
	Processa({ || Cancela()})  //,,,"Cancelando"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Finaliza a gravacao dos lancamentos do SIGAPCO ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PcoFinLan("000313")

	If ExistBlock("FA86CAN")
		ExecBlock("FA86CAN",.F.,.F.)
	Endif  
EndIf
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Cancela    ³ Autor ³ Lucas               ³ Data ³ 16.12.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Função para cancelar Orden de Pago.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA086                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Cancela()

Local cArquivo		:= ""
Local nHdlPrv		:= 0
Local nTotalLanc	:= 0
Local cLoteCom		:= ""
Local nLinha			:= 2
Local lLancPad71    	:= VerPadrao("571")
Local lLP515			:= VerPadrao("515")
Local cOper         	:= ""
Local cSolic        	:= ""
Local cOrdPago      	:= ""
Local cFornec       	:= ""
Local cLoja         	:= ""
Local lPgtoElt		:= .F. 
Local nColig		  :=GetNewPar("MV_RMCOLIG",0)
Local lMsgUnica:=(Iif( FindFunction("IsIntegTop"),IsIntegTop(),.F.))
#IFDEF TOP
	Local cQuery        := ""
	Local cNumOp        := ""
#ENDIF
Local cAlias		:= ""
Local cKeyImp		:= ""
Local lRet			:=.T.
Local cNumOrdPag	:= ""
Local aRespRN		:= {}
Private nSalvRec 		:= 0
Private aDiario		:={}

lOrdPDesc := .F.

BeginTran()

DbSelectArea("TRB")
DbGoTop()
ProcRegua(Reccount())
Do While !EOF() .and. lret
	IncProc()
	If IsMArk("MARK",cMarcaTR,lInverte)
		VerRetIB(@aRespRN)
		If a086chkSEF() .And. a086chSFE() .And. a086checkTX()

			DbSelectArea("SEK")
			DbSetOrder(1)
			If DbSeek(xFilial("SEK")+TRB->NUMERO)
				cNumOrdPag := TRB->NUMERO
			EndIf
			Do While xFilial("SEK")==SEK->EK_FILIAL.AND.TRB->NUMERO==SEK->EK_ORDPAGO
			
				If len(aRespRN) > 0 .and. CCO->(FieldPos("CCO_CRETOP")) > 0 ;
					.and. CCO->(FieldPos("CCO_IMPRET")) > 0 .and. cPaisLoc=="ARG" ;
					.and. SUBSTR(SEK->EK_TIPO,1,2) $ "IB" .and. SEK->EK_EST == "RN"

					If (aRespRN[1][1] == "2" .and. aRespRN[1][2] = .F. .and. aRespRN[1][3] == .T.)
						SEK->(DbSkip())
						Loop
					Endif
				Endif 
				
				If cPaisLoc == "COL" .And. SEK->EK_DESCONT <> 0
					lOrdPDesc := .T.
				EndIf
				
				//Valida se é pagamento eletrônico
				If cPaisLoc $ "ARG" .And. AliasInDic("FJB") .And. AliasInDic("FJC") .And. AliasInDic("FJD")
					If 	TRB->PGTOELT == "S"
						lPgtoElt := .T.
					EndIf
				EndIf
				
				// Se Portugal, Alimenta aDiario
				If ( FindFunction( "UsaSeqCor" ) .And. UsaSeqCor() )
					AADD(aDiario,{"SEK",SEK->(RECNO()),cCodDiario,"EK_NODIA","EK_DIACTB"})
				Endif
				
				If SEK->EK_TIPODOC=="CP"
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Grava os lancamentos nas contas orcamentarias SIGAPCO    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					PcoDetLan("000313","04","FINA085A",.T.)
					xDelChqPr(lPgtoElt)
				ElseIf SEK->EK_TIPODOC=="CT"
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Grava os lancamentos nas contas orcamentarias SIGAPCO    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					PcoDetLan("000313","03","FINA085A",.T.)
					xAtuaChqTer()
				ElseIf SEK->EK_TIPODOC$"TB" .And. !lPgtoElt
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Grava os lancamentos nas contas orcamentarias SIGAPCO    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					PcoDetLan("000313","01","FINA085A",.T.)
					xAtuaSE2()
				ElseIf SEK->EK_TIPODOC$"RG"  
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Grava os lancamentos nas contas orcamentarias SIGAPCO    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					PcoDetLan("000313","01","FINA085A",.T.)
					If lLP515
						dbSelectArea("SX5")
						dbSeek(xFilial()+"09FIN")
						cLoteCom:=IIF(Found(),Trim(X5_DESCRI),"FIN")
						nHdlPrv := HeadProva( cLoteCom,;
					    	                  "PAGO019",;
					        	              Substr( cUsuario, 7, 6 ),;
					            	          @cArquivo )
	
						If nHdlPrv <= 0
							Help(" ",1,"A100NOPROV")
						EndIf
					
					Endif
					
					xDelSE2TX(@nTotalLanc,nHdlPrv,cLoteCom,@nLinha,@aFlagCTB)
					
					IF nTotalLanc > 0 
						// Envia para Lan‡amento Cont bil					    	
						RodaProva(  nHdlPrv,nTotalLanc)

						cA100Incl( cArquivo,;
	           			nHdlPrv,;
	           			3,;
	           			cLoteCom,;
	           			lDigita,;		
	           			.F.,;
	           			/*cOnLine*/,;
	           			/*dData*/,;
	           			/*dReproc*/,;
	           			@aFlagCTB,;
	           			/*aDadosProva*/,;
	           			/*aDiario*/ )
						aFlagCTB := {}  // Limpa o coteudo apos a efetivacao do lancamento
					Endif
										
								
				Endif
				
				RecLock("SEK",.F.)
				Replace SEK->EK_CANCEL With .T.
				MsUnLock()
				 
				If nColig >0  .and. IntePMS() .And. SEK->EK_TIPODOC=="PA" .and. !lMsgUnica
					lRet:=FA086PMS()
				Endif
				//-------------------------------------------------------
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se for para Argentina           ³
				//³FSW - Silvia Monica - 16/08/2011³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cPaisLoc $ "ARG" .And. SEK->EK_TIPODOC == "PA" .and. lRet
					If AliasInDic("FRP")
					   cSolic   := SEK->EK_SOLFUN
					   cOrdPago := SEK->EK_ORDPAGO
					   cOper    := "E"                     
					   cFornec  := SEK->EK_FORNECE
					   cLoja    := SEK->EK_LOJA
					   FA585PAGTO(cSolic, cOrdPago, cOper, cFornec, cLoja)
					Endif
				Endif
			SEK->(DbSkip())
			EndDo
			If lRet//se a OP estiver apropriada no top, nao foi possivel cancelar 
				xDelRgPa(aRespRN) //Borra todos los documentos relativos a Retenciones.
				//+--------------------------------------------------------------+
				//¦ Genera asiento contable.                                     ¦
				//+--------------------------------------------------------------+
				If lLancPad71 
					//+--------------------------------------------------------------+
					//¦ Posiciona numero do Lote para Lancamentos do Financeiro      ¦
					//+--------------------------------------------------------------+
					dbSelectArea("SX5")
					dbSeek(xFilial()+"09FIN")
					cLoteCom:=IIF(Found(),Trim(X5_DESCRI),"FIN")
					nHdlPrv := HeadProva( cLoteCom,;
					                      "PAGO019",;
					                      Substr( cUsuario, 7, 6 ),;
					                      @cArquivo )
	
					If nHdlPrv <= 0
						Help(" ",1,"A100NOPROV")
					EndIf
				EndIf
	  		    xDelSE5()  //Borra todas las bajas del SE5.
				DbSelectArea("TRB")
				RecLock("TRB",.f.)
				Replace CANCELADA With "S"
				MsUnLock()
				If nHdlPrv > 0 
					SEK->(DbSetOrder(1))
					SEK->(DbSeek(xFilial("SEK")+TRB->NUMERO,.F.))
					SA2->(DbsetOrder(1))
					SA2->(DbSeek(xFilial()+SEK->EK_FORNECE+SEK->EK_LOJA))
					
					Do while !SEK->(EOF()).And.SEK->EK_ORDPAGO==TRB->NUMERO
						If ( SEK->EK_TIPODOC=="CP" )
							SA6->(DbsetOrder(1))
							SA6->(DbSeek(xFilial("SA6")+SEK->EK_BANCO+SEK->EK_AGENCIA+SEK->EK_CONTA,.F.))
						EndIf
						If SEK->EK_LA=="S"
							Do Case
								Case ( Alltrim(SEK->EK_TIPO) == Alltrim(GetSESnew("NCP")) )
									cAlias := "SF2"
								Case ( Alltrim(SEK->EK_TIPO) == Alltrim(GetSESnew("NDI")) )
									cAlias := "SF2"         
								Otherwise
									cAlias := "SF1"    
							EndCase
							cKeyImp := 	xFilial(cAlias)	+;
										SEK->EK_NUM		+;
										SEK->EK_PREFIXO	+;
										SEK->EK_FORNECE	+;
										SEK->EK_LOJA
							If ( cAlias == "SF1" )
								cKeyImp += SE1->E1_TIPO
							Endif
							Posicione(cAlias,1,cKeyImp,"F"+SubStr(cAlias,3,1)+"_VALIMP1")  
	
							If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil
								aAdd( aFlagCTB, {"EK_LA", "C", "SEK", SEK->( Recno() ), 0, 0, 0} )
							Else
								RecLock("SEK",.F.)
								Replace EK_LA With "C"
								MsUnLock()
							EndIf
	
							SE2->(dbGoTo(nSalvRec))
							dbSelectArea("SEK")
							nTotalLanc += DetProva( nHdlPrv,;
							                    	"571",;
								                    "PAGO019",;
								                    cLoteCom,;
								                    @nLinha,;
								                    /*lExecuta*/,;
								                    /*cCriterio*/,;
								                    /*lRateio*/,;
								                    /*cChaveBusca*/,;
							    	                /*aCT5*/,;
							        	            /*lPosiciona*/,;
							            	        @aFlagCTB,;
							                	    /*aTabRecOri*/,;
							                    	/*aDadosProva*/ )
						Endif
						SEK->(DbSkip())
					ENDDO
	
					//+-----------------------------------------------------+
					//¦ Envia para Lancamento Contabil, se gerado arquivo   ¦
					//+-----------------------------------------------------+
					RodaProva(  nHdlPrv,;
								nTotalLanc)
					
					//+-----------------------------------------------------+
					//¦ Envia para Lancamento Contabil, se gerado arquivo   ¦
					//+-----------------------------------------------------+
				   	lLanctOk := cA100Incl( cArquivo,;
								           nHdlPrv,;
								           3,;
								           cLoteCom,;
								           lDigita,;
								           lAglutina,;
								           /*cOnLine*/,;
								           /*dData*/,;
								           /*dReproc*/,;
								           @aFlagCTB,;
								           /*aDadosProva*/,;
								           aDiario )
					aFlagCTB := {}  // Limpa o coteudo apos a efetivacao do lancamento
					        
					If !lLanctOk .AND. !lUsaFlag
						#IFDEF TOP
							cNumOp := TRB->NUMERO
							cQuery := "UPDATE " + RetSqlName("SEK") 
							cQuery += "  SET EK_LA = 'S' "
							cQuery += "WHERE EK_ORDPAGO ='" + cNumOp + "' AND "
							cQuery += "D_E_L_E_T_ = ' ' "
							TCSqlExec( cQuery )
						#ELSE
							SEK->(DbSeek(xFilial("SEK")+TRB->NUMERO))
							While !SEK->(EOf()) .and.;
								  SEK->EK_FILIAL == xFilial("SEK") .and.;
								  SEK->EK_ORDPAGO == TRB->NUMERO
								RecLock("SEK",.F.)
								Replace EK_LA	With "S"
								MsUnLock()
								SEK->(DbSkip())
							End
						#ENDIF
					EndIf
				EndIf
			Endif//Somente executa se puder cancelar a OP
			//-------------------------------
			// Cancelamento da Pre-OP Mod II
			//-------------------------------
			If cPaisLoc == "ARG" .And. !Empty(cNumOrdPag)
				DbSelectArea("FJK")
				FJK->(DbSetOrder(2)) //FJK_FILIAL+FJK_ORDPAG+FJK_PREOP
				If FJK->(DbSeek(XFilial("FJK")+cNumOrdPag))
					While FJK->(!Eof()) .And. FJK_FILIAL+FJK_ORDPAG == XFilial("FJK")+cNumOrdPag
						RecLock("FJK",.F.)
						FJK->FJK_DTCANC := dDataBase
						FJK->(MsUnlock())
					FJK->(DbSkip())
					EndDo
				EndIf
			EndIf			
		Endif
	Endif
	DbSelectArea("TRB")
	RecLock("TRB", .F.)
	Replace MARK With ""
	MsUnLock()
	DbSkip()
EndDo
If lRet
	EndTran()
Else
	DisarmTransaction()
	msUnlockAll()
Endif

Return

/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ xDelChqPr¦ Autor ¦ BRUNO SOBIESKI        ¦ Data ¦ 20.01.99 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Borrar los registros relacionados con el Chwuqe Propio.    ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
Uso       ¦ PAGO019                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Static Function xDelChqPr(lPgtoElt)
Local nSinal	:= 1
Local cTipos	:= GetSESTipos({|| ES_RCOPGER == "1"},"2") // Debitos Inmediatos
Local aArea		:= GetArea()
Local cCampo     := ""
Local cSeqFRF    := ""
Local cCondWhile := ""
Local oDlg1	 
Local nRadio	 := 0	
Local oRadio
Local cCondicao := ""	

DEFAULT lPgtoElt := .F. //define se é pagamento eletrônico ou não

DbSelectArea("SE2")
DbSetOrder(1)
DbSeek(xFilial("SE2")+Iif(cPaisLoc=="EQU" .AND. Alltrim(SEK->EK_TIPO)=="CH",PADR(POSICIONE("SEF",RETORDEM("SEF","EF_FILIAL+EF_BANCO+EF_AGENCIA+EF_CONTA+EF_TITULO"),XFILIAL("SEF")+SEK->(EK_BANCO+EK_AGENCIA+EK_CONTA+EK_ORDPAGO),"EF_PREFIXO"),TamSX3("EK_PREFIXO")[1]),SEK->EK_PREFIXO)+;
SEK->EK_NUM+SEK->EK_PARCELA+SEK->EK_TIPO+SEK->EK_FORNECE+SEK->EK_LOJA,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Incluido o tipo 'EF' e a pesquisa de Debitos Inmediatos no SES³
//³Sergio Fuzinaka - 08.10.01                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !FOUND() .AND. !(trim(SEK->EK_TIPO)$"CA|TF|TJ|VC|EF") .AND. ((trim(SEK->EK_TIPO)$cTipos) .Or. SEK->EK_TIPO$MVCHEQUE) .And. !lPgtoElt
	// "El titulo ", " de ", " no existe."
	MsgStop(OemToAnsi(STR0021)+SEK->EK_PREFIXO+SEK->EK_NUM+" "+SEK->EK_PARCELA;
	+SEK->EK_TIPO+OemToAnsi(STR0022)+SEK->EK_FORNECE+" "+SEK->EK_LOJA+ OemToAnsi(STR0023))
ELSE
	If !(trim(SEK->EK_TIPO)$"CA|TF|TJ|VC|EF") .AND. ((trim(SEK->EK_TIPO)$cTipos) .Or. SEK->EK_TIPO$MVCHEQUE) .And. !lPgtoElt
		nSinal	:=	IIf(E2_TIPO$MV_CPNEG+"/"+MVPAGANT,-1,1)
		SA2->(DbSetOrder(1))
		If lMsFil .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SA2")
			SA2->(DbSeek(SE2->E2_MSFIL+SE2->E2_FORNECE+SE2->E2_LOJA))
		Else
			SA2->(DbSeek(xFilial()+SE2->E2_FORNECE+SE2->E2_LOJA))
		Endif
		RecLock("SA2",.F.)
		SA2->A2_SALDUP := SA2->A2_SALDUP  - SE2->E2_VLCRUZ * nSinal
		SA2->A2_SALDUPM:= SA2->A2_SALDUPM - xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,Val(GetMv("MV_MCUSTO")),SE5->E5_DATA) * nSinal
		MsUnLock()
	   RecLock("SE2",.F.)
	   DbDelete()
	   MsUnLock()
	Endif                                 
    If AllTrim(SEK->EK_TIPO)=="CA" .And. !lPgtoElt
        cOrder   := Indexord()
    	nTamPago := Tamsx3("EF_TITULO")[1]
    	cNumero  := Padr(SEK->EK_ORDPAGO,nTamPago)
    	cPref    := Space(TamSx3("EF_PREFIXO")[1])
        cParc    := Space(TamSx3("EF_PARCELA")[1])
                 
		dbSelectArea("SEF")
		dbSetOrder(3)
        dbSeek(xFilial("SEF")+ cPref +cNumero+cParc+"ORP")
        dbSetorder(cOrder)
		cCampo:=SEF->EF_TITULO

		cCondWhile := "SEF->EF_PREFIXO == cPref .and. AllTrim(SEF->EF_TITULO) == AllTrim(cNumero) .and. " 
		cCondWhile += "SEF->EF_PARCELA == cParc .and. AllTrim(SEF->EF_TIPO) == 'ORP'"
				
	ElseIf AllTrim(SEK->EK_TIPO) == "CH" .and. cPaisLoc $ "ARG|DOM" .and. AliasInDic("FRF")
		If !lPgtoElt
			RecLock("SE2",.F.)//deve ser deletado o cheque do E2.
		   	DbDelete()
		   	MsUnLock()
		EndIf
       
       DbSelectArea("FRE") 
		FRE->(dbSetOrder(3))//indice alterado de 1 para 3 Caio Quiqueto dos Santo 26/01/12
		FRE->(dbSeek(xFilial("FRE")+SEK->EK_BANCO+SEK->EK_AGENCIA+SEK->EK_CONTA+SEK->EK_TALAO))
		
    	nTamPago := Tamsx3("EF_TITULO")[1]
    	cNumero  := Padr(SEK->EK_ORDPAGO,nTamPago)

		dbSelectArea("SEF")
		SEF->(dbSetOrder(3))

      	SEF->(dbSeek(xFilial("SEF")+FRE->FRE_PREFIX+cNumero+SEK->EK_PARCELA+"CH"))  
		cCampo  := SEF->EF_TITULO 
	 			
		If cPaisLoc == "ARG"
			cCondWhile := "SEF->EF_PREFIXO == FRE->FRE_PREFIX .and.	AllTrim(SEF->EF_TITULO) == AllTrim(SEK->EK_ORDPAGO) .and. " 
			cCondWhile += "SEF->EF_PARCELA == SEK->EK_PARCELA .and. AllTrim(SEF->EF_TIPO) == 'CH'"
		Else
			cCondWhile := "SEF->EF_PREFIXO == FRE->FRE_PREFIX .and.	AllTrim(SEF->EF_NUM) == AllTrim(SEK->EK_NUM) .and. " 
			cCondWhile += "SEF->EF_PARCELA == SEK->EK_PARCELA .and. AllTrim(SEF->EF_TIPO) == 'CH'"
		EndIf
    Else
     	cNumero := SEK->EK_NUM 
     	dbSelectArea("SEF")
		dbSetOrder(1)
      	dbSeek(xFilial("SEF")+SEK->EK_BANCO+SEK->EK_AGENCIA+SEK->EK_CONTA+cNumero,.t.)
		cCampo:=SEF->EF_NUM                   

		cCondWhile := "SEF->EF_BANCO == SEK->EK_BANCO .and.	SEF->EF_AGENCIA == SEK->EK_AGENCIA .and. " 
		cCondWhile += "SEF->EF_CONTA == SEK->EK_CONTA .and. AllTrim(cNumero) == '"+AllTrim(cCampo)+"'"		
    EndIf                                                                                       
	If Found()
		While !(SEF->(Eof())) .and. SEF->EF_FILIAL == xFilial("SEF") .and. &cCondWhile.
	     	If Alltrim(UPPER(SEF->EF_ORIGEM)) $ "FINA085A|FINA095|FINA850"
	     		If AllTrim(SEF->EF_NUM) == AllTrim(SEK->EK_NUM)
					If !(cPaisLoc $ "ARG|DOM|EQU" .AND. SEF->EF_STATUS $ '06|07') //Verifica se o cheque é da Rep. Dominicana ou Equador e se não é substituido ou Devolvido
					 	IF SEF->EF_IMPRESS == "S" .AND. !SEF->EF_STATUS $ '03' 
							RecLock("SEF",.F.)
							SEF->EF_IMPRESS	:=	"C" 
							MsUnLock()
							If cPaisLoc $ "ARG|DOM|EQU"	//Anular o Cheque vinculado ao PA.
								RecLock("SEF",.F.)
								SEF->EF_STATUS := "05"
								MsUnLock()
								//Registrar Historico do Cheque (Folha de cheque cancelada por satisfação do correntista).
			        	        DbSelectArea("FRF")
	               				cSeqFRF := GetSx8Num("FRF","FRF_SEQ")
	               				RecLock("FRF",.T.)
	               				FRF->FRF_FILIAL		:= xFilial("FRF")
	               				FRF->FRF_BANCO		:= SEF->EF_BANCO
	               				FRF->FRF_AGENCIA	:= SEF->EF_AGENCIA
	               				FRF->FRF_CONTA		:= SEF->EF_CONTA
	               				FRF->FRF_NUM		:= SEF->EF_NUM
	               				FRF->FRF_PREFIX		:= SEF->EF_PREFIXO
	               				FRF->FRF_CART		:= "P"
	               				FRF->FRF_DATPAG		:= dDataBase
	               				FRF->FRF_MOTIVO		:= "20"
	               				FRF->FRF_DESCRI		:= "CHEQUE ANULADO"
	               				FRF->FRF_SEQ		:= cSeqFRF
	               				FRF->(MsUnLock())               
	               				ConfirmSX8()
							EndIf	
							If Alltrim(UPPER(SEF->EF_ORIGEM)) $ "FINA085A|FINA095|FINA850"
								Exit
							EndIf	
						Elseif !(SEF->EF_IMPRESS $ "CA")
							If cPaisLoc $ "ARG|DOM|EQU"     		//Anular Cheque vinculado ao Pago
								//Verifica se o cheque deve ser anulado ou disponibilizado para uso
								DEFINE MSDIALOG oDlg1 FROM	31,15 TO 180,350 TITLE STR0045 + " " + SEK->EK_ORDPAGO PIXEL OF oMainWnd //  "CANCELAMENTO DE CHEQUES"
								//@ 001, 002 TO 108, 268 LABEL  "" OF oDlg1  PIXEL // "Datos del Cheque"
								@ 005,005 SAY STR0095 PIXEL SIZE 160,160 Of oDlg1
								@ 025,005 SAY OemToAnsi(STR0056)+ ": " + SEK->EK_NUM PIXEL SIZE 160,160 Of oDlg1
								@ 045,005 RADIO oRadio VAR nRadio ITEMS STR0096,STR0097 SIZE 150,150 PIXEL OF oDlg1 //"Inutilizar","Disponibilizar para Uso"
								DEFINE SBUTTON FROM 047,120 TYPE 1 ENABLE OF oDlg1 ACTION (oDlg1:End(),oDlg1:End() )
								nRadio := 1
								ACTIVATE MSDIALOG oDlg1 CENTERED
		
								
								RecLock("SEF",.F.)
								//If nRadio == 0 
								
								//EndIf
								If cPaisLoc == 'BRA'
									If nRadio == 1 //Se anula o cheque
										SEF->EF_STATUS := "05"
									Else  //Se disponibiliza para uso                     
										SEF->EF_STATUS := "00"
										SEF->EF_BENEF		:= ""
										SEF->EF_VENCTO		:= Ctod("")
										SEF->EF_DATA		:= Ctod("")
										SEF->EF_DATAPAG		:= Ctod("")
										SEF->EF_HIST 		:= ""
										SEF->EF_REFTIP 		:= ""
										SEF->EF_LIBER 		:= "S"
										SEF->EF_FORNECE		:= ""
										SEF->EF_LOJA		:= ""
										SEF->EF_LA     		:= ""
										SEF->EF_SEQUENC		:= ""
										SEF->EF_PARCELA		:= ""
										SEF->EF_TITULO  	:=	""
										SEF->EF_TIPO    	:=	"CH"
										SEF->EF_IMPRESS    	:=	"" 
										SEF->EF_VALOR		:=	0  
									EndIf
								Else
									If nRadio == 1 //Se anula o cheque
										SEF->EF_STATUS := "05"
									Else                   
										SEF->EF_STATUS := "00"
									EndIf
									SEF->EF_BENEF		:= ""
									SEF->EF_VENCTO		:= Ctod("")
									SEF->EF_DATA		:= Ctod("")
									SEF->EF_DATAPAG		:= Ctod("")
									SEF->EF_HIST 		:= ""
									SEF->EF_REFTIP 		:= ""
									SEF->EF_LIBER 		:= "S"
									SEF->EF_FORNECE		:= ""
									SEF->EF_LOJA		:= ""
									SEF->EF_LA     		:= ""
									SEF->EF_SEQUENC		:= ""
									SEF->EF_PARCELA		:= ""
									SEF->EF_TITULO  	:=	""
									SEF->EF_TIPO    	:=	"CH"
									SEF->EF_IMPRESS    	:=	"" 
									SEF->EF_VALOR		:=	0  
								EndIf
							    MsUnLock()
								//Registrar Historico do Cheque (Folha de cheque cancelada por satisfação do correntista)
				                DbSelectArea("FRF")
		               			cSeqFRF := GetSx8Num("FRF","FRF_SEQ")
		               			RecLock("FRF",.T.)
		               			FRF->FRF_FILIAL		:= xFilial("FRF")
		               			FRF->FRF_BANCO		:= SEF->EF_BANCO
		               			FRF->FRF_AGENCIA	:= SEF->EF_AGENCIA   	
		               			FRF->FRF_CONTA		:= SEF->EF_CONTA
		               			FRF->FRF_NUM		:= SEF->EF_NUM
		               			FRF->FRF_PREFIX		:= SEF->EF_PREFIXO
		               			FRF->FRF_CART		:= "P"
		               			FRF->FRF_DATPAG		:= dDataBase
		               			FRF->FRF_MOTIVO		:= "20"
		               			FRF->FRF_DESCRI		:= "CHEQUE ANULADO"
		               			FRF->FRF_SEQ		:= cSeqFRF
		               			FRF->(MsUnLock())               
		               			ConfirmSX8()
		 					Else    
								RecLock("SEF",.F.)
								SEF->(dbDelete())
								MsUnLock()
							EndIf	
							If Alltrim(UPPER(SEF->EF_ORIGEM)) $ "FINA085A|FINA095"
								Exit
							EndIf					
						Endif
						
						// ATUALIZAR SALDO BANCARIO QDO CHEQUE ESTEJA LIBERADO
						If ( SEF->EF_VALOR != 0 .And. SEF->EF_LIBER != "N" ).And. !lPgtoElt
							AtuSalBco( SEF->EF_BANCO,SEF->EF_AGENCIA,SEF->EF_CONTA,SEF->EF_VENCTO,SEF->EF_VALOR,"+")
						Endif	
			
						// DELETAR REGISTRO DO CHEQUE NO SE5 QDO EXISTIR	
						dbSelectArea( "SE5" )
						dbSetOrder( 1 )
						SE5->( dbSeek(xFilial("SE5")+DtoS(SEF->EF_DATA)+SEF->EF_BANCO+SEF->EF_AGENCIA+SEF->EF_CONTA+SEF->EF_NUM,.T.) )
						While ( SE5->(!Eof()) .And. SE5->E5_DATA    == SEF->EF_DATA    .And. ;
								SE5->E5_BANCO   == SEF->EF_BANCO   .And. ;
								SE5->E5_AGENCIA == SEF->EF_AGENCIA .And. ;
								SE5->E5_CONTA   == SEF->EF_CONTA .And.;
								AllTrim(SE5->E5_NUMCHEQ) == AllTrim(SEF->EF_NUM))
		
							If !(cPaisLoc $ "ARG|DOM|EQU")
								If ( AllTrim(SE5->E5_NUMCHEQ) == AllTrim(SEF->EF_NUM) .And.;
										!(SE5->E5_TIPODOC $ "VL/BA/CM/MT/DC/JR/TL/V2/D2/V2") .And.;
										SE5->E5_MOEDA $ "C1/C2/C3/C4/C5/  " )
									If SE5->E5_TIPODOC <>"PA"	
										Reclock("SE5")
										dbDelete()
										MsUnlock()	
									EndIf
								EndIf
							Else					
								//+--------------------------------------------------------------+
								//¦ Desvincular o cheque da Ordem de Pago.                       ¦
								//+--------------------------------------------------------------+
								If AliasInDic("FRF")
									If SE5->E5_TIPODOC <> "PA"	
										Reclock("SE5")
										dbDelete()
										MsUnlock()	
									EndIf
		
									dbSelectArea("SEF")
									RecLock("SEF",.F.)
									EF_STATUS := "05"	//Anulado
									MsUnLock()
										
									//Registrar o Histórico de Compensações/devoluções
						        	DbSelectArea("FRF")
		               				cSeqFRF := GetSx8Num("FRF","FRF_SEQ")
		               				RecLock("FRF",.T.)
		               				FRF->FRF_FILIAL	 := xFilial("FRF")
		               				FRF->FRF_BANCO	 := SEF->EF_BANCO
		               				FRF->FRF_AGENCIA := SEF->EF_AGENCIA
		               				FRF->FRF_CONTA	 := SEF->EF_CONTA
		               				FRF->FRF_NUM	 := SEF->EF_NUM
		               				FRF->FRF_PREFIX	 := SEF->EF_PREFIXO
		               				FRF->FRF_CART	 := "P"
		               				FRF->FRF_DATPAG	 :=	dDataBase
		               				FRF->FRF_MOTIVO	 := "20"
		               				FRF->FRF_DESCRI	 := "CHEQUE ANULADO"
		               				FRF->FRF_SEQ	 := cSeqFRF
		               				FRF->(MsUnLock())               
		               				ConfirmSX8()							
								EndIf
							EndIf		    	
							SE5->(dbSkip())
						Enddo	
						DbSelectarea("SEF")
					EndIf
				EndIf
			EndIf
			SEF->(dbSkip())
		Enddo
	EndIf
EndIf

RestArea(aArea)

Return


/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ xAtuaChqTer        BRUNO SOBIESKI        ¦ Data ¦ 20.01.99 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Borrar los registros relacionados con el Cheque de Terceros¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
Uso       ¦ PAGO019                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Static Function xAtuaChqTer()

Local aArea := GetArea()
Local  aAreaSE5 :={}
cAliasAnt:=ALIAS()
nOrderAnt:=IndexOrd()

DbSelectArea("SE1")
DbSetOrder(2)
DbSeek(xFilial("SE1")+SEK->EK_ENTRCLI+SEK->EK_LOJCLI+SEK->EK_PREFIXO+;
SEK->EK_NUM+SEK->EK_PARCELA+SEK->EK_TIPO,.F.)
IF FOUND()
	RecLock("SE1",.F.)
	Replace E1_BAIXA     With CTOD("")
	Replace E1_SALDO     With (E1_SALDO + SEK->EK_VALOR)
	Replace E1_STATUS    WITH "A"
	Replace E1_ORDPAGO   WITH Space(tamsx3("E1_ORDPAGO")[1])
	If SE1->(FieldPos("E1_FORNECE")) > 0
		Replace E1_FORNECE   WITH Space(tamsx3("E1_FORNECE")[1])	
	EndIf	
	If SE1->(FieldPos("E1_LOJAFOR")) > 0
		Replace E1_LOJAFOR   WITH Space(tamsx3("E1_LOJAFOR")[1])	
	EndIf                                                                                                                             v   
	MsUnLock()
	SA1->(DbSetOrder(1))
	SA1->(DbSeek(xFilial()+SE1->E1_CLIENTE+SE1->E1_LOJA))
	AtuSalDup("+",SE1->E1_VALOR,SE1->E1_MOEDA,SE1->E1_TIPO,,SE1->E1_EMISSAO)
	//Apaga registro ref. a baixa do Cheque no SE5
	aAreaSE5:= SE5->(GetArea())
	DbSelectArea("SE5")
	DbSetOrder(7)
	If DbSeek(xFilial("SE5")+SEK->EK_PREFIXO+SEK->EK_NUM+SEK->EK_PARCELA+SEK->EK_TIPO+SEK->EK_ENTRCLI+SEK->EK_LOJCLI)
		MsUnLock()
		RecLock("SE5",.F.)
		DbDelete()
		MsUnLock()
	EndIf		
	SE5->(RestArea(aAreaSE5))
Endif
/*
atualiza o controle de cheques e o historico de movimentos de cheques*/
SEF->(DbSetOrder(1))
If (SEF->(DbSeek(xFilial("SEF") + SEK->EK_BANCO + SEK->EK_AGENCIA + SEK->EK_CONTA + PadR(SEK->EK_NUM,TamSX3("EF_NUM")[1]))))
	RecLock("SEF",.F.)
	Replace SEF->EF_STATUS	With "01"
	Replace SEF->EF_ORDPAGO With Space(TamSX3("EF_ORDPAGO")[1])
	MsUnlock()
Endif
If AliasInDic("FRF")
	FRF->(DbSetOrder(1))
	If (FRF->(DbSeek(xFilial("FRF") + SEK->EK_BANCO + SEK->EK_AGENCIA + SEK->EK_CONTA + SEK->EK_PREFIXO + PadR(SEK->EK_NUM,TamSX3("FRF_NUM")[1]))))
		RecLock("FRF",.F.)
		FRF->(DbDelete())
		FRF->(MsUnLock())
	Endif
Endif
RestArea(aArea)
Return()

/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ xDelSE2TX     Autor:  Totvs        		¦ Data ¦ 12.09.11 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Excluir registros de Taxas relacionadas com as retencoes	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦  		                                                  ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/

Static Function xDelSE2TX(nTotalLanc,nHdlPrv,cLoteCom,nLinha,aFlagCTB)

Local aImposto := {}
Local cPrefixo := CriaVar("E2_PREFIXO")	
Local nX		 := 0

//Indica os codigos dos impostos usados nos prefixos - DEFAULT 
Do Case
	Case cPaisLoc == "ARG"
		aImposto := {"IVA","IIB","SUS","GAN","SLI","ISI"}
	Otherwise
		aImposto := {cPrefixo} //Exclui os impostos com prefixo em branco
End Case

DbSelectArea("SE2")
SE2->(dbSetOrder(1))       

For nX := 1 to Len(aImposto)                                                                                                                                                                         
	If SE2->(dbSeek(xFilial("SE2")+aImposto[nX]+PadR(SEK->EK_ORDPAGO,TamSX3("E2_NUM")[1],"")))
		Do While (xFilial("SE2") == SE2->E2_FILIAL .And. aImposto[nX] == SE2->E2_PREFIXO .And. AllTrim(SEK->EK_ORDPAGO) == AllTrim(SE2->E2_NUM))
			nTotalLanc += DetProva( nHdlPrv,;
							          	"515",;
								      "PAGO019",;
								       cLoteCom,;
								         @nLinha,;
								      /*lExecuta*/,;
								     /*cCriterio*/,;
								       /*lRateio*/,;
								     /*cChaveBusca*/,;
							    	       /*aCT5*/,;
							         /*lPosiciona*/,;
							             @aFlagCTB,;
							           /*aTabRecOri*/,;
							           	/*aDadosProva*/ )
						
			RecLock("SE2",.F.)
			SE2->(DbDelete())
			SE2->(MsUnLock())
			SE2->(DbSkip())
		EndDo
	EndIf
Next nX
Return

/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ xPsqSE2TX     Autor:  Totvs        		¦ Data ¦ 12.09.11 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Pesquisar registros de Taxas Baixadas das retencoes	 	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦  		                                                  ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/

Static Function xPsqSE2TX()     
Local lRet := .F.
DbSelectArea("SE2")
dBSetOrder(1)    
                                                                                                                                                                         
DbSeek(xFilial("SE2")+SEK->EK_TIPO+SEK->EK_ORDPAGO)
If FOUND()
	Do While (xFilial("SE2")==SE2->E2_FILIAL.And.SEK->EK_TIPO==SE2->E2_PREFIXO.And.SEK->EK_ORDPAGO==SE2->E2_NUM)
		If SE2->E2_SALDO ==	0
			lRet := .T.  
		EndIf
		DbSkip()
	EndDo
Endif
Return lRet
/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ xDelRG     Autor:  BRUNO SOBIESKI        ¦ Data ¦ 20.01.99 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Borrar los registros relacionados con las retenciones.	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
Uso       ¦ PAGO019                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/

Static Function xDelRgPa(aRespRN)
Local lEstorna	:= (GetNewPar("MV_DELRET","D") == "E" )  
Local cZona		:= ""
Local aChave	:= {}
Local aRet		:= {}
Local nX		:= 0
Local cFornec	:= ""
Local cNum		:= ""
Local cFilSE2	:= ""
Local cImp   	:= ""
Local cDocPA	:= Substr(MVPAGANT,1,3) //"PA" para Peru

Private acerts:= {}

Default aRespRN	:= {}

cAliasAnt:=ALIAS()
nOrderAnt:=IndexOrd()
cFornec := GetMV("MV_UNIAO",.T.,"FISCO")
cFornec := Padr(cFornec,TamSX3("A2_COD")[1])
DbSelectArea("SE2")
dBSetOrder(8)
DbSeek(xFilial("SE2")+TRB->NUMERO)
If FOUND()
	Do While (xFilial("SE2")==E2_FILIAL.And.TRB->NUMERO==E2_ORDPAGO)
		If !Alltrim(E2_TIPO) $ MVNOTAFIS .And. Alltrim(UPPER(SE2->E2_ORIGEM)) $ "FINA085A|FINA850"
			If 	cPaisLoc $ "DOM|COS" .And. !(AllTrim(SE2->E2_TIPO) $ MVPAGANT) //Exclusão dos Abatimentos de Impostos 
				FRN->( DbSetOrder(2) )  
				If 	FRN->( DbSeek( xFilial("FRN") + SE2->E2_NATUREZ ) )  
					If 	!FRN->( Eof() ) .And. FRN->(xFilial("FRN") + FRN->FRN_CODNAT) 	== 	xFilial('FRN') 	+ SE2->E2_NATUREZ	
						FRM->( DbSetOrder(2) )
						FRM->( dbSeek(xFilial("FRM") + FRN->FRN_IMPOST + FRN->FRN_SEQ ) ) 
						If 	!FRM->( Eof() ) .And. FRM->(xFilial("FRM") + FRM->FRM_COD + FRM->FRM_SEQ) 	== 	xFilial('FRM') 	+ FRN->FRN_IMPOST + FRN->FRN_SEQ				
							cFatGer :=  FRM->FRM_FATGER
							If 	SE2->E2_TIPO <> MVPAGANT .And. FRM->FRM_APLICA $ "1|2"
							 	nSinal	:=	IIf(E2_TIPO $ MVPAGANT,-1,1)
								aAdd(aRet, {SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA,SE2->E2_TITPAI,SE2->E2_VALOR})
								SA2->(DbSetOrder(1))
								SA2->(DbSeek(xFilial()+SE2->E2_FORNECE+SE2->E2_LOJA))
								RecLock("SA2",.F.)
								SA2->A2_SALDUP := SA2->A2_SALDUP  - xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,1,SE2->E2_EMISSAO) * nSinal
								SA2->A2_SALDUPM:= SA2->A2_SALDUPM - xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,Val(GetMv("MV_MCUSTO")),SE2->E2_EMISSAO) * nSinal
								MsUnLock()
								RecLock("SE2",.F.)
								DbDelete()
								MsUnLock()
								SE2->(dbSkip())
							EndIf
						EndIf 
					EndIf
				EndIf		
			Elseif (cPaisLoc == "PER" .And. X3Usado("ED_OPERADT")) .And. (Alltrim(SE2->E2_TIPO)== Alltrim(cDocPA)) .And. (GetAdvFVal("SED","ED_OPERADT",xFilial("SED")+SE2->E2_NATUREZ,1,"") == "1" ) 
				RecLock("SE2",.F.)
				DbDelete()
				MsUnLock()  
			Else
				nSinal	:=	IIf(SE2->E2_TIPO $ MVPAGANT,-1,1)
				SA2->(DbSetOrder(1))
				If lMsFil .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SA2").And. SE2->E2_FORNECE <> cFornec
					SA2->(DbSeek(SE2->E2_MSFIL+SE2->E2_FORNECE+SE2->E2_LOJA))
				Else
					SA2->(DbSeek(xFilial()+SE2->E2_FORNECE+SE2->E2_LOJA))
				Endif
				RecLock("SA2",.F.)
				SA2->A2_SALDUP := SA2->A2_SALDUP  - xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,1,SE2->E2_EMISSAO) * nSinal
				SA2->A2_SALDUPM:= SA2->A2_SALDUPM - xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,Val(GetMv("MV_MCUSTO")),SE2->E2_EMISSAO) * nSinal
				MsUnLock()
				RecLock("SE2",.F.)
				DbDelete()
				MsUnLock()
			EndIf			  
		EndIf
		DbSkip()
	EndDo
Endif
/*
Apaga os registros referentes a titulos de impostos/retencoes, se ainda houver.*/
cFornec := GetMV("MV_UNIAO",.T.,"FISCO")
cFornec := Padr(cFornec,TamSX3("A2_COD")[1])
SA2->(DbSetOrder(1))
If SA2->(DbSeek(xFilial("SA2") + cFornec))
	cFilSE2 := xFilial("SE2")
	SE2->(DbSetOrder(6))
	cNum := Padr(TRB->NUMERO,TamSX3("E2_NUM")[1])
	If SE2->(DbSeek(cFilSE2 + cFornec + SA2->A2_LOJA + Space(Len(SE2->E2_PREFIXO)) + cNum))		//o prefixo sempre e deixado em branco (ver fina085a - f085titimp)
		While !(SE2->(Eof())) .And. (SE2->E2_FILIAL == cFilSE2) .And. (SE2->E2_FORNECE == cFornec) .And. (SE2->E2_LOJA == SA2->A2_LOJA) .And. (SE2->E2_NUM == cNum)
			RecLock("SE2",.F.)
			SE2->(DbDelete())
			SE2->(MsUnLock())
			SE2->(DbSkip())
		Enddo
	Endif
Endif

//Restauro os valores descontados das retenções de impostos
If cPaisLoc $ "DOM|COS"
	If Len(aRet) > 0	
		For nX := 1 to Len(aRet)
			If !Empty(aRet[nX][7])
				DbSelectArea("SE2")
				SE2->(dBSetOrder(1))
				cChave := xFilial("SE2")+AllTrim(aRet[nX][7])
			Else 
				DbSelectArea("SE2")
				SE2->(dBSetOrder(6))
				cChave := xFilial("SE2")+aRet[nX][5]+aRet[nX][6]+aRet[nX][1]+aRet[nX][2]+aRet[nX][3]	
			EndIf
			
			If SE2->(dbSeek(cChave))
				If Alltrim(SE2->E2_TIPO) $ MVNOTAFIS
					RecLock("SE2",.F.)
					SE2->E2_VALOR    += aRet[nX][8]
					SE2->E2_SALDO    += aRet[nX][8]
					SE2->E2_VLCRUZ   += aRet[nX][8]
					SE2->(MsUnlock())
				EndIf
			EndIf		
		Next nX	
	EndIf
EndIf

If cPaisLoc <> "CHI" .Or. cPaisLoc <> "BRA" //Fernando Dourado 02/06/00
	DbSelectArea("SFE")
	dBsetOrder(2)
	DbSeek(xFilial("SFE")+PadR(TRB->NUMERO,TamSX3("FE_ORDPAGO")[1]))
	Do While (xFilial("SFE") == FE_FILIAL .And. AllTrim(TRB->NUMERO) == AllTrim(FE_ORDPAGO))
		aAdd(aChave,SFE->(FE_NFISCAL+FE_SERIE+FE_FORNECE+FE_LOJA))

		If cPaisLoc $ "ARG" .And. Empty(FE_DTESTOR) .And. lEstorna		// Gera um registro de estorno das retenções.

			If len(aRespRN) > 0 .and. CCO->(FieldPos("CCO_CRETOP")) > 0 ;
				.and. CCO->(FieldPos("CCO_IMPRET")) > 0 .and. cPaisLoc=="ARG" ;
				.and. SFE->FE_TIPO == "B" .and. SFE->FE_EST == "RN"
				
				If (aRespRN[1][1] == "2" .and. aRespRN[1][2] = .F. .and. aRespRN[1][3] == .T.)
					DbSkip()
					Loop
				Endif
			Endif 

			// Atualiza o registro da retenção atual com a data do estorno		
			RecLock("SFE",.F.)
			Replace FE_DTESTOR With dDatabase
			MsUnLock()
			
			If SFE->FE_TIPO == "G"
				cImp:="GANAN"
			ElseIf SFE->FE_TIPO == "B"
				cImp:="IB "	
				cZona := SFE->FE_EST
			ElseIf SFE->FE_TIPO == "I"
				cImp:="IVA"	
			ElseIf SFE->FE_TIPO == "S"
				cImp:="SU "
			ElseIf SFE->FE_TIPO == "L"
				cImp:="SI "
			ElseIf SFE->FE_TIPO == "Z"
				cImp:="SIS"           
			ElseIf SFE->FE_TIPO == "C"
				cImp:="CMR "           							 				
			EndIf	
			
			nRecReg :=SFE->(Recno())
			nValImp:= SFE->FE_VALIMP * (-1)
			nValBase:= SFE->FE_VALBASE * (-1)		                   
			nValReten:= SFE->FE_RETENC * (-1)
			nValDeduc:= SFE->FE_DEDUC * (-1)
			nDtRetOrig := SFE->FE_EMISSAO
			nNroOrig := SFE->FE_NROCERT			
			dDtEstor := dDatabase
			nRecInc  := 0 
			cNroCert :=	nNroOrig
			If cImp == "GANAN" .And. nValReten = 0 .and. "NORET" $ cNroCert 
				cNroCert := "NORET" 	
			Else
				cNroCert :=	GetCert(cImp+cZona,SFE->FE_FORNECE+SFE->FE_LOJA+cImp+cZona)
			Endif               
			
			PmsCopyReg("SFE",nRecReg,{{"FE_EMISSAO",dDtEstor},{"FE_VALIMP",nValImp},{"FE_VALBASE",nValBase},{"FE_RETENC",nValReten},{"FE_DEDUC",nValDeduc},;
									  {"FE_NROCERT",cNroCert},{"FE_DTRETOR",nDtRetOrig},{"FE_NRETORI",nNroOrig}},@nRecInc)
		
			cZona := "" // Atualiza a Zona Fiscal somente para Ingresos Brutos
		ElseIf !lEstorna  .And. !(cPaisLoc $ "DOM|COS")
			RecLock("SFE",.F.)
			DbDelete()
			MsUnLock()
	EndIf
		DbSkip()
	EndDo
Endif

//Flag de cumulatividade de IVA
If cPaisLoc == "ARG" 

	DbSelectArea("SF1")
	SF1->(dBsetOrder(1))
	For nX:= 1 to Len(aChave)
		If SF1->(DbSeek(xFilial("SF1")+aChave[nX]))
			RecLock("SF1",.F.)
			SF1->F1_ORDPAGO := ""
			SF1->(MsUnlock())
		EndIf
	Next
	
	DbSelectArea("SF2")
	SF2->(dBsetOrder(1))
	For nX:= 1 to Len(aChave)
		If SF2->(DbSeek(xFilial("SF2")+aChave[nX]))
			RecLock("SF2",.F.)
			SF2->F2_ORDPAGO := ""
			SF2->(MsUnlock())
		EndIf
	Next
EndIf

DbSelectArea(cAliasAnt)
DbSetOrder(nOrderant)

Return


/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ xAtuaSE2 ¦ Autor ¦ BRUNO SOBIESKI        ¦ Data ¦ 20.01.99 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Actualizar los titulos del cuentas a Pagar.                ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
Uso       ¦ PAGO019                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/

Static Function xAtuaSE2()

Local nVlrMulta 	:= 0
Local aAreaSalva 	:= GetArea()
Local cFornece		:= ""
Local cLoja			:= ""
Local cFornImp		:= ""
Local cLojImp		:= ""
Local cTipo			:= " "
Local nRegPag 		:= 0 
Local nValAba		:= 0
Local nRegAba		:= 0
Local lAtuSaldo 	:= .F.
Local nVlrDac		:= 0
Local nValAbt   	:= 0
Local aRecSE5		:={}
Local cImpost       := "IT|ISR" 
Local cOrdPag       := ""
Local nTotImp       := 0
Local lBxTotal      := .T.
Local aRet			:= {}
Local cChaveTit 	:= ""
Local nRegSE2		:= 0
Local nX			:= 0
Local nAcresc		:= 0    
Local cFilSe2       :=xFilial("SE2")
Local cChaveSE2     :=""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se exite multa.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ(Ù

DbSelectArea("SE5")
DbSetOrder(7)
If DbSeek(xFilial("SE5")+SEK->(EK_PREFIXO+EK_NUM+EK_PARCELA+EK_TIPO+EK_FORNEPG+EK_LOJAPG))
	If FWModeAccess("SE5",3) <> "C"   
		cFilSe2 := E5_FILORIG
	Else 
		cFilSe2 := xFilial("SE5")                                                    
	EndIf
	Do While xFilial("SE5")+SEK->(EK_PREFIXO+EK_NUM+EK_PARCELA+EK_TIPO) ==  E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO
		If SEK->EK_ORDPAGO == E5_ORDREC .And. E5_TIPODOC == "MT"
			nVlrMulta	:= E5_VLMOED2
		ElseIf E5_MOTBX == "DAC" .And. Empty(E5_SITUACA) .And.;
			SEK->EK_FORNECE+SEK->EK_LOJA == E5_CLIFOR+E5_LOJA
			nVlrDac 		:= E5_VLMOED2
			Reclock("SE5")
			SE5->E5_SITUACA := "C"
			Aadd(aRecSE5,SE5->(Recno()))
			MsUnlock()
		EndIf			
		DbSkip()
	EndDo
EndIf
If ExistBlock("FA86ASE2")
    ExecBlock("FA86ASE2",.F.,.F.,{aRecSE5})
EndIf

IIF(cPaisLoc == "COL", cFilSe2 := xFilial("SE2"),)  

DbSelectArea("SE2")
DbSetOrder(1)
If DbSeek(cFilSe2+SEK->EK_PREFIXO+SEK->EK_NUM+SEK->EK_PARCELA+SEK->EK_TIPO+SEK->EK_FORNECE+SEK->EK_LOJA,.F.)
	nRegSE2 := SE2->(Recno())
	dbSelectArea("SE2")
	SE2->(DbSetOrder(6))
	cChaveSE2 := xFilial("SE2")+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_PREFIXO+SE2->E2_NUM
	SE2->(MsSeek(cChaveSE2))
	While !SE2->(Eof()) .And. cChaveSE2 == xFilial("SE2")+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_PREFIXO+SE2->E2_NUM
		If !(SE2->E2_TIPO $ MVPAGANT).And.(SE2->E2_TIPO $ MVABATIM ) .And. !(Empty(E2_BAIXA))
			RecLock("SE2",.F.)
			Replace E2_SALDO    With E2_VALOR
			Replace E2_ORDPAGO  With Space(TamSx3("EF_PREFIXO")[1])
			Replace E2_BAIXA    With CTOD("")
			MsUnlock()
		Endif 
 	   SE2->(dbSkip())
    EndDo	              
    SE2->(DbSetOrder(1))
    SE2->(dbGoTo(nRegSE2))
	
	RecLock("SE2",.F.)
	nRegPag	:= Recno()
	nSalvRec := nRegPag
	lAtuSaldo := IiF(E2_SALDO == 0,.T.,.F.)             
	If E2_SDACRES < E2_ACRESC 
		nAcresc:= E2_ACRESC - E2_SDACRES                
		If nAcresc > ((SEK->EK_VALOR + SEK->EK_DESCONT + nVlrDac) - (SEK->EK_JUROS + nVlrMulta))  
			nAcresc:= ((SEK->EK_VALOR + SEK->EK_DESCONT + nVlrDac) - (SEK->EK_JUROS + nVlrMulta))  
		Endif 		
		Replace E2_SDACRES With E2_SDACRES + nAcresc	
	Endif 
	If cPaisLoc == "COL"
		If lOrdPDesc
			Replace E2_SALDO With E2_SALDO + ((SEK->EK_VALOR + SEK->EK_DESCONT + nVlrDac) - (SEK->EK_JUROS + nVlrMulta)) - nAcresc - E2_DESCONT
		Else
			Replace E2_SALDO With E2_SALDO + ((SEK->EK_VALOR + SEK->EK_DESCONT + nVlrDac) - (SEK->EK_JUROS + nVlrMulta)) - nAcresc
		EndIf
	Else
		Replace E2_SALDO With E2_SALDO + ((SEK->EK_VALOR + SEK->EK_DESCONT + nVlrDac) - (SEK->EK_JUROS + nVlrMulta)) - nAcresc - E2_DESCONT 
	EndIf
	If E2_VALOR == E2_SALDO 
		Replace E2_BAIXA With CTOD("")
		A055AtuDtBx("2",SE2->E2_FORNECE,SE2->E2_LOJA,SE2->E2_NUM,SE2->E2_PREFIXO,SE2->E2_BAIXA)
		lBxTotal := .T.
	Else
		lBxTotal := .F.	
	Endif
    cOrdPag :=  SE2->E2_ORDPAGO
	If ALLTRIM(E2_ORDPAGO)<>ALLTRIM(E2_NUM) .AND. UPPER(E2_ORIGEM) <> "FINA085A"
		Replace E2_ORDPAGO  WITH SPACE((tamsx3("E2_ORDPAGO")[1]))	
	EndIf
	If cPaisLoc == "COL"
		If lOrdPDesc
			Replace E2_DESCONT  WITH 0
		EndIf
	Else
		Replace E2_DESCONT  WITH 0
	EndIf
	Replace E2_JUROS    WITH 0
	Replace E2_MULTA    WITH 0
	Replace E2_VALLIQ	WITH 0
	If cPaisLoc == "COL" .And. lOrdPDesc
		Replace E2_SDDECRE	WITH E2_DECRESC
	EndIf
	MsUnLock()
	nSinal	:=	IIf(E2_TIPO$MV_CPNEG+"/"+MVPAGANT,-1,1)
	SA2->(DbSetOrder(1))
	If lMsFil .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SA2")
		SA2->(DbSeek(SE2->E2_MSFIL+SE2->E2_FORNECE+SE2->E2_LOJA))
	Else
		SA2->(DbSeek(xFilial()+SE2->E2_FORNECE+SE2->E2_LOJA))
	Endif
	RecLock("SA2",.F.)
	SA2->A2_SALDUP := SA2->A2_SALDUP  + xMoeda(SEK->EK_VALOR,Val(SEK->EK_MOEDA),1,SEK->EK_EMISSAO)
	SA2->A2_SALDUPM:= SA2->A2_SALDUPM + xMoeda(SEK->EK_VALOR,Val(SEK->EK_MOEDA),Val(GetMv("MV_MCUSTO")),SEK->EK_EMISSAO)
	MsUnLock()
	*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	*³Verifica se h  abatimentos para voltar a carteira			    	³
	*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTitAnt := (SE2->E2_FILIAL+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA)
	cFornece:= SE2->E2_FORNECE
	cLoja 	:= SE2->E2_LOJA
	cFornImp:= PadR(GetMV("MV_UNIAO"),TamSx3("A2_COD")[1])
	cLojImp := PadR("00",TamSx3("A2_LOJA")[1])
    cTipo	:=	SE2->E2_TIPO   

	If SE2->(dbSeek(cTitAnt+cTipo+cFornece+cLoja))
		While !SE2->(Eof()) .and. cTitAnt+cTipo+cFornece+cLoja == (SE2->(E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA))
			If ALLTRIM(SE2->E2_ORDPAGO)<>ALLTRIM(SE2->E2_NUM) .AND. UPPER(SE2->E2_ORIGEM) <> "FINA085A"
				RecLock("SE2",.F.)
				Replace E2_ORDPAGO	WITH " "
				MsUnLock()			    
			Endif 
			If 	cPaisLoc $ "DOM|COS"  //Exclusão dos Abatimentos de Impostos
				FRN->( DbSetOrder(2) )  
				If 	FRN->( DbSeek( xFilial("FRN") + SE2->E2_NATUREZ ) )  
					While !FRN->( Eof() ) .And. FRN->(xFilial("FRN") + FRN_CODNAT) 	== 	xFilial('FRN') 	+ SE2->E2_NATUREZ	
						FRM->( DbSetOrder(2) )
						FRM->( dbSeek(xFilial("FRM") + FRN->FRN_IMPOST + FRN->FRN_SEQ ) ) 
						If 	!FRM->( Eof() ) .And. FRM->(xFilial("FRM") + FRM->FRM_COD + FRM->FRM_SEQ) 	== 	xFilial('FRM') 	+ FRN->FRN_IMPOST + FRN->FRN_SEQ				
							If 	FRM->FRM_FATGER  ==	"2"  .And. cTipo <> MVPAGANT .And. FRM->FRM_APLICA $ "1|2" 
								DbSelectArea("SFE")
								dBsetOrder(2)
								DbSeek(xFilial("SFE")+PadR(TRB->NUMERO,TamSX3("FE_ORDPAGO")[1]))
								Do While (xFilial("SFE") == FE_FILIAL .And. AllTrim(TRB->NUMERO) == AllTrim(FE_ORDPAGO))							 
									If SFE->FE_SIGLA == FRM->FRM_SIGLA
										RecLock("SFE",.F.)
										DbDelete()
										MsUnLock()
									EndIf
									SFE->(dbskip() )
								EndDo	
								
								If FRM->FRM_APLICA == "1"
									cChaveTit := cTitAnt+FRM->FRM_TPTIT+cFornImp+cLojImp	
								Else
									cChaveTit := cTitAnt+FRM->FRM_TPABT+cFornece+cLoja	
								EndIf 		
								
								nRegSE2 := SE2->(Recno())
								
								dbSelectArea("SE2")
								SE2->(dbSetOrder(1))
								If SE2->(dbSeek(cChaveTit))
									While !SE2->(Eof()) .And. SE2->(E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA) == cChaveTit
										If AllTrim(TRB->NUMERO) == AllTrim(SE2->E2_ORDPAGO)
											If FRM->FRM_APLICA == "1"
												aAdd(aRet, {SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA,SE2->E2_TITPAI,SE2->E2_VALOR})
											EndIf
											RecLock("SE2",.F.)
											SE2->(DbDelete())
											SE2->(MsUnLock())
										EndIf
										SE2->(dbSkip())
									EndDo
								EndIf
								
								SE2->(dbGoTo(nRegSE2))
								
							EndIf
						EndIf 
						FRN->(dbSkip())
					EndDo
				EndIf		
			
			 	SE2->(dbSkip())
			 	Loop
			
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualizar o valor do abatimento          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF SE2->E2_SALDO + SE2->E2_SDACRES == 0
				nValAba := SE2->E2_VALOR
				nRegAba := SE2->(Recno())
				SE2->(DbGoTo(nRegPag))
				If lAtuSaldo
					RecLock("SE2",.F.)
					If 	cPaisLoc $ "ARG|DOM|COS|EQU"
						Replace SE2->E2_SALDO With SE2->E2_SALDO
					Else
						Replace SE2->E2_SALDO With SE2->E2_SALDO + nValAba
					EndIf														
					Replace SE2->E2_BAIXA With cTOd(Spac(08))
					MsUnLock()
				EndIf					
				SE2->(DbGoTo(nRegAba))
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Volta titulo para carteira 			    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Reclock("SE2",.F.)
			SE2->E2_BAIXA	:= CTOD("")
			If lBxTotal
				SE2->E2_SALDO	:= SE2->E2_VALOR
			EndIf	
			If cPaisLoc == "COL"
				If lOrdPDesc
					SE2->E2_DESCONT	:= 0
				EndIf
			Else
				SE2->E2_DESCONT	:= 0
			EndIf
			SE2->E2_JUROS	:= 0
			SE2->E2_MULTA	:= 0
			SE2->E2_CORREC	:= 0
			SE2->E2_VARURV	:= 0
			SE2->E2_LOTE	:= Space(Len(E2_LOTE))
			SE2->E2_VALLIQ	:= 0
			SE2->E2_NUMBCO	:= Space(Len(SE2->E2_NUMBCO))
			If cPaisLoc == "CHI"
				IIf(SE2->(FieldPos("E2_OTRGA"))  > 0,SE2->E2_OTRGA    := 0,.T.)
				IIf(SE2->(FieldPos("E2_CAMBIO")) > 0,SE2->E2_CAMBIO   := 0,.T.)
				IIf(SE2->(FieldPos("E2_IMPSUBS"))> 0,SE2->E2_IMPSUBS  := 0,.T.)
			EndIf
			If cPaisLoc == "COL" .And. lOrdPDesc
				SE2->E2_SDDECRE := SE2->E2_DECRESC
			EndIf	
			SE2->(MsUnLock())
			SE2->(dbSkip())
		Enddo
	Endif
	If cPaisLoc $ "DOM|COS"
		//Restauro os valores descontados das retenções de impostos
		If Len(aRet) > 0	
			For nX := 1 to Len(aRet)
				If !Empty(aRet[nX][7])
					DbSelectArea("SE2")
					SE2->(dBSetOrder(1))
					cChave := xFilial("SE2")+AllTrim(aRet[nX][7])
				Else 
					DbSelectArea("SE2")
					SE2->(dBSetOrder(6))
					cChave := xFilial("SE2")+aRet[nX][5]+aRet[nX][6]+aRet[nX][1]+aRet[nX][2]+aRet[nX][3]	
				EndIf
				
				If SE2->(dbSeek(cChave))
					If Alltrim(SE2->E2_TIPO) $ MVNOTAFIS
						RecLock("SE2",.F.)
						SE2->E2_VALOR    += aRet[nX][8]
						SE2->E2_SALDO    += aRet[nX][8]
						SE2->E2_VLCRUZ   += aRet[nX][8]
						SE2->(MsUnlock())
					EndIf
				EndIf		
			Next nX	
		EndIf
		aRet := {}
	EndIf
Endif
If cPaisLoc $ "DOM|COS"
	SE2->( DbSetOrder(8) )  
	If 	SE2->( DbSeek( xFilial("SE2") + cOrdPag ) )  
		While 	!SE2->( Eof() ) .And. SE2->(xFilial("SE2") + cOrdPag) 	== 	xFilial('SE2') 	+ SE2->E2_ORDPAGO    
			If	SE2->E2_TIPO $ "CH " 
				RecLock("SE2",.F.)
				DbDelete()
				MsUnLock()
			EndIf	
			SE2->(dbSkip())
		EndDo
	EndIf 
EndIf  

RestArea(aAreaSalva)

Return


/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ xDelSE5  ¦ Autor ¦ BRUNO SOBIESKI        ¦ Data ¦ 20.01.99 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Borrar los movimientos en SE5.                             ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
Uso       ¦ PAGO019                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/

Static Function xDelSE5(nHdlPrv,cLotecom,cArquivo,aFlagCTB)

Local aRecSE5:={}
Local cTipoDoc := "ES"
Local dDataMov:= dDatabase
Local cHist
Local lFindITF	:= FindFunction("FinProcITF")
Local cTpDcDel	:= "" //Movimentos com E5_TIPODOC que podem ser excluídos no cancelamento da OP
cAliasAnt:=ALIAS()
nOrderAnt:=IndexOrd()

DbSelectArea("SE5")
dBSetOrder(8)
DbSeek(xFilial("SE5")+TRB->NUMERO)
Do While (xFilial("SE5")==E5_FILIAL.And.Alltrim(TRB->NUMERO)==Alltrim(E5_ORDREC))
nRecReg :=SE5->(Recno())
cHist:= STR0084 + SE5->E5_ORDREC 
	If E5_RECPAG=="P"
		
		If cPaisLoc == "MEX"
			cTpDcDel := "JR/MT/OG/DC"	
		Else
			cTpDcDel := "BA/JR/MT/OG/DC" 
		Endif
		
		If !(E5_TIPODOC $ cTpDcDel)
			AtuSalBco(E5_BANCO,E5_AGENCIA,E5_CONTA,E5_DATA,E5_VALOR,"+")
		 	If lFindITF .And. FinProcITF( SE5->( Recno() ),1 ) .AND. lRetCkPG(3,,SE5->E5_BANCO)
				FinProcITF( SE5->( Recno() ),5,, .T.,{ nHdlPrv, "573", "", "PAGO019", cLotecom } , @aFlagCTB )
			EndIf			
			If cPaisLoc<>"BRA"	.And. (GetNewPar("MV_ESTORDP","N") == "S" )
		 		nRecInc:=0
				PmsCopyReg("SE5",nRecReg,{{"E5_RECPAG","R"},{"E5_TIPODOC",cTipoDoc},{"E5_HISTOR",cHist},{"E5_DATA",dDataMov}},@nRecInc)
			Else		  
				RecLock("SE5",.F.)
		 		SE5->E5_SITUACA:="C"
	   	     	SE5->(MsUnlock())                  
	        EndIf			  
	       Aadd(aRecSE5,SE5->(Recno())) 
	    Else
			RecLock("SE5",.F.)
			DbDelete()
			MsUnLock()
		EndIf
	Endif
	DbSkip()
EndDo
If ExistBlock("FA86ASE5")
    ExecBlock("FA86ASE5",.F.,.F.,{aRecSE5})
EndIf                     

DbSelectArea(cAliasAnt)
DbSetOrder(nOrderant)

Return



/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ PAGO019  ¦ Autor ¦ BRUNO SOBIESKI        ¦ Data ¦ 20.01.99 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ CANCELACION DE LA ORDEN DE PAGO                            ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ Pago018                                                    ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦  DATA    ¦ BOPS ¦                  ALTERACAO                          ¦¦¦
¦¦+----------+------+-----------------------------------------------------¦¦¦
¦¦¦04.06.99	 ¦Melhor¦Considerar titulos tipo AB- .                        ¦¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Function fa086Visual(cAlias)

Local aAux, nA, nZ := 0
Local cFornece, cLoja, cOrdPago,cOrdem
Local aSx3Box 	:= {}
Local nSavRec	:= 0
Private aHeader :={}, aCols := {}

nSavRec := SEK->(Recno())

SEK->(DbSetOrder(1))
SEK->(DbSeek(xFilial("SEK")+TRB->NUMERO))
If cPaisLoc == "PTG"
	aSx3Box 	:= RetSx3Box( Posicione("SX3", 2, "EK_TPDESP", "X3CBox()" ),,, 1 )		
Endif	
If Empty(cAlias)
	nDecs    := MsDecimais(Val(SEK->EK_MOEDA))
	mv_par06 := Val(SEK->EK_MOEDA)
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
DbSeek("EK_VALOR")  
Aadd(aHeader,{OemToAnsi(STR0024),"DETALLE"   ,"@!",15,0,".T.",X3_usado,"C","SEK"}) //"Tipo de Valor"
Aadd(aHeader,{OemToAnsi(STR0025),"EK_PREFIXO","@!",3 ,0,".T.",X3_usado,"C","SEK"}) //"Serie"
Aadd(aHeader,{OemToAnsi(STR0026),"EK_NUM"    ,"@!",12,0,".T.",X3_usado,"C","SEK"}) //"Numero"
Aadd(aHeader,{OemToAnsi(STR0027),"EK_PARCELA","@!",1 ,0,".T.",X3_usado,"C","SEK"}) //"Cuota"
Aadd(aHeader,{OemToAnsi(STR0028),"EK_TIPO"   ,"@!",3 ,0,".T.",X3_usado,"C","SEK"}) //"Tipo"
Aadd(aHeader,{OemToAnsi(STR0029+GetMv("MV_MOEDA"+Str(mv_par06,1))),"EK_VLMOED1",PesqPict("SEK","EK_VALOR",17,nDecs),17 ,nDecs,".t.",X3_usado,"N","SEK"}) //"Valor ($)"
Aadd(aHeader,{OemToAnsi(STR0030),"EK_DTDIGIT",""  , 8,0,".T.",X3_usado,"D","SEK"}) //"Emision"
Aadd(aHeader,{OemToAnsi(STR0031),"EK_ENTRCLI","@!",6 ,0,".T.",X3_usado,"C","SEK"})   //"Cliente"
Aadd(aHeader,{OemToAnsi(STR0032),"EK_LOJCLI" ,"@!",2 ,0,".T.",X3_usado,"C","SEK"}) //"Sucursal"
Aadd(aHeader,{OemToAnsi(STR0079),"EK_FORNECE","@!",6 ,0,".T.",X3_usado,"C","SEK"}) //"Fornecedor"
Aadd(aHeader,{OemToAnsi(STR0080),"EK_LOJA"   ,"@!",2 ,0,".T.",X3_usado,"C","SEK"}) //"Sucursal"
If cPaisLoc=="PER" .And. SEK->(FieldPos("EK_SERORI")>0)
	Aadd(aHeader,{"Ser.Ori","EK_SERORI","@!",TamSx3("EK_SERORI")[1] ,0,".T.",X3_usado,"C","SEK"}) //"Serie Ori"
EndIf

DbSelectArea("SEK")
DbSetOrder(1)

If !Empty(cAlias)
	cFornece	:=	TRB->PROVEEDOR
	cLoja		:=	TRB->SUCURSAL
	cOrdPago	:=	TRB->NUMERO
	DbSeek(xFilial("SEK")+TRB->NUMERO)
Else
	cFornece	:=	SEK->EK_FORNEPG
	cLoja		:=	SEK->EK_LOJAPG
	cOrdPago := SEK->EK_ORDPAGO
EndIf	

cOrdem  	:=	SEK->EK_ORDPAGO

Do While(xFilial("SEK")==EK_FILIAL.And.cOrdem ==EK_ORDPAGO)
	nZ		:=nZ+1
	aAux	:={}
	Aadd(aAux,Space(20))
	For nA:=2  to Len(aHeader)
		Aadd(aAux,Criavar(aHeader[nA,2]))
	Next

	Aadd(aAux,.F.)
	Aadd(aCols,aAux)

	Do Case
		Case SEK->EK_TIPODOC=="CP"
			aCols[nZ][1]:= OemToAnsi(STR0033) // "Cheque Propio"
		Case SEK->EK_TIPODOC=="CT"
	    	If cPaisLoc $ "PTG|CHI"                                      
  				aCols[nZ][1]:= OemToAnsi(STR0081) 
			Else
				aCols[nZ][1]:= OemToAnsi(STR0034) // "Cheque Terceros"
			Endif
		Case SEK->EK_TIPODOC=="TB"
			If Alltrim(SEK->EK_TIPO)=="PA"
				aCols[nZ][1]:= OemToAnsi(STR0035) // "PA Aplicado"
			Elseif Alltrim(SEK->EK_TIPO)=="AB-"
				aCols[nZ][1]:= OemToAnsi(STR0036) // "Reduccion"
			Else
				aCols[nZ][1]:= OemToAnsi(STR0037) // "Titulo Pagado"
			Endif
		Case SEK->EK_TIPODOC=="PA"
			aCols[nZ][1]:= OemToAnsi(STR0038) // "Pago Anticipado"
		Case SEK->EK_TIPODOC=="DE"
			If (nPosDesp	:=	Ascan(aSX3BOX,{|x| x[2]== SEK->EK_TPDESP})) >0
				aCols[nZ][1]:= aSX3Box[nPosDesp,3]
			Else
				aCols[nZ][1]:= STR0083 //"Despesa"			
			Endif
		Case SEK->EK_TIPODOC=="RG"
			//"Ret. Ganancias","Ret. I.V.A.","Ret. Ing. Brutos"
			If cPaisLoc == "ARG"
				aCols[nZ][1]:=Iif(SEK->EK_TIPO=="GN-",OemToAnsi(STR0039),IIf(EK_TIPO=="IV-",;
				OemToAnsi(STR0040),OemToAnsi(STR0041)))
			ElseIf cPaisLoc $ "URU|BOL|PER"	
				aCols[nZ][1]:=	OemToAnsi(STR0007)
			ElseIf cPaisLoc == "PTG"	
				aCols[nZ][1]:=Iif(EK_TIPO=="IV-",OemToAnsi(STR0040),OemToAnsi(STR0082))
			ElseIf cPaisLoc == "ANG"	
				aCols[nZ][1]:= STR0091
			Endif
	EndCase
	aCols[nZ][2]:=SEK->EK_PREFIXO
	aCols[nZ][3]:=SEK->EK_NUM
	aCols[nZ][4]:=SEK->EK_PARCELA
	aCols[nZ][5]:=SEK->EK_TIPO
	aCols[nZ][6]:=IIf(MV_par06==1,SEK->EK_VLMOED1,xMoeda(SEK->EK_VALOR,Max(Val(SEK->EK_MOEDA),1),mv_par06,SEK->EK_DTDIGIT,nDecs+1))
	aCols[nZ][7]:=SEK->EK_DTDIGIT
	aCols[nZ][8]:=SEK->EK_ENTRCLI
	aCols[nZ][9]:=SEK->EK_LOJCLI
	aCols[nZ][10]:=SEK->EK_FORNECE
	aCols[nZ][11]:=SEK->EK_LOJA
 	If cPaisLoc=="PER" .AND. Len(aCols[nZ])> 12
		aCols[nZ][12]:=SEK->EK_SERORI	
    EndIf

	SEK->(DbSkip()	)
EndDo

@ 65,0  To 280,600 Dialog oDialog Title OemToAnsi(STR0014)  // "Visualizar"
@  1,4  To 30,297
@ 33,4  To 105,297 MULTILINE
@  7,6  Say OemToAnsi(STR0042) + cOrdPAgo SIZE 200,10  //"Detalles de la Orden de Pago Nro  "
@ 19,6  Say OemToAnsi(STR0043) + cFornece SIZE 80,10  //"Proveedor : "
@ 19,75 Say OemToAnsi(STR0044) + cLoja SIZE 60,10     //"Sucursal :"
Activate Dialog oDialog CENTERED

If !Empty(cAlias)
	DbSelectArea("TRB")
EndIf	

If nSavRec > 0
	SEK->(dbGoTo(nSavRec))
EndIf

Return


/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ PAGO021  ¦ Autor ¦ BRUNO SOBIESKI        ¦ Data ¦ 20.01.99 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ AxPesqui para cancelacion de orden de pago.                ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ Pago018                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Function fa086Buscar()
Local cCampo := Space(TamSx3("EK_ORDPAGO")[1]), aOrd :={}

Aadd(aOrd, OemToAnsi(STR0045) ) // "Orden de Pago"
@ 5, 5 TO 68, 400 DIALOG oDlg TITLE OemToAnsi(STR0046) //"Buscar"
@ 1.6 ,002	COMBOBOX OemToAnsi(STR0045) ITEMS aOrd  SIZE 165,44
@ 15  ,002 	GET cCampo SIZE 165,10
@ 1.6 ,170	BMPBUTTON TYPE 1 ACTION Buscar(cCampo)
@ 14.6,170 	BMPBUTTON TYPE 2 ACTION (oDlg:End())
ACTIVATE DIALOG oDlg CENTERED

RETURN

Static Function Buscar(cCampo)
DbSelectArea("TRB")
TRB->(DbSeek(Alltrim(cCampo),.T.))
Close(oDlg)
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ a086ChkSEF ³ Autor ³ Lucas               ³ Data ³ 16.12.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exclui os cheques não compensados vinculados a Orden de    ³±±
±±³          ³ Pago.		                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA086                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function a086chkSEF()
Local lRet	:=	.T.
Local nOrder,nTamPago,cNumero,cPref,cParc
Local cCampo

DbSelectArea("SEK")
DbSetOrder(1)
If dbSeek(xFilial("SEK")+TRB->NUMERO)
	
	While ! Eof() .and. EK_FILIAL == xFilial("SEK") .and. EK_ORDPAGO == TRB->NUMERO

		If EK_TIPODOC == "CP" .And. EK_TIPO $ "CH |CA "
	
			If cPaisLoc $ "ARG|DOM|EQU"
               	//Verificar Status do Cheque para verificar se é possível cancelar a Ordem de Pago.
               	If fa086VldSIX()
				      	SEF->(dbOrderNickName("EQU09"))
               	  	If SEF->(dbSeek(xFilial("SEF")+SEK->EK_BANCO+SEK->EK_AGENCIA+SEK->EK_CONTA+SEK->EK_ORDPAGO))
                     	While ! SEF->(Eof()) .and. SEF->EF_BANCO == SEK->EK_BANCO ;
                     		.and. SEF->EF_AGENCIA == SEK->EK_AGENCIA ;
                     	  	.and. SEF->EF_CONTA == SEK->EK_CONTA ;  	
                     	 	.and. AllTrim(SEF->EF_TITULO) == AllTrim(SEK->EK_ORDPAGO)
                     	 	If SEF->EF_STATUS != "06" //Verifica se não é um cheque substituido
						    		//Anular Cheques
									A095Anular("SEF",SEF->(RECNO()),5)
								EndIf
								SEF->(dbSkip())
					 		End		   
		          	EndIf
		       	Endif   
			Else
				dbSelectArea("SEF")
				dbSetOrder(1)
	    
				If Trim(SEK->EK_TIPO)=="CA"
		   			nOrder:=Indexord()
	    			nTampago:=Tamsx3("EF_TITULO")[1]
	    			cNumero := Padr(SEK->EK_ORDPAGO,nTampago)
	    			cPref:=Space(Tamsx3("EF_PREFIXO")[1])
	    			cParc:=Space(Tamsx3("EF_PARCELA")[1])      
	            	
	    			dbSetOrder(3)
	      			dbSeek(xFilial("SEF")+ cPref +cNumero+cParc+"ORP")
	      			dbSetOrder(nOrder)
					cCampo:="SEF->EF_TITULO"
	 			Else     
	     			cNumero := SEK->EK_NUM
	      			DbSeek(xFilial("SEF")+SEK->EK_BANCO+SEK->EK_AGENCIA+SEK->EK_CONTA+cNumero,.t.)
					cCampo:="SEF->EF_NUM"
	   			EndIf
				If Found()
					While xFilial("SEF")+SEK->EK_BANCO+SEK->EK_AGENCIA+SEK->EK_CONTA;
						+alltrim(cNumero)==SEF->EF_FILIAL+SEF->EF_BANCO+SEF->EF_AGENCIA+;
							SEF->EF_CONTA+Alltrim(&(cCampo)) .And. !EOF() 
	
						If SEF->EF_IMPRESS == "S" .and. GetMV("MV_CANPOCH")
							lRet	:=	MsgYesNo(Oemtoansi(STR0056)+SEF->EF_NUM+OemtoAnsi(STR0057)+Chr(13)+Chr(10)+Chr(13)+Chr(10)+; //"El cheque "###" ya fue impreso."
										OemToAnsi(STR0058)+ Chr(13)+Chr(10)+; //"Confirme para continuar... "
										OemToAnsi(STR0059)) //"(Si el cheque fue de numeracion automatica, sera eliminado del mov. Bancario)"
						ElseIf SEF->EF_IMPRESS == "S" .and. !(GetMV("MV_CANPOCH"))
							lRet	:= .F.				
						EndIf
						SEF->(DBSKIP())
					End
				EndIf
			EndIf	
		ElseIf ALLTRIM(EK_TIPO) == "PA" 
			If  ALLTRIM(EK_TIPODOC)=="PA"
				lRet := a086chkPA(.F.)
				Exit
			Else
				lRet := a086chkPA(.T.)
			EndIf
		Endif
		DbSelectArea("SEK")
		DbsKip()
	Enddo
EndIf
                                                
If ExistBlock("A086SEF")
	lRet :=	ExecBlock("A086SEF",.F.,.F.,lRet)
Endif                                                 

Return lRet              

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºProgram   ³Fa086CanPaºAuthor ³Alexandre Silva     º Date ³  04-12-03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz o cancelamento parcial da ordem de pago.               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUse       ³ Fina086 (Localizacao Chile)                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function a086ChkPA(lEstorno)

Local lRet  := .T.
Local aAreaSalva := GetArea()

DbSelectArea("SE2")
DbSetOrder(1)
If DbSeek(xFilial("SE2")+SEK->EK_PREFIXO+SEK->EK_NUM+SEK->EK_PARCELA+SEK->EK_TIPO+SEK->EK_FORNECE+SEK->EK_LOJA)
	If lEstorno
		RecLock("SE2",.F.)
		Replace E2_ORDPAGO With  SEK->EK_NUM
		MsUnLock()
	Else
		If E2_VALOR <> E2_SALDO
			MsgAlert(STR0061 + TRB->NUMERO)
			lRet := .F.
		EndIf		
	EndIf
EndIf
RestArea(aAreaSalva)

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºProgram   ³Fa086CanPaºAuthor ³Alexandre Silva     º Date ³  04-12-03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz o cancelamento parcial da ordem de pago.               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUse       ³ Fina086 (Localizacao Chile)                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Fa086CanPa(lOpcao)

Local nOpca			:= 	0 
Local nCampo		:= 	0
Local aOrdDados	:= 	{}
Local aCabSEK   	:= 	{}
Local aOrdProc		:=	{}
Local aButtons 	:= 	{}
Local aCoordIn		:= 	{34,1,143,315}
Local aCoordExt 	:= 	{9,0,35,80}
Local aTamSK		:= 	{5,50}  
Local oDlgMark		:= 	Nil
Local bBline		:=	  {||}                   	
Local nPosChave	:=		0
Private cBanco		:= 	Criavar("A6_COD")
Private cAgencia	:= 	Criavar("A6_AGENCIA")
Private cConta		:= 	Criavar("A6_NUMCON")
Private cNatureza	:= 	Criavar("E5_NATUREZ")
Private cVlrProc	:= 	Space(60)
Private	cCmbSel	:= 	""
Private aLinSEK	:= 	Nil
Private aCampos	:=	{}//Campos que serao mostrados no browse.
Private oOk			:=	LoadBitMap(GetResources(),"LBTIK")
Private oNo			:=	LoadBitMap(GetResources(),"LBNO")
Private oBrowse	:=	Nil
Private bSEL		:= {|u| If( PCount() == 0, cCmbSel, cCmbSel := u ) }////Usado na mudancao do DropDown
Private lEstorna	:=	lOpcao //Controla o tipo de operacao, Cancelamento da Baixa ou Estorno do cancelamento da baixa
Private cMsgEst	:=	Iif(lEstorna,STR0075,"") //" Estorno do "



/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³   Verifica se existe lista de campos para cliente     ³
  ³   no Profile do usuario, para que possa resgata-la    ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
/*
If FindProfDef(cUserName,"FINA086","FINA08601","SEK") 
	aCampos	:=  A087aProf("SEK")
Else
*/                                                                       
aCampos	:=	{"nSEL","EK_FORNECE","EK_LOJA","EK_PREFIXO","EK_NUM","EK_PARCELA","EK_VALOR","EK_TIPO","EK_SEQ","EK_TIPODOC","EK_CANPARC"}//Campos que serao mostrados no browse.
nPosChave	:=	Ascan(aCampos,{|x| x=="EK_CANPARC"})
//Endif

aOrdDados	:= 	Load086Pag(aCampos)
aCabSEK   	:= 	aOrdDados[1]
aLinSEK		:=		aOrdDados[2]
bBline		:=	 	&("{|| "+aOrdDados[3]+"}")

For nCampo = 1 To Len(aCampos)
	If aCampos[nCampo] # "nSEL"
		Aadd(aOrdProc,aCabSEK[nCampo])
	EndIf
Next nCampos	

If Len(aLinSEK) > 0 //Verifica se existem dados para serem mostrados.\\

	ASort(aLinSEK,,,{|x,y| x[6] < y[6]})
	//Aadd( aButtons, {"RPMDES",{||A087ACfg("SEK") },STR0064} )   //"Configurador de campos"
//	Aadd( aButtons, {"LBTIK"	,{ || A086Sel( 1,@aLinSEK)	},"Marca todos"} )
//	Aadd( aButtons, {"LBNO"	,{ || A086Sel(-1,@aLinSEK)	},"Desmarca todos"} ) 
	
	DEFINE MSDIALOG oDlgMark TITLE cMsgEst+ STR0065 FROM aCoordExt[1],aCoordExt[2] TO aCoordExt[3],aCoordExt[4] //"Cancelamento parcial da ordem de pago"
	
		@ 015,010 To 035,307//Desenho da caixa
		If lEstorna
			@ 018,012 Say STR0066 //"Selecione os documentos para estorno do cancelamento e cofirme."
			@ 026,012 Say STR0071 //"Seran seleccionados automaticamente todos los titulos cancelados en la misma operacion"
		Else
			@ 018,012 Say STR0076 	 //"Instrucoes:"
			@ 026,012 Say STR0067 //"Selecione os documentos para cancelamento e cofirme."
		Endif			
		
		TBitmap():New(039,010,297,023,"TOOLBAR",,.F.,oDlgMark,,,,.T.,,,,,.T.)
		@ 036,010 To 062,307 //Desenho da caixa
		If !lEstorna		
			@ 040,011 Say STR0068 //"Caixa para credito"
			@ 048,011 Get cBanco 	Picture "@S03" F3 "SA6" Valid CarregaSa6(@cBanco,@cAgencia,@cConta,.T.) 
			@ 040,039 Say ""          	
			@ 048,039 Get cAgencia	Picture "@S06"  Valid CarregaSa6(@cBanco,@cAgencia,@cConta,.T.) 
			@ 040,072 Say ""
			@ 048,070 Get cConta	Picture "@S15"  Valid CarregaSa6(@cBanco,@cAgencia,@cConta,.T.)  
			@ 040,101 Say STR0077 //"Modalidade"
			@ 048,099 Get cNatureza 	Picture "@S10"  F3 'SED' Valid ExistCpo('SED')
			@ 048,160 Say STR0078 //"Ordem"
			TComboBox():New(048,178,bSEL,aOrdProc,040,044,oDlgMark,,{||FA086aOrd(aCabSEK)}, , , ,.T.,,,,)
			@ 048,219 Say STR0070 //"Pesq."
		 	@ 048,237 Get cVlrProc Picture "@S36" Valid FA086aOrd(aCabSEK)
		Else
			@ 048,011 Say STR0078 //"Ordem"
			TComboBox():New(048,29,bSEL,aOrdProc,040,044,oDlgMark,,{||FA086aOrd(aCabSEK)}, , , ,.T.,,,,)
			@ 048,070 Say STR0070 //"Pesq."
		 	@ 048,090 Get cVlrProc Picture "@S36" Valid FA086aOrd(aCabSEK)
		Endif
		
		oBrowse					:= TwBrowse():New(066,010,297,126,,aCabSEK,aTamSK, oDlgMark,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
		oBrowse:lColDrag		:= .T.
		oBrowse:nFreeze		:= 1
		oBrowse:SetArray(aLinSEK)
		If !lEstorna
			oBrowse:bLDblClick 	:= { || aLinSEK[oBrowse:nAt,1] *= -1 }
		Else
			oBrowse:bLDblClick 	:= { || aEval(aLinSEK,{|x| IIf(x[nPosChave]==aLinSEK[oBrowse:nAt][nPosChave],x[1]*=-1,Nil),oBrowse:Refresh()}) }
		Endif	
		oBrowse:bLine			:= bBline
		
	ACTIVATE MSDIALOG oDlgMark CENTERED ON INIT	EnchoiceBar(oDlgMark,;
			{ || nOpca:=1,If(lEstorna,FaEstCanc(),FaCanPar()) .And. oDlgMark:End()},;
			{ || nOpca:=0,oDlgMark:End()},,aButtons)
Else
	MsgInfo(STR0069) //"Nao foram localizados titulos baixados para cancelamento."
EndIf	

Return nOpca


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Load086PagºAutor  ³Alexandre Silva     º Date ³  04-12-03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a montagem da matriz de cabecalho e carrega os registrosº±±
±±º          ³que foram selecionados pelo usuario atraves dos parametros. º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Fina086                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Load086Pag(aCampos)

Local cPict		:= ""
Local cbLinha	:= ""//Propriedade bLine da TwBrowse 
Local aCabTit 	:= {}
Local aLinDet	:= {}
Local nX		:= 0
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Montagem do cabecalho.                    ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
For nX := 1 To Len(aCampos)
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³Se comecar com EK, Usar a RetTile.        ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If Subs(aCampos[nX],1,3) == "EK_"
		AADD(aCabTit,Rtrim(RetTitle(aCampos[nX])))
		cPict	:= PesqPict("SEK",aCampos[nX])
		cbLinha += ", Transform(aLinSEK[oBrowse:nAT][" + AllTrim(Str(nX))+ "], '" + cPict + "')"
	Else
		Do Case
		Case aCampos[nX]== "nSEL"
			AADD(aCabTit," ")
			cbLinha	:= "{IIF(aLinSEK[oBrowse:nAt,1] > 0,oOk,oNo)"
		EndCase		
	EndIf
Next nX

cbLinha += "}"

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Popularizando as linhas do Browse.³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
SEK->(dbSetOrder(1))
SEK->(dbSeek(xFilial("SEK")+TRB->NUMERO+"TB"))
Do While ! SEK->(Eof()) .And. xFilial("SEK")+TRB->NUMERO == SEK->EK_FILIAL+SEK->EK_ORDPAGO;
 						 .And. Alltrim(SEK->EK_TIPODOC) == "TB" 
	If ((lEstorna .And. !Empty(SEK->EK_CANPARC)) .Or. (!lEstorna .And. Empty(SEK->EK_CANPARC)));
	 	.And. Alltrim(SEK->EK_TIPO) <> "PA"
		AADD(aLinDet,{})
	    For nX := 1 To Len(aCampos)
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  ³Se comecar com EK, Usar a RetTile.        ³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			If Subs(aCampos[nX],1,3) == "EK_"
				AADD(aLinDet[Len(aLinDet)],&("SEK->"+aCampos[nX]))
			Else
				Do Case
					Case aCampos[nX]== "nSEL"
						AADD(aLinDet[Len(aLinDet)],-1)
				EndCase		
			EndIf
		Next nX
	EndIf
	SEK->(dbskip())
EndDo		

Return {aCabTit,aLinDet,cbLinha}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA086aOrd ºAutor  ³Alexandre Silva     º Data ³  10/12/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ordena linhas do grid de acordo com a combo.        		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FA086aOrd(aCabSEK)

Local cTipo		:= ""
Local nColSel	:= Ascan(aCabSEK,cCmbSel)//Coluna Selecionada
Local nItemLoc	:= 0
Local xValPoc   := Nil

ASort(aLinSEK,,,{|x,y| x[nColSel] < y[nColSel]})

If Len(aLinSEK) > 0 .And. ! Empty(cVlrProc)
	cTipo := ValType(aLinSEK[1,nColSel])
	Do Case
		Case cTipo=="D"
			xValProc := Ctod(cVlrProc)
		Case cTipo=="N"
			xValProc := Val(cVlrProc)
		Case cTipo$"C|U"
			xValProc := Alltrim(cVlrProc)
	EndCase
	
	If cTipo == "D" .Or. cTipo == "N"
		nItemLoc := Ascan(aLinSEK,{|aVal|,aVal[nColSel] == xValProc})
	Else
		nItemLoc := Ascan(aLinSEK,{|aVal|, Alltrim(aVal[nColSel]) == xValProc})
	EndIf
EndIf

If nItemLoc <> 0
	oBrowse:nAt	:= nItemLoc
EndIf

oBrowse:Refresh()

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FaCanPar  ºAutor  ³Alexandre Silva     º Data ³  10/12/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz o cancelamento dos titulos marcados.          		     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FaCanPar()

Local nHdlPrv 	:= 	0
Local nTotal 		:= 	0
Local nJuros   	:= 	0
Local nMulta   	:= 	0
Local nCorrec  	:= 	0
Local nDescont 	:= 	0
Local nAcresc   	:= 	0
Local nDecresc  	:= 	0
Local nTotAbat 	:= 	0
Local nTotAdto 	:= 	0
Local nTxMoeda 	:= 	0
Local nI 			:= 	0
Local nRecSe5   	:= 	0
Local nDifCambio	:= 	0
Local nImpSubst	:= 	0
Local nOtrga   	:= 	0
Local nAtraso  	:= 	0
Local Nt	   		:= 	0
Local nTit 		:= 	0 
Local nLocTit		:=	0
Local nLocCol		:=	0
Local nValor		:=	0
Local nSalvRec 	:= 	0
Local nValPgto 	:= 	0
Local nValSalSE5	:= 	0
Local nPosSeq		:=	Ascan(aCampos,"EK_SEQ")
Local cNumTit		:=	""
Local cArquivo 	:=	""
Local cParcela 	:=	""
Local cNum	   	:=	""
Local cPrefixo 	:=	""
Local cFornece 	:=	""
Local cLoja  		:= ""
Local cTipo	   	:=	""
Local cTitAnt  	:=	""
Local cDescrMo 	:= ""
Local cSequencia	:= ""
Local cParcCanc 	:= ""
Local cTipoDoc 	:= "CM/CX/DC/MT/JR/BA/VL"+iiF(cPaisloc == "CHI","IS/","")
Local cSefOrigem	:= ""
Local cHist086   	:=	STR0072 //"Canc. da baixa (Canc. Parcial da O.P.)."
Local cCheque  	:= CriaVar("EF_NUM")
Local dBaixa		:=	SE2->E2_BAIXA
Local dDataAnt		:=	dDataBase
Local lBaixaAbat	:= .F.
Local lPadrao571 	:= VerPadrao('571')
Local lPadrao563 	:= VerPadrao('563')
Local cChave		:=	""
Local cChaveBx		:=	""
Local lBxCEC 		:= .F.//Verificador de existencia de baixa por compensacao entre carteiras
Local lLanca		:= .T.	//(mv_par07==1)
Local aMotBx		:= ReadMotBx()
Local aAreaSA6 	:=	SA6->(GetArea())
Local aAreaSE2		:=	SE2->(GetArea())
Local aBaixa 		:= 	{}
Local aLocSE2		:=	{"EK_PREFIXO","EK_NUM","EK_PARCELA","EK_TIPO","EK_FORNECE","EK_LOJA"}//Campos p/ loc. do titulo no SE2
Local aLocSEK		:=	{"EK_TIPODOC","EK_PREFIXO","EK_NUM","EK_PARCELA","EK_TIPO","EK_SEQ"}
Local nTotalLanc	:=	0
Local cLote			:=	""
Local cAlias		:= ""
Local cKeyImp		:= ""
Local lLanctOk		:= .F.

Private aBaixaSE5 	:= 	{}

//+--------------------------------------------------------------+
//¦ Posiciona numero do Lote para Lancamentos do Financeiro      ¦
//+--------------------------------------------------------------+
If lLanca
	dbSelectArea("SX5")
	dbSeek(xFilial()+"09FIN")
	cLote:=IIF(Found(),Trim(X5DESCRI()),"FIN")

	nHdlPrv := HeadProva( cLote,;
	                      "PAGO019",;
	                      Substr( cUsuario, 7, 6 ),;
	                      @cArquivo )

	If nHdlPrv <= 0
		Help(" ",1,"A100NOPROV")
	EndIf
Endif

Begin Transaction

For nTit := 1 to Len(aLinSEK)
	For nLocTit := 1 to Len(aLocSE2)
      nLocCol := Ascan(aCampos,{|aValor|Alltrim(aValor) == aLocSE2[nLocTit] })                    // Result: 2
		cNumTit	+= aLinSEK[nTit,nLocCol]
	Next nLocTit		

	dbSelectArea("SE2")
	SE2->(dbSetOrder(1))
	If aLinSEK[nTit,1] == 1 .And. SE2->(dbSeek(xFilial("SE2")+cNumTit))

		nSalvRec 	:= SE2->(Recno())
		nValPgto 	:= SE2->E2_VALLIQ
		cParcela 	:=	SE2->E2_PARCELA
		cNum	   	:=	SE2->E2_NUM
		cPrefixo 	:=	SE2->E2_PREFIXO
		cFornece 	:=	SE2->E2_FORNECE
		cLoja  	   :=	SE2->E2_LOJA
		cTipo	   	:=	SE2->E2_TIPO

		Do Case
			Case Empty(SE2->E2_BAIXA) 
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³Verifica se o Titulo nao sofreu baixa 								 ³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
				Help(" ",1,"TITNAOXADO")
				Return .T.
			Case !DtMovFin()
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³ Verifica se data do movimento n„o ‚ menor que data limite de ³
				  ³ movimentacao no financeiro    								 ³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
				Return .T.
			Case  SE2->E2_TIPO $ MVABATIM
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³Verifica se ‚ um registro Principal								     ³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
				Help(" ",1,"NAOPRINCIP")
				Return .T.
		EndCase
		
		nTotAbat := SumAbatPag( cPrefixo, cNum, cParcela, cFornece, SE2->E2_MOEDA,"V",dBaixa,cLoja )
		
		If cPaisLoc == "CHI"
			nOtrga     := iiF (SE2->(FieldPos("E2_OTRGA"))		> 0,SE2->E2_OTRGA	,0)
			nDifCambio := iiF (SE2->(FieldPos("E2_CAMBIO"))	> 0,SE2->E2_CAMBIO	,0)
			nImpSubst  := iiF (SE2->(FieldPos("E2_IMPSUBS"))	> 0,SE2->E2_IMPSUBS	,0)
		EndIf
		
		nAcresc  := iiF (SE2->(FieldPos("E2_ACRESC"))	> 0,SE2->E2_ACRESC	,0)
		nDecresc := iiF (SE2->(FieldPos("E2_DECRESC"))	> 0,SE2->E2_DECRESC,0)
		
		SE2->(dbGoTo(nSalvRec))
		
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  ³Procura pelas baixas deste titulo                                     ³
		  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		aBaixa   := Sel080Baixa( "VL /BA /CP /",cPrefixo, cNum, cParcela,cTipo,@nTotAdto,@lBaixaAbat,cFornece,cLoja,@lBxCEC)
		nOpBaixa	:= Ascan(aBaixaSE5,{|aVal| Alltrim(aVal[9]) == aLinSEK[nTit,nPosSeq]})
		
		If Len(aBaixa) == 0
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  ³Procura pelas compensa‡”es										   	 ³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			Do Case
				Case lBxCEC  //Compensacao entre carteiras
					Help(" ",1,"BX_CEC",,STR0073,1,0)   //"Este titulo possui apenas baixas por Compensacao entre Carteiras. Cancele a compensacao para cancelar a baixa."
				Case SE5->(dbSeek(xFilial("SE5")+"CP"+cPrefixo+cNum+cParcela+cTipo))
					Help(" ",1,"TITULOADT")
				Case SE2->E2_TIPO $ MVPAGANT+"/"+MV_CPNEG .and. !lBaixaAbat
					Help(" ",1,"TITULOADT")
				Case Empty( SE2 -> E2_FATURA )
					Help(" ",1,"BAIXTITINC")
				Otherwise
					Help(" ",1,"TITFATURAD")
			EndCase
			Return .T.
		EndIf
		
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Pega os Valores da Baixa Escolhida       									  ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		*/
		dBaixa		:= aBaixaSE5[nOpBaixa,07]
		cSequencia 	:= aBaixaSE5[nOpBaixa,09]
		cChaveBx    := SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+cFornece+cLoja+cSequencia
		cChave      := SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+Dtos(dBaixa)+cFornece+cLoja+cSequencia
		cParcCanc 	:= aBaixaSE5[nOpBaixa,03]
		
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  ³ Verifica se data do cancelamento ‚ menor que a data da baixa ³
		  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If dBaixa > dDataBase
			Help(" ",1,"DTBAIXA")
			Return .T.
		Endif
		
		dbSelectArea("SE5")
		SE5->(dbSetOrder(2))
		
		For nI := 1 to Len( cTipoDoc) Step 3

			If SE5->( dbSeek(xFilial("SE5")+Substr(cTipoDoc,nI,2)+cChave) )
				Do Case
					Case substr(cTipoDoc,nI,2 ) $ "CM/CX"
						If cPaisloc <> "CHI"
							nCorrec		:= SE5->E5_VALOR
						Else
							nDifcambio	:= SE5->E5_VALOR
						EndIf
					Case substr(cTipoDoc,nI,2 ) $ "DC"
						nDescont:= SE5->E5_VALOR
					Case substr(cTipoDoc,nI,2 ) $ "MT"
						nMulta	:= SE5->E5_VALOR
					Case substr(cTipoDoc,nI,2 ) $ "JR"
						If cPaisloc <> "CHI"
							nJuros	:= SE5->E5_VALOR
						Else
							nOtrga	:= SE5->E5_VALOR
						EndIf
					Case substr(cTipoDoc,nI,2 ) $ "BA/VL"
						If !Empty(SE5->E5_BANCO)
							SA6->(DbSetOrder(1))
							SA6->(dbSeek(xFilial()+SE5->E5_BANCO+SE5->E5_AGENCIA+SE5->E5_CONTA))
							nValPgto := xMoeda(SE5->E5_VALOR,Max(IIf(Type("SA6->A6_MOEDAP")=="U",SA6->A6_MOEDA,SA6->A6_MOEDAP),1),1,SE5->E5_DATA)
						Else
							nValPgto := SE5->E5_VALOR
						Endif
						cHist070 	:= SE5->E5_HISTOR
						cMotBx   	:= SE5->E5_MOTBX
						cNumBor  	:= SubStr(SE5->E5_DOCUMEN,1,6)
						cLoteFin 	:= SE5->E5_LOTE
						nRecSe5  	:= SE5->(Recno())
						nValestrang := SE5->E5_VLMOED2
					Case substr(cTipoDoc,nI,2 ) $ "IS" 	//Localizacao Chile
						nImpsubst	:= SE5->E5_VALOR
				EndCase
			EndIf
		Next
		
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  ³Verifica se foi utilizada taxa contratada para moeda > 1          ³
		  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		dbGoTo(nRecSe5)		//volta para o registro principal
		
		If SE2->E2_MOEDA > 1 .and. Round(NoRound(xMoeda(nValpgto,1,SE2->E2_MOEDA,dBaixa,3),3),2) != SE5->E5_VLMOED2
			nTxMoeda := Noround((SE5->E5_VALOR / SE5->E5_VLMOED2),5)
		Else
			nTxMoeda := RecMoeda(dBaixa,SE2->E2_MOEDA)
		Endif
		If nTxMoeda	== 0
			nTxMoeda := 1
		EndIf
		
		//Estornar o Cheque vinculados
		dbSelectArea("SEF")
		
		If cPaisLoc $ "ARG|DOM|EQU"	//Anula o Cheque vinculado ao PA
			SEF->(dbOrderNickName("EQU09"))
            If SEF->(dbSeek(xFilial("SEF")+SEK->EK_BANCO+SEK->EK_AGENCIA+SEK->EK_CONTA+SEK->EK_ORDPAGO))
            	While ! SEF->(Eof()) .and. SEF->EF_BANCO == SEK->EK_BANCO ;
            		.and. SEF->EF_AGENCIA == SEK->EK_AGENCIA ;
            		.and. SEF->EF_CONTA == SEK->EK_CONTA ;  	
            		.and. AllTrim(SEF->EF_TITULO) == AllTrim(SEK->EK_ORDPAGO)
                    		 		
             		RecLock("SEF",.F.)
             		EF_STATUS := "06"
             		MsUnLock()
             		
       	 			SEF->(dbSkip())
       			End	    
          	EndIf
		Else
		   dbSetOrder(1)
		EndIf
		
		nValPadrao		:= nValPgto-(nJuros+nMulta-nDescont)
		nSalDup			:= SE2->E2_SALDO-nValPadrao
		
		dbSelectArea("SE5")
		dbGoTo(nRecSe5)					//volta para o registro principal
		
		nI 			:=  Ascan(aMotBx, {|x| Substr(x,1,3) == Upper(cMotbx) })
		cDescrMo	:= if( nI > 0,Substr(aMotBx[nI],07,10),"" )
		
		SA2->( dbseek( xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA))
		dbSelectArea("SE2")
		cTitulo	   	:= SE2->E2_PREFIXO + " " + SE2->E2_NUM
	
		SED->( dbSeek(xFilial("SED")+SE2->E2_NATUREZ) )
		SA6->( DbSetOrder(1) )
		SA6->( DbSeek(xFilial("SA6")+SE5->(E5_BANCO+E5_AGENCIA+E5_CONTA) ) )
		
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  ³Gravar valores no SE2										     ³
		  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		Reclock( "SE2" )
		SE2->E2_VALLIQ := nValPgto
		If cPaisloc <> "CHI"
			SE2->E2_JUROS	:= nJuros
			SE2->E2_CORREC := nCorrec
		Else
			SE2->E2_JUROS	:= nOtrga + nImpsubst
			SE2->E2_CORREC	:= nDifCambio
			IIf(SE2->(FieldPos("E2_OTRGA"))  > 0,SE2->E2_OTRGA  :=	nOtrga		,.T.)
			IIf(SE2->(FieldPos("E2_CAMBIO")) > 0,SE2->E2_CAMBIO :=	nDifCambio	,.T.)
			IIf(SE2->(FieldPos("E2_IMPSUBS"))> 0,SE2->E2_IMPSUBS:=	nImpSubst	,.T.)
		EndIf
		SE2->E2_MULTA		:= nMulta
		SE2->E2_DESCONT 	:= nDescont
		
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  ³Gera lancamento contabil de estorno 								 ³
		  ³Verifica se contabiliza on-line o estorno da baixa	   			 ³
		  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		cNumTit := xFilial("SEK")+TRB->NUMERO
		For nLocTit := 1 to Len(aLocSEK)
			nLocCol	:= Ascan(aCampos,{|aValor|Alltrim(aValor) == aLocSEK[nLocTit] })                    
			cNumTit	+= aLinSEK[nTit,nLocCol]
		Next nLocTit		

		SEK->(dbSetOrder(1))	
		SEK->(dbSeek(cNumTit))

		If lPadrao571 .And. lLanca .And. SEK->EK_LA = 'S'
			Do Case
				Case ( Alltrim(SEK->EK_TIPO) == Alltrim(GetSESnew("NCP")) )
					cAlias := "SF2"
				Case ( Alltrim(SEK->EK_TIPO) == Alltrim(GetSESnew("NDI")) )
					cAlias := "SF2"         
				Otherwise
					cAlias := "SF1"    
			EndCase
			cKeyImp := 	xFilial(cAlias)	+;
						SEK->EK_NUM		+;
						SEK->EK_PREFIXO	+;
						SEK->EK_FORNECE	+;
						SEK->EK_LOJA
			If ( cAlias == "SF1" )
				cKeyImp += SE1->E1_TIPO
			Endif
			Posicione(cAlias,1,cKeyImp,"F"+SubStr(cAlias,3,1)+"_VALIMP1")
			
			nTotalLanc += DetProva( nHdlPrv,;
			                    	"571",;
				                    "FINA086",;
				                    cLote,;
				                    /*nLinha*/,;
				                    /*lExecuta*/,;
				                    /*cCriterio*/,;
				                    /*lRateio*/,;
				                    /*cChaveBusca*/,;
			    	                /*aCT5*/,;
			        	            /*lPosiciona*/,;
			            	        @aFlagCTB,;
			                	    /*aTabRecOri*/,;
			                    	/*aDadosProva*/ )

		Endif
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  ³Volta titulo para carteira 										         ³
		  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		SA6->( DbSetOrder(1) )
		SA6->( MsSeek(xFilial("SA6")+cBanco+cAgencia+cConta) )
		Reclock( "SE2" )
		nTotAbat := Iif(SE2->E2_SALDO!=0,0,nTotAbat)
		dDataAnt := Iif(nOpBaixa==Len(aBaixa),Iif(Len(aBaixa)==1,CtoD(""),	aBaixaSE5[Len(aBaixa)-1][7]),E2_BAIXA)
		If SE2->E2_MOEDA == Max(SA6->A6_MOEDA,1)
			nValor 		:= SE2->E2_SALDO+(nValPgto-nJuros-nMulta+nDescont+nTotAbat)
			nValSalSE5	+=	nValPgto
		Else
			nValor 		:= SE2->E2_SALDO+((nValPgto-nJuros-nMulta+nDescont+nTotAbat) / NoRound(nTxMoeda,5))
			nValSalSE5	+=	(nValPgto / NoRound(nTxMoeda,5))
		Endif
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  ³Volta valor original do titulo se cancelamento final das baixas ³
		  ³ e n„o houverem compensa‡oes.                                   ³
		  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If Len(aBaixa) == 1 .and. nTotAdto == 0 .and. !SE2->E2_TIPO $ MVPAGANT+"/"+MV_CPNEG
			nValor := SE2->E2_VALOR
		Endif
		SE2->E2_SALDO 	:=	Iif( nValor < 0 , 0 , nValor )
		SE2->E2_BAIXA 	:=	Iif( Str(E2_SALDO,17,2) == Str(E2_VALOR,17,2),CtoD(""), E2_BAIXA )
		SE2->E2_DESCONT	:= 0
		SE2->E2_MULTA	:= 0
		SE2->E2_JUROS	:= 0
		SE2->E2_CORREC	:= 0
		SE2->E2_VALLIQ	:= 0
		SE2->E2_LOTE 	:= Space(Len(SE2->E2_LOTE))
		SE2->E2_IMPCHEQ	:= " "
		SE2->E2_NUMBCO	:= Space(Len(SE2->E2_NUMBCO))
		If cPaisLoc == "CHI"
			IIf (SE2->(FieldPos("E2_OTRGA"))  > 0,SE2->E2_OTRGA    := 0,.T.)
			IIf (SE2->(FieldPos("E2_CAMBIO")) > 0,SE2->E2_CAMBIO   := 0,.T.)
			IIf (SE2->(FieldPos("E2_IMPSUBS"))> 0,SE2->E2_IMPSUBS  := 0,.T.)
		EndIf
		//Caso exista solicitacao de NCP eh necessario atualizar o campo CU_DTBAIXA...
		A055AtuDtBx("2",SE2->E2_FORNECE,SE2->E2_LOJA,SE2->E2_NUM,SE2->E2_PREFIXO,SE2->E2_BAIXA)
		If (SE2->E2_SALDO == SE2->E2_VALOR .AND. EMPTY(SE2->E2_BAIXA))
			SE2->E2_SDACRES := SE2->E2_ACRESC
			SE2->E2_SDDECRE := SE2->E2_DECRESC
		EndIf
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  ³Verifica se h  abatimentos para voltar a carteira			     ³
		  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If SE2->(dbSeek(xFilial("SE2")+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA))
			cTitAnt := (SE2->E2_FILIAL+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA)
			While !SE2->(Eof()) .and. cTitAnt == (SE2->E2_FILIAL+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA)
				If (!SE2->E2_TIPO $ MVABATIM) .Or. (SE2->E2_FORNECE+SE2->E2_LOJA != cFornece+cLoja)
					SE2->(dbSkip())
					Loop
				EndIf
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³Volta titulo para carteira 				³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
				Reclock("SE2")
				SE2->E2_BAIXA	:= dDataAnt
				SE2->E2_SALDO	:= E2_VALOR
				SE2->E2_DESCONT	:= 0
				SE2->E2_JUROS	:= 0
				SE2->E2_MULTA	:= 0
				SE2->E2_CORREC	:= 0
				SE2->E2_VARURV	:= 0
				SE2->E2_VALLIQ	:= 0
				SE2->E2_LOTE	:= Space(Len(E2_LOTE))
				SE2->E2_NUMBCO	:= Space(Len(SE2->E2_NUMBCO))
				If cPaisLoc == "CHI"
					IIf(SE2->(FieldPos("E2_OTRGA"))  > 0,SE2->E2_OTRGA    := 0,.T.)
					IIf(SE2->(FieldPos("E2_CAMBIO")) > 0,SE2->E2_CAMBIO   := 0,.T.)
					IIf(SE2->(FieldPos("E2_IMPSUBS"))> 0,SE2->E2_IMPSUBS  := 0,.T.)
				EndIf
				SE2->(dbSkip())
			Enddo
		Endif
		
		SE2->(dbGoTo(nSalvRec))
		
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  ³Localiza na movimenta‡„o banc ria, os registros referentes a baixa³
		  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		dbSelectArea("SE5")               
		dbSetOrder(7)
		
		SE5->( dbSeek(xFilial("SE5")+cChaveBx ))
		While !Eof() .And. xFilial("SE5")+cChaveBx == &(IndexKey())
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Cancela as baixas gerando um lancamento de estorno no SE5         ³
		 	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cPaisLoc == "CHI"  .And. ExistBlock("FA86CAPR")
				nRec := ExecBlock("FA86CAPR",.F.,.F.,{})  //PE modificacion sobre SE5 en anulacion de orden parcial
			Else
				Reclock("SE5",.F.)
				SE5->E5_SITUACA	:= "C"
				MsUnlock()
			EndIf
			DbSkip()
		EndDo
		
		dbSetOrder(1)
		dbGoTo(nRecSe5)		//volta para o registro principal

		If !Eof()
			RecLock( "SA2" )
			If SE2->E2_MOEDA > 1
				nValPadrao := Round(NoRound(xMoeda(nValPadrao,1,SE2->E2_MOEDA,dBaixa,3),3),2)
				nValPadrao := Round(NoRound(xMoeda(nValPadrao,SE2->E2_MOEDA,1,SE2->E2_EMISSAO,3),3),2)
			Endif
			IF SE2->E2_TIPO $ MVPAGANT+"/"+MV_CPNEG
				SA2->A2_SALDUP		:= A2_SALDUP - nValPadrao
				SA2->A2_SALDUPM	:= A2_SALDUPM-xMoeda(nValPadrao,1,Val(GetMv("MV_MCUSTO")),SE2->E2_EMISSAO)
			Else
				SA2->A2_SALDUP	:= A2_SALDUP + nValPadrao
				SA2->A2_SALDUPM	:= A2_SALDUPM+xMoeda(nValPadrao,1,Val(GetMv("MV_MCUSTO")),SE2->E2_EMISSAO)
			Endif
			nAtraso:=dBaixa-SE2->E2_VENCTO
			If nAtraso > 1
				IF Dow(SE2->E2_VENCTO) == 1 .Or. Dow(SE2->E2_VENCTO) == 7
					IF Dow(dBaixa) == 2 .and. nAtraso <= 2
						nAtraso := 0
					EndIF
				EndIF
				nAtraso:=IIF(nAtraso<0,0,nAtraso)
				If SA2->A2_MATR < nAtraso
					Replace A2_MATR With nAtraso
				EndIf
			Endif
		Endif
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  ³Marcar no registro de baixa do SEK o cancelamento da baixa        ³
		  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		cNumTit := xFilial("SEK")+TRB->NUMERO
		For nLocTit := 1 to Len(aLocSEK)
			nLocCol	:= Ascan(aCampos,{|aValor|Alltrim(aValor) == aLocSEK[nLocTit] })                    // Result: 2
			cNumTit	+= aLinSEK[nTit,nLocCol]
		Next nLocTit		

		SEK->(dbSetOrder(1))	
		If  SEK->(dbSeek(cNumTit))
			nValor	+= SEK->EK_VALOR
			RecLock("SEK",.F.)
			Replace SEK->EK_CANPARC With GetMV('MV_NUMLIQ')
			MsUnlock()		
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  ³Desabilita a opcao de cancelamento da MarkBrowse.                 ³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			RecLock("TRB",.F.)
			Replace TRB->PODE With "N"
			MsUnlock()		
		Endif
	EndIf
	cNumTit		:=	""		
	aBaixaSE5 	:=	{}
Next nTit
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Gera o movimento para compensar o estorno no SE5	     ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If nValSalSE5 > 0
	Reclock("SE5",.T.)
	SE5->E5_FILIAL  	:= xFilial("SE5")
	SE5->E5_BANCO   	:= cBANCO
	SE5->E5_AGENCIA 	:= cAGENCIA
	SE5->E5_CONTA   	:= cCONTA
	SE5->E5_DATA    	:= dDatabase
	SE5->E5_VALOR   	:= nValSalSE5
	SE5->E5_NATUREZ 	:= cNatureza         
	SE5->E5_RECPAG  	:= Iif(SE2->E2_TIPO$MVPAGANT+"/"+MV_CPNEG,"P","R")
	SE5->E5_DOCUMEN 	:= "SEK"+TRB->NUMERO+GetMV('MV_NUMLIQ')
	SE5->E5_LA      	:= " "
	SE5->E5_TIPODOC 	:= "VL"
	SE5->E5_LOTE    	:= cLoteFin
	SE5->E5_DTDIGIT 	:= dDataBase
	SE5->E5_VENCTO  	:= dDataBase
	SE5->E5_MOTBX		:= TrazCodMot(cMotBx)
	SE5->E5_VLMOED2	:= nValEstrang
	SE5->E5_DTDISPO	:= dDataBase
	SE5->E5_HISTOR		:= cHist086
	MsUnlock()

	nRecSE5	:=	SE5->(Recno())

	If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil
		aAdd( aFlagCTB, {"E5_LA", "S", "SE5", SE5->( RecNo() ), 0, 0, 0} )
	EndIf

	If lPadrao563  .and. lLanca
		Do Case
			Case ( Alltrim(SEK->EK_TIPO) == Alltrim(GetSESnew("NCP")) )
				cAlias := "SF2"
			Case ( Alltrim(SEK->EK_TIPO) == Alltrim(GetSESnew("NDI")) )
				cAlias := "SF2"         
			Otherwise
				cAlias := "SF1"    
		EndCase
		cKeyImp := 	xFilial(cAlias)	+;
					SEK->EK_NUM		+;
					SEK->EK_PREFIXO	+;
					SEK->EK_FORNECE	+;
					SEK->EK_LOJA
		If ( cAlias == "SF1" )
			cKeyImp += SE1->E1_TIPO
		Endif
		Posicione(cAlias,1,cKeyImp,"F"+SubStr(cAlias,3,1)+"_VALIMP1")
		
		nTotalLAnc		+= DetProva( nHdlPrv,;
			                    	"563",;
				                    "FINA086",;
				                    cLote,;
				                    /*nLinha*/,;
				                    /*lExecuta*/,;
				                    /*cCriterio*/,;
				                    /*lRateio*/,;
				                    /*cChaveBusca*/,;
			    	                /*aCT5*/,;
			        	            /*lPosiciona*/,;
			            	        @aFlagCTB,;
			                	    /*aTabRecOri*/,;
			                    	/*aDadosProva*/ )
	Endif                      
EndIf
cNumLiq	:=	GetMV('MV_NUMLIQ')
PutMV('MV_NUMLIQ',Soma1(cNumLiq))
End Transaction
MsgInfo(cMsgEst+STR0074) 	 //"Cancelamento da(s) baixa(s) completo."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera lan‡amento cont bil de estorno					   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF nTotalLanc > 0 .and.  lLanca
//	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Envia para Lan‡amento Cont bil					    	³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RodaProva(  nHdlPrv,;
				nTotalLanc)

   	lLanctOk := cA100Incl( cArquivo,;
				           nHdlPrv,;
				           3,;
				           cLote,;
				           lDigita,;
				           .F.,;
				           /*cOnLine*/,;
				           /*dData*/,;
				           /*dReproc*/,;
				           @aFlagCTB,;
				           /*aDadosProva*/,;
				           /*aDiario*/ )
	If lLanctOk .AND. !lUsaFlag
		If nRecSE5 > 0
			SE5->(MsGoTo(nRecSE5))
			RecLock('SE5',.F.)
			Replace E5_LA With 'S'
			MsUnLock()
		Endif			
	Endif

	aFlagCTB := {}  // Limpa o coteudo apos a efetivacao do lancamento
Endif

RestArea(aAreaSA6)
RestArea(aAreaSE2)

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FaEstCanc ºAutor  ³Bruno Sobieski      º Data ³  10/12/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz o estorno do cancelamento dos titulos marcados.        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FaEstCanc()
Local cChaveBx := ""
Local nTit,nLocCol,nX
Local nMulta	:=	nVlrDac	:=	0
Local cNumTit	:=	"" 
Local aLocSE2	:=	{"EK_PREFIXO","EK_NUM","EK_PARCELA","EK_TIPO","EK_FORNECE","EK_LOJA"}//Campos p/ loc. do titulo no SE2
Local aLocSEK	:=	{"EK_TIPODOC","EK_PREFIXO","EK_NUM","EK_PARCELA","EK_TIPO","EK_SEQ"}
Local aCanParc	:=	{}
Local lPadrao570 	:= VerPadrao('570')
Local lPadrao565 	:= VerPadrao('565')
Local nTotalLanc	:=	0
Local cLote			:=	""
Local lLanca		:= .T. //(mv_par07==1)
Local cArquivo		:=	''
Local cAlias		:= ""
Local cKeyImp		:= ""
Local nLocTit		:= 0

Begin Transaction

If lLanca
	dbSelectArea("SX5")
	dbSeek(xFilial()+"09FIN")
	cLote:=IIF(Found(),Trim(X5DESCRI()),"FIN")
	nHdlPrv := HeadProva( cLote,;
	                      "FINA086",;
	                      Substr( cUsuario, 7, 6 ),;
	                      @cArquivo )
	If nHdlPrv <= 0
		Help(" ",1,"A100NOPROV")
	EndIf
Endif

For nTit := 1 to Len(aLinSEK)
	cNumTit	:=	""
	For nLocTit := 1 to Len(aLocSE2)
      nLocCol := Ascan(aCampos,{|aValor| Alltrim(aValor) == aLocSE2[nLocTit] })                    // Result: 2
		cNumTit	+= aLinSEK[nTit,nLocCol]
	Next nLocTit		

   nLocCol := Ascan(aCampos,{|x| x == "EK_SEQ" })                    // Result: 2
	cSequencia := aLinSEK[nTit,nLocCol]

	dbSelectArea("SE2")
	SE2->(dbSetOrder(1))
	If aLinSEK[nTit,1] == 1 .And. SE2->(dbSeek(xFilial("SE2")+cNumTit))
		cChaveBx := SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_FORNECE+SE2->E2_LOJA
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  ³Localiza na movimenta‡„o banc ria, os registros referentes a baixa³
		  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		dbSelectArea("SE5")
		dbSetOrder(7)
	
		SE5->( dbSeek(xFilial("SE5")+cChaveBx+cSequencia ))
		While !Eof() .And. xFilial("SE5")+cChaveBx+cSequencia == &(IndexKey())
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Cancela as baixas gerando um lancamento de estorno no SE5         ³
		 	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Reclock("SE5",.F.)
			SE5->E5_SITUACA	:= " "
			If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil
				aAdd( aFlagCTB, {"E5_LA", "S", "SE5", SE5->( RecNo() ), 0, 0, 0} )
			Else
				SE5->E5_LA			:= "S "
			EndIf
			MsUnlock()

			If E5_TIPODOC $ "MT"
				nMulta	:= SE5->E5_VLMOED2
			Endif
			If E5_MOTBX == 'DAC'
				nVlrDac 	:= SE5->E5_VLMOED2
			Endif
			DbSkip()
		EndDo

		cNumTit := xFilial("SEK")+TRB->NUMERO
		For nLocTit := 1 to Len(aLocSEK)
			nLocCol	:= Ascan(aCampos,{|aValor|Alltrim(aValor) == aLocSEK[nLocTit] })                    // Result: 2
			cNumTit	+= aLinSEK[nTit,nLocCol]
		Next nLocTit		
		//Atualizar SEK
		SEK->(dbSetOrder(1))	
		SEK->(dbSeek(cNumTit))
		If Ascan(aCanParc,SEK->EK_CANPARC)== 0
			AAdd(aCanParc,SEK->EK_CANPARC)    
		Endif	
		RecLock('SEK',.F.)
		Replace EK_CANPARC	With ""
      MsUnLock()
		//Atualizar SE2
		RecLock('SE2',.F.)
		Replace E2_SALDO With E2_SALDO - (SEK->EK_VALOR + SEK->EK_DESCONT + nVlrDac) + (SEK->EK_JUROS + nMulta)
		Replace E2_BAIXA With SEK->EK_EMISSAO
      MsUnLock()
		If lPadrao570  .And. lLanca
			Do Case
				Case ( Alltrim(SEK->EK_TIPO) == Alltrim(GetSESnew("NCP")) )
					cAlias := "SF2"
				Case ( Alltrim(SEK->EK_TIPO) == Alltrim(GetSESnew("NDI")) )
					cAlias := "SF2"         
				Otherwise
					cAlias := "SF1"    
			EndCase
			cKeyImp := 	xFilial(cAlias)	+;
						SEK->EK_NUM		+;
						SEK->EK_PREFIXO	+;
						SEK->EK_FORNECE	+;
						SEK->EK_LOJA
			If ( cAlias == "SF1" )
				cKeyImp += SE1->E1_TIPO
			Endif
			Posicione(cAlias,1,cKeyImp,"F"+SubStr(cAlias,3,1)+"_VALIMP1")
			
			nTotalLanc	+= DetProva( nHdlPrv,;
			                    	"570",;
				                    "FINA086",;
				                    cLote,;
				                    /*nLinha*/,;
				                    /*lExecuta*/,;
				                    /*cCriterio*/,;
				                    /*lRateio*/,;
				                    /*cChaveBusca*/,;
			    	                /*aCT5*/,;
			        	            /*lPosiciona*/,;
			            	        @aFlagCTB,;
			                	    /*aTabRecOri*/,;
			                    	/*aDadosProva*/ )
		Endif
   Endif
Next

For nX := 1 To Len(aCanParc)
	dbSelectArea("SE5")
	dbSetOrder(10)
	If DbSeek(xFilial()+'SEK'+TRB->NUMERO+aCanParc[nX])
		RecLock('SE5',.F.)
		Replace E5_SITUACA With 'C'
		MsUnLock()
		If SE5->E5_LA == 'S '
			If lPadrao565  .And. lLanca
				Do Case
					Case ( Alltrim(SEK->EK_TIPO) == Alltrim(GetSESnew("NCP")) )
						cAlias := "SF2"
					Case ( Alltrim(SEK->EK_TIPO) == Alltrim(GetSESnew("NDI")) )
						cAlias := "SF2"         
					Otherwise
						cAlias := "SF1"    
				EndCase
				cKeyImp := 	xFilial(cAlias)	+;
							SEK->EK_NUM		+;
							SEK->EK_PREFIXO	+;
							SEK->EK_FORNECE	+;
							SEK->EK_LOJA
				If ( cAlias == "SF1" )
					cKeyImp += SE1->E1_TIPO
				Endif
				Posicione(cAlias,1,cKeyImp,"F"+SubStr(cAlias,3,1)+"_VALIMP1")
				
				nTotalLanc	+= DetProva( 	nHdlPrv,;
					                    	"565",;
						                    "FINA086",;
						                    cLote,;
						                    /*nLinha*/,;
						                    /*lExecuta*/,;
						                    /*cCriterio*/,;
						                    /*lRateio*/,;
						                    /*cChaveBusca*/,;
					    	                /*aCT5*/,;
					        	            /*lPosiciona*/,;
					            	        @aFlagCTB,;
					                	    /*aTabRecOri*/,;
					                    	/*aDadosProva*/ )
			Endif
		Endif
	Endif	
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera lan‡amento cont bil de estorno					   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF nTotalLanc > 0 .and.  lLanca
//	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Envia para Lan‡amento Cont bil					    	³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RodaProva(  nHdlPrv,;
				nTotalLanc)

	cA100Incl( cArquivo,;
	           nHdlPrv,;
	           3,;
	           cLote,;
	           lDigita,;
	           .F.,;
	           /*cOnLine*/,;
	           /*dData*/,;
	           /*dReproc*/,;
	           @aFlagCTB,;
	           /*aDadosProva*/,;
	           /*aDiario*/ )
	aFlagCTB := {}  // Limpa o coteudo apos a efetivacao do lancamento

Endif

End Transaction
			
Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fa086Sel ³ Autor ³ Lucas                 ³ Data ³ 16.12.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda da mBrowse ou retorna a ³±±
±±³          ³ para o BROWSE                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA086                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A086Sel(nOpcao,aDados)
Local nX	:=	0
For nX:=1 To Len(aDados)
	aDados[nX][1]	:=	nOpcao
Next	
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef  ³ Autor ³ Lucas                 ³ Data ³ 16.12.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Criação do aRotina na redefinição do MenuDef.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA086                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/        
Static Function MenuDef()
Local aRotina := {}
	If cPaisLoc == "CHI" .Or. cPaisLoc == "BRA" 
		aRotina := {  { OemToAnsi(STR0013),'fa086Buscar',0 ,1},;  //"bUscar"
				{ OemToAnsi(STR0014),'fa086Visual',0 ,1},;  //"Visualizar"
				{ OemToAnsi(STR0062),'Fa086CanPa(.F.)',0 ,1},;  //"Canc. Parc."		 //"Can. parcial"
				{ OemToAnsi(STR0063),'Fa086CanPa(.T.)',0 ,1},;  //"Canc. Parc."		 //"Est. Can. Parc."
				{ OemToAnsi(STR0015),'fa086Cancel',0 ,1} }  //"Cancelar"
	ElseIf cPaisLoc $ "ARG|DOM|EQU"
		aRotina := {  { OemToAnsi(STR0013),'fa086Buscar',0 ,1},;  //"bUscar"
				{ OemToAnsi(STR0014),'fa086Visual',0 ,1},;  //"Visualizar"
				{ OemToAnsi(STR0015),'fa086Cancel',0 ,1},;  //"Cancelar"
				{ OemToAnsi("Leyenda"),'fa086Leg',0 ,2} }  //"Leyenda"
	Else
		aRotina := {  { OemToAnsi(STR0013),'fa086Buscar',0 ,1},;  //"bUscar"
				{ OemToAnsi(STR0014),'fa086Visual',0 ,1},;  //"Visualizar"
				{ OemToAnsi(STR0015),'fa086Cancel',0 ,1} }  //"Cancelar"
	Endif          
Return(aRotina)  







      
Static Function a086chSFE()
Local aFiles := Iif(cPaisLoc=="ANG",Array(ADIR("*.EM")),{})
Local lRet:=.t.
Local lDel:=.F.
Local lValida:=.T.
Local nX
Local aDatas	:=	{}
If ExistBlock("A086SFEG")
	lRet	:=	ExecBlock("A086SFEG",.F.,.F.,lRet)
	lValida:=.f.
Endif                                                 
If cPaisLoc=="ANG" .And. lValida
	DbSelectArea("SFE")
	DbSetOrder(2)   // / Pesquisa por Ordem de pago
	If	SFE->(dbSeek(xFilial("SFE")+ TRB->NUMERO+ "3"))
	//Exemplo de nome de arquivo de apuração: ADDMMAADDMMAA0101.II, onde:
		//A	Indica que o arquivo em questão é de apuração de impostos.
		//DDMMAA	Data inicial do processamento (dia, com dois caracteres, mês, com dois caracteres e ano, com dois caracteres)
		//DDMMAA	Data final do processamento (dia, com dois caracteres, mês, com dois caracteres e ano, com dois caracteres)
		//01	Código da empresa que está efetuando a apuração.
		//01	Código da filial que está efetuando a apuração.
		//II	Indica o imposto apurado, sendo:
			//SE = Imposto de Selo;
			//CO = Imposto de Consumo e
			//EM = Imposto de Empreitada
        ADIR("A????????????"+cEmpAnt+cFilAnt+".EM", aFiles)
		For nX:=1 TO Len(aFiles)
			AAdd(aDatas,{Ctod(Substr(aFiles[nX],2,2)+"/"+Substr(aFiles[nX], 4,2)+"/"+Substr(aFiles[nX],6,2)),;
					Ctod(Substr(aFiles[nX],8,2)+"/"+Substr(aFiles[nX],10,2)+"/"+Substr(aFiles[nX],12,2))})
		Next
		For nX:= 1 To Len(aDatas)
			If SFE->FE_EMISSAO >= aDatas[nX,1] .And. SFE->FE_EMISSAO <= aDatas[nX,2]
				If Aviso(STR0086,STR0087+;//"Atencao" ##"Foi encontrada uma apuracao para uma retencao de Empreitadas, confirma a exclusão da OP?"
						CHR(13)+CHR(10)+STR0088,{STR0089,STR0090}) == 2 //"Se optar por excluir deverá refazer a apuração (somente é permitido se ainda não foi paga)."##"Continuar"##"Cancelar"
					lRet	:=	.F.	
				Endif			
				Exit
			Endif
		Next	
	Endif
ElseIf cPaisLoc=="ARG" .And. lValida
	DbSelectArea("SFE")
	DbSetOrder(2)   // / Pesquisa por Ordem de pago
	
	If	SFE->(dbSeek(xFilial("SFE")+ TRB->NUMERO+ "G"))
		cConceito:= SFE->FE_CONCEPT
		 DbSetOrder(3)        // Indice por codigo de fornecedor
	 // 	If SFE->EF_TIPO$"S"
			cChaveSFE := xFilial("SFE")+TRB->PROVEEDOR+TRB->SUCURSAL
			If SFE->FE_RETENC = 0 //SFE->FE_TIPO$"S|G"      
				SFE->(dbSkip())
				While !SFE->(Eof()) .And. cChaveSFE == xFilial("SFE")+SFE->FE_FORNECE+SFE->FE_LOJA .And.  lRet
					If (Month(SFE->FE_EMISSAO) == Month(TRB->EMISION) .And.YEAR(SFE->FE_EMISSAO)==Year(TRB->EMISION )) .And.;
					(SFE->FE_TIPO $"G") .And. cConceito==SFE->FE_CONCEPT
						If SFE->FE_RETENC > 0 .And. SFE->FE_ORDPAGO <> TRB->NUMERO  .And. Empty(SFE->FE_DTESTOR)
							MsgAlert(STR0085 + "  " + SFE->FE_ORDPAGO,"Ganancias")
						 	 lRet:=.F.  
						EndIf	
				    EndIf 
				    SFE->(dbSkip())   
				 EndDo
			Else
				  	
		    	lDel:= .F.		  	
				aAreaSFE:=GetArea()
				SFE->(dbSkip(-1))  
				While !SFE->(Eof()) .And. cChaveSFE == xFilial("SFE")+SFE->FE_FORNECE+SFE->FE_LOJA .And. (Month(SFE->FE_EMISSAO) == Month(TRB->EMISION) .And.YEAR(SFE->FE_EMISSAO)==Year(TRB->EMISION )) .and.	 !lDel .And. lRet 
					If SFE->FE_TIPO $"G" 
					 	If SFE->FE_RETENC = 0 .And. SFE->FE_ORDPAGO <> TRB->NUMERO 
								
							RestArea(aAreaSFE)
							SFE->(DBSkip())
							If !SFE->(Eof()) 
								While !SFE->(Eof()) .And. cChaveSFE == xFilial("SFE")+SFE->FE_FORNECE+SFE->FE_LOJA .And.  lRet  //.And. cConceito==SFE->FE_CONCEPT 
									If (Month(SFE->FE_EMISSAO) == Month(TRB->EMISION) .And.YEAR(SFE->FE_EMISSAO)==Year(TRB->EMISION )) .And.;
									(SFE->FE_TIPO $"G") .And. cConceito==SFE->FE_CONCEPT   
										If SFE->FE_RETENC > 0 .And. SFE->FE_ORDPAGO <> TRB->NUMERO .And. Empty(SFE->FE_DTRETOR) .And. Empty(FE_DTESTOR)
											MsgAlert(STR0085 + "  " + SFE->FE_ORDPAGO,"Ganancias")
											 lRet :=.F.
										EndIf	                  
			       	        		EndIf                   
		           	        		SFE->(DBSkip())
		           	        	EndDo	
		           	     	 Else
			           	     	 lDel:= .T.
		           	     	 EndIF	
					    Else
					    	lDel:= .T.
					    EndIf	
					EndIf
					SFE->(DBSkip())
				EndDo	
			EndIf         
				
	EndIf
	DbSelectArea("SFE")
	DbSetOrder(2)
	If	SFE->(dbSeek(xFilial("SFE")+ TRB->NUMERO+ "S")) .And.  lRet 
		cConceito:= SFE->FE_CONCEPT
			DbSetOrder(3)
			cChaveSFE := xFilial("SFE")+TRB->PROVEEDOR+TRB->SUCURSAL
			If SFE->FE_RETENC = 0 //SFE->FE_TIPO$"S|G"      
				SFE->(dbSkip())
				While !SFE->(Eof()) .And. cChaveSFE == xFilial("SFE")+SFE->FE_FORNECE+SFE->FE_LOJA  .And.  lRet 
					If (Month(SFE->FE_EMISSAO) == Month(TRB->EMISION) .And.YEAR(SFE->FE_EMISSAO)==Year(TRB->EMISION )) .And.;
					(SFE->FE_TIPO $"S")
						If SFE->FE_RETENC > 0 .And. SFE->FE_ORDPAGO <> TRB->NUMERO .And. Empty(SFE->FE_DTRETOR)//.And. SFE->FE_ORDPAGO > TRB->NUMERO//TRB->EMISION < SFE->FE_EMISSAO) //.And. TRB->EMISION <> SFE->FE_EMISSAO  
							MsgAlert(STR0085 + "  " + SFE->FE_ORDPAGO,"SUSS")
						 	 lRet :=.F.
						EndIf	
						     
				    EndIf 
				    SFE->(dbSkip())   
				 EndDo
			Else
				  	
		    	lDel:= .F.		  	
				aAreaSFE:=GetArea()
				SFE->(dbSkip(-1))  
				While !SFE->(Eof()) .And. cChaveSFE == xFilial("SFE")+SFE->FE_FORNECE+SFE->FE_LOJA .And. (Month(SFE->FE_EMISSAO) == Month(TRB->EMISION) .And.YEAR(SFE->FE_EMISSAO)==Year(TRB->EMISION )) .and.	 !lDel  .And.  lRet 
					If SFE->FE_TIPO $"S" //.And. cConceito==SFE->FE_CONCEPT
					 	If SFE->FE_RETENC = 0 .And. SFE->FE_ORDPAGO <> TRB->NUMERO 
								
							RestArea(aAreaSFE)
							SFE->(DBSkip())
							If !SFE->(Eof()) 
									  
								While !SFE->(Eof()) .And. cChaveSFE == xFilial("SFE")+SFE->FE_FORNECE+SFE->FE_LOJA //.And. cConceito==SFE->FE_CONCEPT 
									If (Month(SFE->FE_EMISSAO) == Month(TRB->EMISION) .And.YEAR(SFE->FE_EMISSAO)==Year(TRB->EMISION )) .And.;
									(SFE->FE_TIPO $"S")  
										If SFE->FE_RETENC > 0 .And. SFE->FE_ORDPAGO <> TRB->NUMERO .And. Empty(SFE->FE_DTRETOR)
											MsgAlert(STR0085 + "  " + SFE->FE_ORDPAGO,"SUSS")
											 lRet :=.F.
										EndIf	                  
			       	        		EndIf                 
		           	        		SFE->(DBSkip())
		           	        	EndDo	
		           	     	 Else
			           	     	 lDel:= .T.
		           	     	 EndIF	
					    Else
					    	lDel:= .T.
					    EndIf	
					EndIf
					SFE->(DBSkip())
				EndDo	
			EndIf         
	EndIf
ELSEIF cPaisLoc=="PER" .And. lValida
	DbSelectArea("SFE")
	DbSetOrder(2)   // / Pesquisa por Ordem de pago
	If	SFE->(dbSeek(xFilial("SFE")+ TRB->NUMERO+ "I"))
	//Exemplo de nome de arquivo de apuração: ADDMMAADDMMAA0101.II, onde:
		//A	Indica que o arquivo em questão é de apuração de impostos.
		//DDMMAA	Data inicial do processamento (dia, com dois caracteres, mês, com dois caracteres e ano, com dois caracteres)
		//DDMMAA	Data final do processamento (dia, com dois caracteres, mês, com dois caracteres e ano, com dois caracteres)
		//01	Código da empresa que está efetuando a apuração.
		//01	Código da filial que está efetuando a apuração.
		//II	Indica o imposto apurado, sendo:
			//IG = IGV;
			//IS = ISC
        ADIR("A????????????"+cEmpAnt+cFilAnt+".IG", aFiles)
		For nX:=1 TO Len(aFiles)
			AAdd(aDatas,{Ctod(Substr(aFiles[nX],2,2)+"/"+Substr(aFiles[nX], 4,2)+"/"+Substr(aFiles[nX],6,2)),;
					Ctod(Substr(aFiles[nX],8,2)+"/"+Substr(aFiles[nX],10,2)+"/"+Substr(aFiles[nX],12,2))})
		Next
		For nX:= 1 To Len(aDatas)
			If SFE->FE_EMISSAO >= aDatas[nX,1] .And. SFE->FE_EMISSAO <= aDatas[nX,2]
			//	If Aviso("Atencao","Foi encontrada uma apuracao para uma retencao do IGV, confirma a exclusão da OP?"+;
			  //			CHR(13)+CHR(10)+"Se optar por excluir deverá refazer a apuração (somente é permitido se ainda não foi paga).",{"Continuar","Cancelar"}) == 2
			   	If Aviso(STR0086, STR0092 +;
						CHR(13)+CHR(10)+STR0093,{STR0089,STR0090}) == 2
			
					lRet	:=	.F.	
				Endif			
				Exit
			Endif
		Next	
	Endif

	/* Verifica se foi feita retencao de IR */
	If	SFE->(dbSeek(xFilial("SFE")+ PadR(TRB->NUMERO,TamSX3("FE_ORDPAGO")[1])+ "R"))
		lRet := MsgYesNo(AllTrim(TRB->NUMERO) + " - " + STR0094 + CRLF + STR0093,STR0086)
	Endif
EndIf	

If ExistBlock("A086SFE")
	lRet	:=	ExecBlock("A086SFE",.F.,.F.,lRet)
Endif                                                 

Return(lRet)


STATIC Function AjustaSx1()
Local aArea 	:= GetArea()
Local nTamTitSX3:= 0       
Local cGrupoSX3	:= ""  
Local nTamSX1   := Len(SX1->X1_GRUPO)
Local cPerg := "PAG018"



//Altera o tamanho da pergunta
dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("EK_ORDPAGO")     
nTamTitSX3	:= SX3->X3_TAMANHO
cGrupoSX3	:= SX3->X3_GRPSXG 

dbSelectArea("SX1")
dbSetOrder(1)
If DbSeek(PADR(cPerg,nTamSX1)+"04")
	RecLock("SX1")
	Replace X1_TAMANHO	With nTamTitSX3 
	Replace X1_GRPSXG 	With cGrupoSX3
	MsUnlock()
Endif

dbSelectArea("SX1")
dbSetOrder(1)
If DbSeek(PADR(cPerg,nTamSX1)+"05")
	RecLock("SX1")
	Replace X1_TAMANHO	With nTamTitSX3 
	Replace X1_GRPSXG 	With cGrupoSX3
	MsUnlock()
Endif


RestArea(aArea)
Return Nil
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fa086Leg ³ Autor ³ Lucas                 ³ Data ³ 16.12.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda da mBrowse ou retorna a ³±±
±±³          ³ para o BROWSE                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA086                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function fa086Leg(cAlias, nReg)

Local aLegenda := 	{ 	{"BR_VERDE"   , STR0098 },;   	//"Disponivel para Anulación"
						{"BR_VERMELHO", STR0099 },;   	//"Orden de Pago Cancelada"
						{"BR_AMARELO" , STR0100	},;   	//"Cheques Vinculados"
						{"BR_PRETO"   , "Cheques Compensados"		},;   //"Cheques Compensados"						
						{"BR_AZUL"    , "Retencion Generada y Bajada"}	} //"Retencion Gerada e Baixada"
Local uRetorno := .T.

//Conciliação Bancária
If cPaisLoc $ "ARG"
	aAdd(aLegenda,{"BR_PINK", STR0110}) //Movimento Conciliado
EndIf

//Lote Financeiro
If cPaisLoc $ "ARG" .And. AliasInDic("FJB") .And. AliasInDic("FJC") .And. AliasInDic("FJD") 
		aAdd(aLegenda,{"BR_LARANJA", STR0111}) //Ordem de Pago em Lote Ativo	
EndIf

If nReg = Nil	// Chamada direta da funcao onde nao passa, via menu Recno eh passado
	uRetorno := {}
	Aadd(uRetorno, { 'TRB->SITUACAO=="01"', aLegenda[1][1] } )
	Aadd(uRetorno, { 'TRB->SITUACAO=="02"', aLegenda[2][1] } )
	Aadd(uRetorno, { 'TRB->SITUACAO=="03"', aLegenda[3][1] } )
	Aadd(uRetorno, { 'TRB->SITUACAO=="04"', aLegenda[4][1] } )
	Aadd(uRetorno, { 'TRB->SITUACAO=="05"', aLegenda[5][1] } )	
	
	//Conciliação Bancária
	If cPaisLoc $ "ARG"
		Aadd(uRetorno, { 'TRB->SITUACAO=="06"', aLegenda[6][1] } )
	EndIf
	
	If cPaisLoc $ "ARG" .And. AliasInDic("FJB") .And. AliasInDic("FJC") .And. AliasInDic("FJD") 
		Aadd(uRetorno, { 'TRB->SITUACAO=="07"', aLegenda[7][1] } )
	EndIf
		
Else
	BrwLegenda(STR0102, STR0103, aLegenda) //"Anulación de Orden de Pago"###"Legenda"
Endif

Return uRetorno

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fa086VldSIX ³ Autor ³ Lucas              ³ Data ³ 16.12.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validar a existencia do indice 9 para a tabela SEF.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA086                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function fa086VldSIX()
Local aArea := GetArea()
Local lRet  := .F.
SIX->(dbSetOrder(1))
If SIX->(dbSeek("SEF9")) 
	If !Empty(SIX->NICKNAME)
   		lRet := .T.
 	Else
 		RecLock("SIX",.F.)
    	NICKNAME  := "EQU09"
    	MsUnLock()
    	lRet := .T.
 	EndIf
EndIf
RestArea(aArea)
Return lRet                     

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fa086MBrow ³ Autor ³ Lucas               ³ Data ³ 16.12.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Define uma tela para executar a MsSelect, simulando uma    ³±±
±±³          ³ MarkBrowse.                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA086                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fa086MBrow(cAlias,cCpoMark,cCpo,aCpos,cMarca,nOpcAuto)
Local nOpca    := 0
Local aCores   := {}
Local aButtons := {}
Local aButText := {}
Local lLegenda := .T.
Local lConfirm := .F.

AADD(aCores, { 'TRB->SITUACAO == "01"', "BR_VERDE" } )		//"Disponivel para Anulación"
AADD(aCores, { 'TRB->SITUACAO == "02"', "BR_VERMELHO" } )	//"Orden de Pago Cancelada"
AADD(aCores, { 'TRB->SITUACAO == "03"', "BR_AMARELO" } )	//"Cheques Vinculados"
AADD(aCores, { 'TRB->SITUACAO == "04"', "BR_PRETO" } )		//"Cheques Compensados"  
AADD(aCores, { 'TRB->SITUACAO == "05"', "BR_AZUL"})         //"Doctos Generados Bajados"

//Conciliação Bancária
If cPaisLoc $ "ARG"
	AADD(aCores, { 'TRB->SITUACAO == "06"', "BR_PINK"}) //Movimento Conciliado 	
EndIf

//Lote Financeiro
If cPaisLoc $ "ARG" .And. AliasInDic("FJB") .And. AliasInDic("FJC") .And. AliasInDic("FJD") 
	AADD(aCores, { 'TRB->SITUACAO == "07"', "BR_LARANJA"})  //Ordem de Pago em Lote Ativo	
EndIf

Aadd(aButtons,{'RECALC' ,{|| fa086Buscar()},,OemToAnsi("Buscar")+"",OemToAnsi("Buscar")}) 
Aadd(aButtons,{'POSCLI' ,{|| fa086Visual()},,OemToAnsi("Visualizar")+"",OemToAnsi("Visualizar")}) 
Aadd(aButtons,{'NOTE'   ,{|| fa086Leg(cAlias, TRB->(Recno()))}   ,,OemToAnsi("Leyenda")+"",OemToAnsi("Leyenda")}) 

aSize := MSADVSIZE()

DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0103) From aSize[7],0 To aSize[6],aSize[5] OF oMainWnd PIXEL  //"Cancelamento da Ordem de Pago"

	oDlg:lMaximized := .T.

	TRB->(dbGoTop())

	oMark:=MsSelect():New("TRB","MARK",'SITUACAO=="02".OR.SITUACAO=="04".OR.SITUACAO=="05".OR.SITUACAO=="06".OR.SITUACAO=="07"',aCpos,,cMarcaTR,{02,1,123,316},,,,,aCores)
	oMark:oBrowse:lhasMark := .t.
	oMark:oBrowse:lCanAllmark := .t.
	oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT                                 
	oMark:oBrowse:REFRESH()	

ACTIVATE MSDIALOG oDlg ON INIT ( EnchoiceBar( oDlg,{|| lConfirm:=.T.,oDlg:End()} , {|| oDlg:End() },,aButtons )) CENTERED //"Deseja cancelar?"
               
If lConfirm
	fa086Cancel(cAlias,nOpcAuto)
EndIf	  

Return


Static Function lRetCkPG(n,cDebInm,cBanco,nPagar)
Local lRetCx:=.T.
If cPaisLoc == "PER"
   If n == 3
      If cBanco $ (Left(GetMv("MV_CXFIN"),TamSX3("A6_COD")[1])+"/"+GetMv("MV_CARTEIR"))  .or. IsCaixaLoja(cBanco)
         lRetCx:=.F.
      Endif      
   Endif   
Endif   
Return(lRetCx)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³a086checkTºAutor  ³Microsiga           ºFecha ³  04/09/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Apaga os titulos gerados para retencoes/recolhimento de    º±±
±±º          ³ impostos.                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function a086checkTX()
Local lRet:= .T.
Local cAgente	:= GETMV("MV_AGENTE")
Local cFornec	:= ""
Local cNum		:= ""
Local cFilSE2	:= ""
Local cPrefixo	:= ""

If cPaisLoc=="PAR" 

	DbSelectArea("SA2")
	dBSetOrder(1)
	DbSeek(xFilial("SA2")+TRB->PROVEEDOR+TRB->SUCURSAL)
	If SA2->A2_PAIS <> "586" .And. !Empty(SA2->A2_PAIS) 
		cPrefixo:= "EXT" // Fornecedor do tipo exterior
	ElseIf (Subs(cAgente,1,1) == "E") 
		cPrefixo:="EXP"  // Agente Exportador
	ElseIf (Subs(cAgente,1,1) == "D") 	 
		cPrefixo:="DES"  // Agente Designado
	EndIf
	
	DbSelectArea("SE2")
	dBSetOrder(1)
	If DbSeek(xFilial("SE2")+cPrefixo+TRB->NUMERO)
		While SE2->(!Eof() .AND. E2_FILIAL == xFilial("SE2") )  .And. lRet
			If  TRB->NUMERO == Alltrim(SE2->E2_NUM) .And. SE2->E2_PREFIXO == cPrefixo .And. SE2->E2_TIPO == "TX " .And. !Empty(SE2->E2_BAIXA)
				MsgAlert(STR0104+STR0105)
				lRet:=.F.
			EndIf  
			SE2->(DBSkip())
		EndDo 
	EndIf	
ElseIf cPaisLoc == "PER"
	lRet := .T.
	cFornec := GetMV("MV_UNIAO",.T.,"FISCO")
	cFornec := Padr(cFornec,TamSX3("A2_COD")[1])
	SA2->(DbSetOrder(1))
	If SA2->(DbSeek(xFilial("SA2") + cFornec))
		SE2->(DbSetOrder(6))
		cFilSE2 := xFilial("SE2")
		cNum := Padr(TRB->NUMERO,TamSX3("E2_NUM")[1])
		If SE2->(DbSeek(xFilial("SE2") + cFornec + SA2->A2_LOJA + Space(Len(SE2->E2_PREFIXO)) + cNum))		//o prefixo sempre e deixado em branco (ver fina085a - f085titimp)
			While !(SE2->(Eof())) .And. (SE2->E2_FILIAL == cFilSE2) .And. (SE2->E2_FORNECE == cFornec) .And. (SE2->E2_LOJA == SA2->A2_LOJA) .And. (SE2->E2_NUM == cNum) .And. lRet
				lRet := Empty(SE2->E2_BAIXA)
				SE2->(DbSkip())
			Enddo
			If !lRet
				MsgAlert(STR0104 + STR0105)
			Endif
		Endif
	Endif
EndIf
Return(lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FA086PMS   ³ Autor ³Jandir Deodato        ³ Data ³04/09/12   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Valida se o PA da OP está apropriado no Totvs Obras e Projetos³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FA086PMS()
Local aArea		  :={}
Local AAreaSE2	  :={}
Local aAreaAFR	  :={}
Local cAliasTMP
Local lRet:=.T.
aArea:=GetArea()
dbSelectArea("SE2")
aAreaSE2:=SE2->(GetArea())
SE2->(dbSetOrder(1))//FILIAL+PREFIXO+NUM+PARCELA+TIPO+FORNECEDOR+LOJA
dbSelectArea("AFR")
aAreaAFR:=AFR->(GetArea())
AFR->(dbSetOrder(2))//FILIAL+PREFIXO+NUM+PARCELA+TIPO+FORNECEDOR+LOJA+PROJETO+REVISAO
cAliasTMP:=GetNextAlias()
If SE2->(dbSeek(xFilial("SE2")+SEK->EK_PREFIXO+SEK->EK_NUM+SEK->EK_PARCELA+SEK->EK_TIPO+SEK->EK_FORNECE+SEK->EK_LOJA))
	If AFR->(dbSeek(xFilial("SE2")+SEK->EK_PREFIXO+SEK->EK_NUM+SEK->EK_PARCELA+SEK->EK_TIPO+SEK->EK_FORNECE+SEK->EK_LOJA))
		cQuery:="SELECT AFR_VIAINT FROM " +RetSqlName("AFR")
		cQuery+=" WHERE AFR_FILIAL = '"+xFilial("AFR") + "' AND AFR_PREFIX ='"+SEK->EK_PREFIXO+"' AND AFR_NUM ='"+SEK->EK_NUM+"'"
		cQuery+=" AND AFR_PARCEL='"+SEK->EK_PARCELA+"' AND AFR_TIPO='"+SEK->EK_TIPO+"' AND AFR_FORNEC='"+SEK->EK_FORNECE+"'"
		cQuery+=" AND AFR_LOJA='"+SEK->EK_LOJA+"' AND D_E_L_E_T_ =' ' "
		cQuery:=ChangeQuery(cQuery)
		If Select(cAliasTMP)>0
			(cAliasTMP)->(dbCloseArea())
		EndIf
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasTMP, .T., .T.)
		(cAliasTMP)->(dbGoTop())
		While (cAliasTMP)->(!EOF()) .and. lRet
			If (cAliasTMP)->AFR_VIAINT=='S'
				lRet:=.F.
				Help( " ", 1, "PMSXTOP",, OemToAnsi(STR0107)+" "+"("+SEK->EK_TIPO+")"+" "+rTrim(SEK->EK_NUM)+" " +OemToAnsi(STR0108)+CRLF+OemToAnsi(STR0109), 1, 0 )//O Título + "vinculado a esta ordem de pago esta apropriado  no Totvs Obras e Projetos." +"Desfaça a apropriação no TOP antes de cancelar a OP"
			Endif
			(cAliasTMP)->(dbSkip())
		EndDo
		(cAliasTMP)->(dbCloseArea())
		If lRet
			PMSWriteFI(2,"SE2")//extorno
			PMSWriteFI(3,"SE2")//exclusao
		Endif
	Endif
Endif
RestArea(aAreaAFR)
RestArea(aAreaSE2)
RestArea(aArea)
Return lRet    

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ValidCH   ³ Autor ³Ramon Teodoro          ³ Data ³23/04/13   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Valida a permissão da O.P. para o cancelamento, caso exista  ³±±
±±³ algum cheque relacionado que esteja baixado, exibe o help              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ValidCH(cAlias)
Local lRetorna := .T.

If (cAlias)->PODE == "N"  

	aHelpSpa := {"Existen cheques bajados ","relacionados a esta Orden de Pago."}
  	aSolSpa  := {"Anule la baja de los cheques." }
	PutHelp("PFINA086",,,aHelpSpa,.T.) 
	PutHelp("SFINA086",,,aSolSpa,.T.)  
	
	Help( " ",1,"FINA086" ) 

	lRetorna := .F.
EndIf 

If lRetorna
   lMarca := ((cAlias)->MARK== cMarcaTR)
   TRB->MARK := If(lMarca,"",cMarcaTR)
EndIf

Return lRetorna

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VerRetIB   ³ Autor ³ Emanuel V.V.        ³ Data ³ 22.07.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcion validar si la orden de Pago que se anulara tiene   ³±±
±±³          ³ retencion de IB y es de la provincia de Rio Negro          ³±±
±±³          ³ y se verifica reglas del llamado TPMRHJ para saber si      ³±±
±±³          ³ procede o no anulacion                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA086                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VerRetIB(aRespRN)

Local aArea		:= GetArea()	
Local nOrdSFE		:= Iif(Select("SFE")<> 0,(SFE->(IndexOrd())),0)
Local nRegSFE		:= Iif(Select("SFE")<> 0,(SFE->(Recno())),0)
Local nOrdCCO		:= Iif(Select("CCO")<> 0,(CCO->(IndexOrd())),0)
Local nRegCCO		:= Iif(Select("CCO")<> 0,(CCO->(Recno())),0)
Local lProcede 	:= .T.
Local lRespRN		:= .F.
Default aRespRN 	:= {0,.F.,.F.}  

If cPaisLoc=="ARG" .and. CCO->(FieldPos("CCO_CRETOP")) > 0 .and. CCO->(FieldPos("CCO_IMPRET")) > 0

	DbSelectArea("SFE")
	DbSetOrder(2) // FE_FILIAL+FE_ORDPAGO+FE_TIPO                                                                                                                                    
	If SFE->(dbSeek(xFilial("SFE")+ TRB->NUMERO + "B")) // Verifico si tiene Retencion IB
		IF SFE->FE_EST == "RN"
			If CCO->(DbSeek(xFilial("CCO")+"RN"))
				If !Empty(CCO->CCO_CRETOP)
					aAdd(aRespRN,{CCO->CCO_CRETOP,.F.,.F.})
				Endif 
				If CCO->CCO_CRETOP == "1"
					lProcede 	:= .T.		
				ElseIf CCO->CCO_CRETOP == "2"
					If CCO->CCO_IMPRET <= SFE->FE_RETENC
						lRespRN := MSGYESNO(OemToAnsi(STR0115) + CRLF + OemToAnsi(STR0114), OemToAnsi(STR0086))
						aRespRN[1][2] := lRespRN
						aRespRN[1][3] := .T.  
						If lRespRN
							lProcede 	:= .T.
						Else
							lProcede 	:= .F.
						Endif 
					Endif					
				Endif 
			Endif
		Endif 
	Endif 

	If nOrdSFE <> 0
		SFE->(DbSetOrder(nOrdSFE))
		SFE->(DbGoto(nRegSFE))
	Endif 
	If nOrdCCO <> 0
		CCO->(DbSetOrder(nOrdCCO))
		CCO->(DbGoto(nRegCCO))
	Endif  
	RestArea( aArea )	
Endif  

Return lProcede