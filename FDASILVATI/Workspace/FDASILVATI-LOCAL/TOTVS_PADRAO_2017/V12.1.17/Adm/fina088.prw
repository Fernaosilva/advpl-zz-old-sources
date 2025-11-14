#Include "FINA088.CH"
#Include "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "FWMVCDEF.CH"

Static _oFINA0881
Static _oFINA0882

Static lExistFKD := ExistFunc("FAtuFKDBx")
STATIC lExistVa		:= ExistFunc("FValAcess")

/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ FINA088  ¦ Autor ¦ BRUNO SOBIESKI        ¦ Data ¦ 12.05.99 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ CANCELAMENTO DO RECIBO.                                    ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦                                                            ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
//Wagner Montenegro * 08/06/10 * Implementado tratamento para cancelamento
//                             * do ITF e contabilização
//Roberto González *  01/03/17 * Se añaden filtros en la anulación para 
//									* borrar solamente los propios registros.
//Raul Ortiz  *MMI-5895*07/06/17*Modificaciones para Mexico "Complemento  
//            *        *        *de Recepión de Pagos 
//LuisEnríquez*DMINA-  *19/04/18*Se modifica función para tomar valor de nVlrBaiP  
//            *2015    *        *de acuerdo a E5_MOEDA.  (COL)
*/
Function Fina088(nOpcAuto,lMsg,aCab)

Local lPergunte := .F.
Local cChave
Local cArqTrab
Local aCampos := {}
Local cIndOrdPag
Local cIndArqTmp
Local aCpos := {}
Local cPerg := "FIN088"
Local lF088NP1 := ExistBlock ("F088NP1")
Local lF088NP2 := ExistBlock ("F088NP2")
Local aCores := {}

If nOpcAuto = 3 .And. !Empty(aCab)
	lPergunte := .F.
Else
	If IsPanelFin()
		lPergunte := PergInPanel(cPerg,.T.)
	Else
	   lPergunte := pergunte(cPerg,.T.)
	Endif	
Endif

If !lPergunte .And. nOpcAuto != 3
	Return
EndIf

Private cCond	:= ".T."
Private nDecs := MsDecimais(mv_par06)
Private cCadastro := OemToAnsi(STR0009) 
Private aPos:= {  8,  4, 11, 74 }
Private lInverte := .F.
Private cMarcaTR       
Private cCodDiario := ""
Private aDiario :={}


DEFAULT nOpcAuto := 0
DEFAULT lMsg := .F.
DEFAULT aCab := {}

AADD(aCampos,{ "MARK"     , "C", 2, 0 })
AADD(aCampos,{ "SERIE "   , "C", TamSX3("EL_SERIE")[1], 0 })
AADD(aCampos,{ "NUMERO"   , "C", TamSX3("EL_RECIBO")[1], 0 })
AADD(aCampos,{ "CLIENTE"  , "C", TamSX3("EL_CLIENTE")[1], 0 })
AADD(aCampos,{ "SUCURSAL" , "C", TamSX3("EL_LOJA")[1], 0 })
AADD(aCampos,{ "CLIORIG"  , "C", TamSX3("EL_CLIORIG")[1], 0 })
AADD(aCampos,{ "SUCORIG"  , "C", TamSX3("EL_LOJORIG")[1], 0 })
AADD(aCampos,{ "TOTALBRUT", "N", 17, nDecs })
AADD(aCampos,{ "TOTALRET" , "N", 17, nDecs })
AADD(aCampos,{ "TOTALRAS" , "N", 17, nDecs })
AADD(aCampos,{ "TOTALNETO", "N", 17, nDecs })
AADD(aCampos,{ "EMISION"  , "D",  8, 0 })
AADD(aCampos,{ "NATUREZA", "C",  TamSX3("EL_NATUREZA")[1], 0 })
AADD(aCampos,{ "CHEQUE"  , "C",  1, 0 })
If cPaisLoc == "MEX"
	AADD(aCampos,{ "FECTIMB"  , "D",  TamSX3("EL_FECTIMB")[1], 0 })
	AADD(aCampos,{ "UUID"  , "C",  TamSX3("EL_UUID")[1], 0 })
EndIF
AADD(aCampos,{ "CANCELADA", "C",  1, 0 })
AADD(aCampos,{ "PODE", "C",  1, 0 })
AADD(aCampos,{ "COBRADOR", "C", TamSX3("EL_COBRAD")[1], 0 })

If cPaisLoc = "MEX" .and. lF088NP1
  aCampos := ExecBlock ("F088NP1",.F.,.F.,aCampos)
EndIf


If(_oFINA0881 <> NIL)
	_oFINA0881:Delete()
	_oFINA0881 := NIL

EndIf

//Cria o Objeto do FwTemporaryTable
_oFINA0881 := FwTemporaryTable():New("TRB")

//Cria a estrutura do alias temporario
_oFINA0881:SetFields(aCampos)

//Adiciona o indicie na tabela temporaria
_oFINA0881:AddIndex("1",{"SERIE","NUMERO"})

//Criando a Tabela Temporaria
_oFINA0881:Create()

cIndOrdPag :=	CriaTrab(Nil,.F.)
cIndArqTmp :=	CriaTrab(Nil,.F.)


cChave   := "EL_FILIAL+EL_CLIENTE+EL_LOJA+EL_SERIE+EL_RECIBO" 

DbSelectArea("SEL")
If ExistBlock('F088FLT')
	cCond	:=	ExecBlock('F088FLT',.F.,.F.)
Endif
IndRegua("SEL",cIndArqTmp,cChave,,cCond,OemToAnsi(STR0043))  // "Creando Archivo..."
nIndex   := Retindex("SEL")

DbSetOrder(nIndex+1)

Processa({|| GeraTRB()})

Retindex("SEL")
Ferase(cIndArqTmp+OrdBagExt())

If BOF() .and. EOF()
	Help(" ",1,"RECNO")
Else
	aCpos:={}
	AADD(aCpos,{ "MARK"     , "","" })
	AADD(aCpos,{ "SERIE"   , "", OemToAnsi(STR0023) })  //"Serie"
	AADD(aCpos,{ "NUMERO"   , "", OemToAnsi(STR0002) })  //"Recibo"
	AADD(aCpos,{ "CLIORIG"  , "", OemToAnsi(STR0050) })  //"Cliente"
	AADD(aCpos,{ "SUCORIG" , "", OemToAnsi(STR0003) })  //"Suc."
	AADD(aCpos,{ "TOTALBRUT", "", OemToAnsi(STR0004),PesqPict("SEL","EL_VALOR",16,mv_par06) })  //"Total Bruto"
	AADD(aCpos,{ "TOTALRET" , "", OemToAnsi(STR0005) })  //"Retenciones"
	AADD(aCpos,{ "TOTALRAS" , "", OemToAnsi(STR0006),PesqPict("SEL","EL_VALOR",16,mv_par06) })  //"RCs. Anticipados"
	AADD(aCpos,{ "TOTALNETO", "", OemToAnsi(STR0007),PesqPict("SEL","EL_VALOR",16,mv_par06) })  //"Total Neto"
	AADD(aCpos,{ "EMISION"  , "", OemToAnsi(STR0008) })  //"Emitida"
        
	If cPaisLoc = "MEX" .and. lF088NP2
  		aCpos := ExecBlock ("F088NP2",.F.,.F.,aCpos)
	EndIf

	Private aRotina := MenuDef()
	
	lInverte:=.F.
	cMarcaTR := GetMark()
	
	If ( nOpcAuto > 0 )
		F088TEL("TRB","MARK","CANCELADA+PODE",aCpos,cMarcaTR,nOpcAuto,aCab,lMsg)
	Else	
		If cPaisLoc=="ARG"
			aAdd(aCores,{' Empty(CANCELADA) .and. Empty(TRB->PODE) .and. Empty(TRB->CHEQUE)'	, "BR_VERDE"   })
			Aadd(aCores,{' Empty(CANCELADA) .and. TRB->PODE == "C"  '							, "BR_PINK" })
			Aadd(aCores,{'!Empty(CANCELADA) .OR. !Empty(TRB->PODE) .OR.  TRB->CHEQUE=="U"  '	, "BR_VERMELHO"})
	    	Aadd(aCores,{' Empty(CANCELADA) .and. Empty(TRB->PODE) .and. TRB->CHEQUE=="L"  '	, "BR_AMARELO" })
	    	Aadd(aCores,{' Empty(CANCELADA) .and. Empty(TRB->PODE) .and. TRB->CHEQUE=="N"  '	, "BR_LARANJA" })
	  		MarkBrow("TRB","MARK","CANCELADA+PODE",aCpos,,cMarcaTR,"FA088MkAll('TRB','TRB->NUMERO')",.F.,,,"FA088CkCan('TRB',TRB->NUMERO)",,,,aCores)
		ElseIf cPaisLoc == "MEX"
     		Aadd(aCores,{' !Empty(CANCELADA) .OR. !Empty(TRB->PODE) '		, "BR_VERMELHO"	})
     		AAdd(aCores,{'  Empty(CANCELADA) .AND. Empty(TRB->PODE) .AND. Empty(TRB->FECTIMB) .AND. Empty(TRB->UUID)' , "BR_VERDE"   	})
     		AAdd(aCores,{' !Empty(TRB->FECTIMB) .AND. !Empty(TRB->UUID)' 	, 'BR_AZUL'		})		// Timbrado	|
  			MarkBrow("TRB","MARK","CANCELADA+PODE",aCpos,,cMarcaTR,,.F.,,,"FA088CKMX('TRB',TRB->NUMERO)",,,,aCores)
		Else
			MarkBrow("TRB","MARK","CANCELADA+PODE",aCpos,,cMarcaTR,,.F.)
		Endif
	ENDIF

	If(_oFINA0881 <> NIL)
		_oFINA0881:Delete()
		_oFINA0881 := NIL
	
	EndIf

EndIf
RETURN

/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ GeraTRB  ¦ Autor ¦ Bruno Sobieski        ¦ Data ¦ 12/07/98 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Genera el archivo de trabajo.                              ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ PAG0018                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
/*/

Static Function GeraTRB()
Local aRegs 	:= {}
Local cPode		:= ""
Local lQuery	:= .F.
Local cQuery	:= ""
Local cNomeArq	:= ""
Local cAliasSEL := ""
Local lFilCanc 	:= If( mv_par01==1,.T.,.F.)
Local lF088NP3 	:= ExistBlock("F088NP3")
Local nTB 		:= 0
Local nTR 		:= 0
Local nTRA		:= 0 
Local nI 		:= 0   
Local nComp		:= 0
Local nOrdSE1	:= (SE1->(indexord()))
Local aChaveTmp := {}
Local cRcboAnt
Local cForAnt
Local cLojaAnt 
Local cSerAnt
Local nRet


SE1->(DbSetOrder(2))

If(_oFINA0882 <> NIL)

	_oFINA0882:Delete()
	_oFINA0882 := NIL

EndIf

dbSelectArea("SEL")
aStruTRB := SEL->(DbStruct())
	
cQuery := "SELECT  "
		
For nI:=1 To Len(aStruTRB)
	cQuery += aStruTRB[nI][1]+","
Next nI

//Pegando a Chave 1 da tabela SEL para a chave da tabela temporaria
aChaveTmp := Strtokarr2( SEL->(IndexKey(1)), "+" , .F.)

//Criando o Objeto FwTemporaryTable
_oFINA0882 := FwTemporaryTable():New("TRB1")

//Setando a estrutura da tabela temporaria
_oFINA0882:SetFields(aStruTRB)

//Criando o indicie da tabela temporaria
_oFINA0882:AddIndex("1",aChaveTmp)

//Criando a Tabela temporaria
_oFINA0882:Create()

cQuery += " SEL.R_E_C_N_O_  "
cQuery += "  FROM "+	RetSqlName("SEL") + " SEL "
cQuery += "  WHERE SEL.EL_RECIBO BETWEEN '"+MV_PAR02+"' And '"+MV_PAR03+"' And SEL.EL_SERIE = '" +MV_PAR07+"'"
If !lFilCanc
	cQuery += "	  AND  SEL.EL_CANCEL <> 'T' " 
EndIf 
cQuery += "   AND  SEL.EL_FILIAL = '" + xFilial("SEL") + "'"
cQuery += "	  AND  SEL.EL_TIPODOC <> 'TJ' "
cQuery += "   AND  SEL.D_E_L_E_T_ <> '*' "
MsAguarde({|| SqlToTrb(cQuery, aStruTRB, 'TRB1' )},OemToAnsi(STR0043))
DbSelectArea("TRB1")
TRB1->(DbGoTop())
cAliasSEL := "TRB1"
ProcRegua(Reccount())
WHILE !TRB1->(EOF()) .And. (TRB1->EL_RECIBO >= mv_par02 .And. TRB1->EL_RECIBO <= Lower(mv_par03)) .And. AllTrim(TRB1->EL_SERIE) == AllTrim(mv_par07)
	nTB:=0
	nTR:=0
	nTRa:=0    
	nComp:=0
	//VldUltOp()
	IF   EL_TIPODOC <> "TJ" .And. &cCond
		cSerAnt   :=    EL_SERIE
		cRcboAnt  :=	EL_RECIBO
		cForAnt   :=	EL_CLIENTE
		cLojaAnt  :=	EL_LOJA
		cPode	  := ""
		TRB->(DbAppend())
		TRB->CLIENTE  :=EL_CLIENTE
		TRB->SUCURSAL :=EL_LOJA
		TRB->EMISION  :=EL_DTDIGIT
		TRB->SERIE    :=EL_SERIE
		TRB->NUMERO   :=EL_RECIBO
		TRB->CANCELADA:=IIF(EL_CANCEL,"S","")
		TRB->COBRADOR	:=EL_COBRAD
		TRB->CLIORIG 	:=EL_CLIORIG
		TRB->SUCORIG 	:=EL_LOJORIG
		TRB->NATUREZA	:=EL_NATUREZA
		If cPaisLoc = "MEX"
			TRB->FECTIMB 	:= EL_FECTIMB
			TRB->UUID		:= EL_UUID
			If lF088NP3
		 		ExecBlock ("F088NP3",.F.,.F.,"TRB")
			EndIf
		EndIf
		
		If GetMV("MV_DATAFIN") >= EL_DTDIGIT 
			cPode:= "N"
		Endif    
		aRegs := {}
		Do While EL_RECIBO==cRcboAnt .And. EL_SERIE == cSerAnt
			IncProc()
			If Subs(EL_TIPODOC,1,2)=="TB"
				If EL_TIPO $ MVRECANT+"/"+MV_CRNEG
					nComp+= If( mv_par06==1,EL_VLMOED1,xMoeda(EL_VALOR,Max(Val(EL_MOEDA),1),mv_par06,EL_DTDIGIT,nDecs+1))
				Else
					nTB+= If( mv_par06==1,EL_VLMOED1,xMoeda(EL_VALOR,Max(Val(EL_MOEDA),1),mv_par06,EL_DTDIGIT,nDecs+1))
				Endif
			ElseIf   Subs(EL_TIPODOC,1,2)$"RI|RG|RB|RS"
				nTR+= If( mv_par06==1,EL_VLMOED1,xMoeda(EL_VALOR,Max(Val(EL_MOEDA),1),mv_par06,EL_DTDIGIT,nDecs+1))
			Else
				
				//Controle de Conciliação Bancária
				aAdd(aRegs,{(cAliasSEL)->EL_PREFIXO,(cAliasSEL)->EL_NUMERO,(cAliasSEL)->EL_PARCELA,(cAliasSEL)->EL_TIPO,(cAliasSEL)->EL_CLIENTE,(cAliasSEL)->EL_LOJA,(cAliasSEL)->EL_BANCO,(cAliasSEL)->EL_AGENCIA,(cAliasSEL)->EL_CONTA})
				
				If cPode==""
					SE1->(DbSeek(xFilial("SE1")+(cAliasSEL)->EL_CLIENTE+(cAliasSEL)->EL_LOJA+(cAliasSEL)->EL_PREFIXO+(cAliasSEL)->EL_NUMERO+(cAliasSEL)->EL_PARCELA+(cAliasSEL)->EL_TIPO) )
					If SE1->(FOUND()).And.(IIf(Subs(EL_TIPODOC,1,2)=="RA",.F.,!SE1->E1_SITUACA$"0 ").OR.SE1->E1_SALDO <> SE1->E1_VALOR)
						If cPaisLoc<>"ARG"
							If SE1->E1_STATUS == "B" 
								cPode:="N"
							Else
								cPode:=""
							EndIf	
						Else
							If RTRIM(EL_TIPODOC) <> "CH"
								cPode:="N"
							Else
								nRet:=FA088CkSEF(EL_BCOCHQ,EL_AGECHQ,EL_CTACHQ,EL_PREFIXO,EL_NUMERO) //verifica se existe historico ou foi usado na OP
								If nRet == 0
									TRB->CHEQUE:="U"
									cPode:="N"
								Elseif nRet==2
									TRB->CHEQUE:="L"
								Else
									TRB->CHEQUE:="N"
								Endif
							Endif
						Endif
					Endif
				Endif
				If Subs((cAliasSEL)->EL_TIPODOC,1,2)=="RA"
					nTRa+=If( mv_par06==1,EL_VLMOED1,xMoeda(EL_VALOR,Max(Val(EL_MOEDA),1),mv_par06,EL_DTDIGIT,nDecs+1))
				Endif
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verificar se o documento foi ajustado por diferencia ³
			//³de cambio com data posterio a OP                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
			SIX->(DbSetOrder(1))
			If SIX->(DbSeek('SFR'))
				DbSelectArea('SFR')
				DbSetOrder(1)
				DbSeek(xFilial()+"1"+(cAliasSEL)->EL_CLIENTE+(cAliasSEL)->EL_LOJA+(cAliasSEL)->EL_PREFIXO+(cAliasSEL)->EL_NUMERO+(cAliasSEL)->EL_PARCELA+(cAliasSEL)->EL_TIPO+Dtos((cAliasSEL)->EL_DTDIGIT),.T.)
				If FR_FILIAL==xFilial() .And.	FR_CHAVOR==(cAliasSEL)->EL_CLIENTE+(cAliasSEL)->EL_LOJA+(cAliasSEL)->EL_PREFIXO+(cAliasSEL)->EL_NUMERO+(cAliasSEL)->EL_PARCELA+(cAliasSEL)->EL_TIPO.And.;
					SFR->FR_CARTEI=="1".And.(cAliasSEL)->EL_DTDIGIT <= SFR->FR_DATADI
					cPode	:=	'N'
				Endif			
				DbSelectArea(cAliasSEL)
			Endif                                      
			TRB1->(DbSkip())
		Enddo
		
		//Conciliação Bancária
		If cPaisLoc != "BRA" .AND. F472VldConc(aRegs)
			cPode := "C" //Conciliado		
		EndIf		
		
		TRB->PODE:=cPode
		TRB->TOTALBRUT:=Round(nTB,nDecs)
		TRB->TOTALRET :=Round(nTR,nDecs)
		TRB->TOTALRAS :=Round(nTRa,nDecs)
		TRB->TOTALNETO:=nTB-nTR-nComp+nTRa
	Else
		IncProc()
		TRB1->(DbSkip())
	Endif
EndDo
SE1->(Dbsetorder(nOrdSE1))

If(_oFINA0882 <> NIL)

	_oFINA0882:Delete()
	_oFINA0882 := NIL

EndIf
Return        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99


/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ RCBO019  ¦ Autor ¦ BRUNO SOBIESKI        ¦ Data ¦ 20.01.99 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ CANCELACION DE LA ORDEN DE RCBO                            ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ FINA088                                                    ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦  DATA    ¦ BOPS ¦                  ALTERACAO                          ¦¦¦
¦¦+----------+------+-----------------------------------------------------¦¦¦
¦¦¦19.05.99	 ¦Melhor¦Modificacion para impedir que sean cancelados recibos¦¦¦
¦¦¦        	 ¦      ¦con algun cheque que no esta en cartera.   			  ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Function fa088Cancel(cAlias,nReg,nOpcx,cControl,lMsg)
Local lOk := .T.           
Local lCfdi33 := SuperGetMv("MV_CFDI33",.F.,.F.)

Default lMsg := .F.
Default cControl := ""

If ExistBlock("FA088OK")
	lOk := ExecBlock("FA088OK",.F.,.F.)
Endif

If lOk
	If UsaSeqCor() 
		If !FinOkDiaCTB()
			lOk := .F.
		endif
	Endif
	
	If nOpcx == 3
		lBorrar := .F.
	Else
		lBorrar := .T.
	Endif
	
	If cPaisLoc == "MEX" .And. lCfdi33
		If !FA088AnuBor(lBorrar)	// Validar cancelacion o borrado; depende si el recibo está o no timbrado
			Return
		Endif
	Endif

	If lBorrar
		If(lMsg)

			Cancela(lBorrar,lMsg)
		
		Else
			If MsgYesNo(OemToAnsi(STR0054))
				Processa({||Cancela(lBorrar)})
			EndIf
		EndIf
	ElseIf lOk
		If(lMsg)

			Cancela(lBorrar,lMsg)

		Else
		
			Processa({||Cancela(lBorrar)})

		EndIf
	EndIf
EndIf

Return

//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

Static Function Cancela(lBorrar,lAutomato)
Local cAlias		:= ""
Local cKeyImp		:= ""
Local lDigita		:= If( mv_par04==1,.T.,.F.)
Local lAglutina		:= If( mv_par05==1,.T.,.F.)
Local cArquivo		:= ""
Local nHdlPrv		:= 0
Local nTotalLanc	:= 0
Local cLoteCom		:= ""
Local nLinha		:= 2
Local cPadrao		:= "576" 
Local lLanctOk		:= .F.
Local lLancPad		:= .F.
Local aFlagCTB		:= {}
Local lUsaFlag		:= SuperGetMV( "MV_CTBFLAG" , .T. /*lHelp*/, .F. /*cPadrao*/)
Local nOrdSE5		:= 0 //Usada para posicionar no indice E5_FILIAL+E5_PROCTRA
Local aTitRec		:= {}
Local aChaveCH		:= {}
Local nChaveCH		:= 0
Local cFilSEF		:= ""
Local cFilFRF		:= ""
Local cChaveCH		:= ""   
Local nRegSM0 		:= SM0->(RecNo())
Local nRegAnt		:= SM0->(RecNo())	
Local nColig		:=GetNewPar("MV_RMCOLIG",0)//integracao Protheus X TOP Argentina/Mexico
Local lMsgUnica		:= IsIntegTop()
Local lRet			:= .T.//so sera possivel cancelar o recibo se o RA nao estiver associado no Totvs Obras e projetos.
Local cFilLoop 		:=""
Local cChaveSE1 	:= ""
Local aAreaSE1		:= {}
Local lCfdi33		:= SuperGetMv("MV_CFDI33",.F.,.F.)
Local aAnulados		:= {}
Local aNoAnulados	:= {}
Local cMsg			:= ""

Private aRatAFT :={} //utilizado na integracao com o TOP
Private aBaixaSE5 := {}	//Atualizada pela função Sel070Baixa()

DEFAULT lAutomato := .F.

lBorrar := Iif(lBorrar==Nil,.F.,lBorrar)
nRegSM0 := SM0->(Recno())
SA1->(DbSetOrder(1))             

DbSelectArea("TRB")
DbGoTop()
ProcRegua(Reccount())

Do WHile !TRB->(EOF()) .and. lRet
BEGIN TRANSACTION
	
	IncProc()

	If(lAutomato)

		TRB->MARK := cMarcaTR

	EndIf

	If IsMArk("MARK",cMarcaTR,lInverte)
		If Fa088VldCa(TRB->NUMERO, , lBorrar)
			//+--------------------------------------------------------------------------------+
			//¦Chequeo que no se puedan cancelar recibos cuyos cheques no estan en Cartera     ¦
			//+--------------------------------------------------------------------------------+

			// Posiciona Cliente - Sergio Camurca
			SA1->(DbSeek(xFilial("SA1")+TRB->CLIENTE+TRB->SUCURSAL))
			/**/
			cFilLoop:=""
			While SM0->(!Eof()) .And. SM0->M0_CODIGO == cEmpAnt .And. lRet .And. alltrim(xFilial("SEL")) == PadR(SM0->M0_CODFIL,Len(Alltrim(xFilial("SEL"))))
			IF (PadR(cFilLoop,Len(Alltrim(xFilial("SEL")))) == PadR(SM0->M0_CODFIL,Len(Alltrim(xFilial("SEL"))))) .and. IIF(empty(PadR(SM0->M0_CODFIL,Len(Alltrim(xFilial("SEL"))))),!empty(cFilLoop),.T.)
				SM0->(DbSkip())
				Loop
			Endif   
			cFilLoop :=SM0->M0_CODFIL
		   	cFilAnt	:= FWGETCODFILIAL
		   	nRegAnt	:= SM0->(RecNo())	
			DbSelectArea("SEL")
			DbSetOrder(8)
			DbSeek(FwxFilial("SEL")+TRB->SERIE+TRB->NUMERO)
			Do While FwxFilial("SEL")==EL_FILIAL.AND.TRB->NUMERO==EL_RECIBO .AND. TRB->SERIE==EL_SERIE .And. lRet
		    	If nColig >0  .and. IntePMS() .And. SEL->EL_TIPODOC=="RA" .and. !lMsgUnica
					lRet:=FA088PMS()
				Endif
		    	If !(Subs(EL_TIPODOC,1,2) $ "RG|RI|RB|RS")
			    	
			    	SM0->(dbGoTo(nRegSM0))
					cFilAnt := SM0->M0_CODFIL
					F088AtuaSE1(TRB->SERIE,TRB->NUMERO,,,@cChaveSE1)       
					SM0->(dbGoTo(nRegAnt))
					cFilAnt := SM0->M0_CODFIL
				
				Endif
			
				If cPaisLoc == "COS"
					aAdd(aTitRec,SEL->(FwxFilial("SE1")+EL_PREFIXO+EL_NUMERO+EL_PARCELA+EL_TIPO))
				EndIf
				RecLock("SEL",.F.)
				Replace EL_CANCEL With .T.
				MsUnLock()
				If lRet
					If ExistBlock("FA088CAN")
						ExecBlock("FA088CAN",.F.,.F.)	
					EndIf
					IF !Empty(SEL->EL_COBRAD) .and. !(Alltrim(SEL->EL_TIPODOC) $"TB|RA")
						fa088Comis()
					EndIf
					If ALLTRIM(SEL->EL_TIPODOC) == "CH"
						Aadd(aChaveCH,{SEL->EL_BCOCHQ,SEL->EL_AGECHQ,SEL->EL_CTACHQ,SEL->EL_PREFIXO,SEL->EL_NUMERO})
					Endif
					SEL->(DbSkip())
				Endif
			EndDo
				F088DelSE5(TRB->SERIE,TRB->NUMERO)
				F088DelRet(aTitRec,TRB->SERIE,TRB->NUMERO)  // Borra todos los documentos relativos a Retenciones.
				F088DelNCC(TRB->SERIE,TRB->NUMERO)  // excluir as NCCs geradas a partir do recibo excluido
				If cPaisLoc == "MEX" .And. X3Usado("ED_OPERADT")
					FA088DelRA()	//Deleta os titulos RA gerados pelo processo de adiantamento
				EndIf
				
				// Após processo de manutenção na movimentação (SE5), atualizar a data da baixa do título.
				// Sel070Baixa() - Preenche a variavel aBaixaSE5 com as possiveis baixas do titulo atual
				aAreaSE1 := SE1->(GetArea())
				SE1->(dbSetOrder(1))
				If SE1->(dbSeek(cChaveSE1))
					SE1->(Sel070Baixa( "VL /V2 /BA /RA /CP /LJ /" + MV_CRNEG,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,,,E1_CLIENTE,E1_LOJA,,,,,,.T.))
					cChaveSE1 := ""
				EndIf
				// Se houver outras baixas mantem, no titulo, a data da última.
				If !Empty(aBaixaSE5)
					RecLock("SE1",.F.)
					E1_BAIXA := Atail(aBaixaSE5)[7]
					SE1->(MSUnLock())
					aBaixaSE5 := {}
				EndIf
				RestArea(aAreaSE1)
				
				DbSelectArea("TRB")
				RecLock("TRB",.f.)
				Replace MARK      With IIF(lInverte,cMarcaTR,"  ")
				Replace CANCELADA With "Si"
				MsUnLock() 
				SM0->(DbSkip())
		  	End
			//+--------------------------------------------------------------+
			//¦ Genera asiento contable.                                     ¦
			//+--------------------------------------------------------------+
			If lRet
			   SM0->(dbGoTo(nRegSM0))
				cFilAnt := SM0->M0_CODFIL 
	
				cPadrao := "576"
				lLancPad := VerPadrao(cPadrao)
				
				If lLancPad // .and. !__TTSInUse
				
					//+--------------------------------------------------------------+
					//¦ Posiciona numero do Lote para Lancamentos do Financeiro      ¦
					//+--------------------------------------------------------------+
					dbSelectArea("SX5")
					dbSeek(xFilial()+"09FIN")
					cLoteCom:=IIF(Found(),Trim(X5_DESCRI),"FIN")
					nHdlPrv := HeadProva( cLoteCom,;
					                      "FINA088",;
					                      Substr( cUsuario, 7, 6 ),;
					                      @cArquivo )
				
					If nHdlPrv <= 0
						Help(" ",1,"A100NOPROV")
					EndIf
				EndIf
			
				If nHdlPrv > 0 
					SEL->(DbSetOrder(8))
					SEL->(DbSeek(xFilial("SEL")+TRB->SERIE+TRB->NUMERO,.F.))
					Do while !SEL->(EOF()).And.SEL->EL_RECIBO==TRB->NUMERO .And. SEL->EL_SERIE == TRB->SERIE
						If UsaSeqCor()
							aDiario := {{"SEL",SEL->(recno()),cCodDiario,"EL_NODIA","EL_DIACTB"}}
						endif
					
						SA6->(DbsetOrder(1))
						SA6->(DbSeek(xFilial("SA6")+SEL->EL_BANCO+SEL->EL_AGENCIA+SEL->EL_CONTA,.F.))
						SE1->(DbsetOrder(2))
						SE1->(DbSeek(xFilial("SE1")+SEL->EL_CLIORIG+SEL->EL_LOJORIG+SEL->EL_PREFIXO+SEL->EL_NUMERO+SEL->EL_PARCELA+SEL->EL_TIPO,.F.))
						If SEL->EL_LA=="S"
							Do Case
								Case ( Alltrim(SEL->EL_TIPO) == Alltrim(GetSESnew("NCC")) )
									cAlias := "SF1"
								Case ( Alltrim(SEL->EL_TIPO) == Alltrim(GetSESnew("NDE")) )
									cAlias := "SF1"         
								Otherwise
									cAlias := "SF2"    
							EndCase
							cKeyImp := 	xFilial(cAlias)	+;
										SE1->E1_NUM		+;
										SE1->E1_PREFIXO	+;
										SE1->E1_CLIENTE	+;
										SE1->E1_LOJA			
							If ( cAlias == "SF1" )
								cKeyImp += SE1->E1_TIPO
							Endif
							Posicione(cAlias,1,cKeyImp,"F"+SubStr(cAlias,3,1)+"_VALIMP1")
							If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil
								aAdd( aFlagCTB, {"EL_LA", "C", "SEL", SEL->( Recno() ), 0, 0, 0} )
							Else
								RecLock("SEL",.F.)
								Replace EL_LA With "C"
								MsUnLock()
							Endif
			
							nTotalLanc := nTotalLanc + DetProva( 	nHdlPrv,;
												                    "576",;
											                    "FINA088",;
											                    cLoteCom,;
											                    nLinha,;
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
						SEL->(DbSkip())
					ENDDO
					IF cPaisLoc $ "PER|BOL"
						nOrderSE5:=SE5->(IndexOrd())
						SE5->(dBSetOrder(8))
						IF SE5->(DbSeek(xFilial("SE5")+TRB->NUMERO+TRB->SERIE))
							Do While (xFilial("SE5")==SE5->E5_FILIAL .And. TRB->NUMERO==SE5->E5_ORDREC .And. TRB->SERIE == SE5->E5_SERREC)
						   		If !(SE5->E5_TIPODOC $ "BA/JR/MT/OG/DC") .And. SE5->E5_TIPO!="CH"  
							  		nRecOldE5:=SE5->(Recno())  
							  		nProcITF:=SE5->E5_PROCTRA
							  		If !Empty(nProcITF)
							  			nOrdSE5 := SE5ProcInd()						  		
							  			SE5->(DbSetOrder(nOrdSE5))
							  			IF SE5->(DBSeek(xFilial("SE5")+nProcITF))
						   	 				While !SE5->(Eof()) .And. SE5->E5_PROCTRA == nProcITF
			                     				If FinProcITF( SE5->( Recno() ),2 )
					                	   			FinProcITF( SE5->( Recno() ),5,, .F.,{ nHdlPrv, "573", "", "FINA089", cLotecom } , @aFlagCTB )
				             					EndIf								
				              		 			SE5->(DBSkip())
				           		 			Enddo
				           		 		EndIf				        	  		      						   
				        	  			SE5->(dBSetOrder(8))
				        	  			SE5->(DbGoTo(nRecOldE5))
				        	  		EndIf
				           		ENDIF	  
				           		SE5->(DBSkip())
							ENDDO
						ENDIF 
						SE5->(DbSetOrder(nOrderSE5))
					ENDIF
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
			
					If !lLanctOk
						SEL->(DbSeek(xFilial("SEL")+TRB->SERIE+TRB->NUMERO))
						Do while TRB->NUMERO==SEL->EL_RECIBO .AND. TRB->SERIE==SEL->EL_SERIE .AND. SEL->(!EOF())
							RecLock("SEL",.F.)
			           		Replace SEL->EL_LA With "S"
							MsUnLock()
							SEL->(DbSkip())
						Enddo
					EndIf
				Endif
				If lBorrar
					F088NumPend(TRB->SERIE,TRB->NUMERO)
					dbSelectArea("SEL")
					DbSeek(xFilial("SEL")+TRB->SERIE+TRB->NUMERO)
					Do While xFilial("SEL")==SEL->EL_FILIAL .AND. TRB->NUMERO==SEL->EL_RECIBO .AND. TRB->SERIE==SEL->EL_SERIE
						RecLock("SEL",.F.)
						dbDelete()
						MsUnLock()
						SEL->(dbSkip())
					EndDo
					dbSelectArea("TRB")
					RecLock("TRB",.F.)			
					dbDelete()
					MsUnLock()
				EndIf
	      		/*
	      		Atualiza os arquivos de controle de cheques recebidos*/
	      		If !Empty(aChaveCH)
					cFilSEF := xFilial("SEF")
					
					For nChaveCH := 1 To Len(aChaveCH)
						If cPaisLoc <> 'BRA'
							cFilFRF := xFilial("FRF")
						 	/*
						 	apaga os registros do historico */
							If FRF->(dbSeek(cFilFRF + aChaveCH[nChaveCH,1] + aChaveCH[nChaveCH,2] + aChaveCH[nChaveCH,3] + aChaveCH[nChaveCH,4] + aChaveCH[nChaveCH,5]))
								While !FRF->(Eof()) .And. FRF->FRF_FILIAL == cFilFRF .And. FRF->FRF_BANCO == aChaveCH[nChaveCH,1]  .And. FRF->FRF_AGENCIA == aChaveCH[nChaveCH,2] ;
									.And. FRF->FRF_CONTA == aChaveCH[nChaveCH,3]  .And. FRF->FRF_PREFIX == aChaveCH[nChaveCH,4] .And. FRF->FRF_NUM == aChaveCH[nChaveCH,5]
								 	RecLock("FRF",.F.)
								 	FRF->(DbDelete())
								 	FRF->(MsUnLock())
									FRF->(dbSkip())
								EndDo
							Endif
						EndIf
						
					 	/*
					 	apaga o registro do cheque */
					 	cChaveCH := cFilSEF + aChaveCH[nChaveCH,1] + aChaveCH[nChaveCH,2] + aChaveCH[nChaveCH,3] + aChaveCH[nChaveCH,5]
		      			If SEF->(DbSeek(cChaveCH))
						 	RecLock("SEF",.F.)
						 	SEF->(DbDelete())
						 	SEF->(MsUnLock())
						 Endif
					Next
	      			aChaveCH := {} 
	      		Endif
	      		/**/
	      		If cPaisLoc $ "PER|BOL" 
		      		If !(lLancPad) .OR. nHdlPrv <= 0
						nOrderSE5:=SE5->(IndexOrd())
						SE5->(dBSetOrder(8))
						IF SE5->(DbSeek(xFilial("SE5")+TRB->NUMERO+TRB->SERIE))
							Do While (xFilial("SE5")==SE5->E5_FILIAL .And. TRB->NUMERO==SE5->E5_ORDREC .And. TRB->SERIE == SE5->E5_SERREC)
							   If !(SE5->E5_TIPODOC $ "BA/JR/MT/OG/DC") .And. SE5->E5_TIPO!="CH"  
								  nRecOldE5:=SE5->(Recno())
								  nProcITF:=SE5->E5_PROCTRA
								  If !Empty(nProcITF)
							  	 	 nOrdSE5 := SE5ProcInd()						  		
							  	  	SE5->(DbSetOrder(nOrdSE5))
								  	IF SE5->(DBSeek(xFilial("SE5")+nProcITF))
							     		While !SE5->(Eof()) .and. SE5->E5_PROCTRA == nProcITF
									     	If FinProcITF( SE5->( Recno() ),2 )
							                	FinProcITF( SE5->( Recno() ),5,, .F.)
						                 	EndIf								
					              			 SE5->(DBSkip())
					           		 	Enddo					           		 
					        	  	Endif      						   
					        	  	SE5->(dBSetOrder(8))
					        	  	SE5->(DbGoTo(nRecOldE5))
					        	  EndIf
					           EndIf	  
					           SE5->(DBSkip())
							ENDDO
						ENDIF
						SE5->(DbSetOrder(nOrderSE5))
						ENDIF
					EndIf
				EndIf

			If cPaisLoc == "MEX" .And. lCfdi33 .And. !lBorrar .And. lRet
				// Cancelación de CFDI con complemento de pago
				If FA088CFDIAnu()
					Aadd(aAnulados, TRB->SERIE+TRB->NUMERO)
				Else
					// Falló; forzar Rollback
					Aadd(aNoAnulados, TRB->SERIE+TRB->NUMERO)
					DisarmTransaction()

					// Rollback no funciona con tabla temporal ==> quitar marca de recibo cancelado
					DbSelectArea("TRB")
					RecLock("TRB",.F.)
						Replace CANCELADA With " "
					MsUnLock()

					Break
				Endif
			Endif
		Endif
	Endif

END TRANSACTION

DbSelectArea("TRB")
DbSkip()
EndDo

//DisarmTransaction()
MsUnlockAll()

DbSelectArea("SEL")
DbSetOrder(1)

If cPaisLoc == "MEX" .And. lCfdi33 .And. !lBorrar
	If Len(aAnulados) > 0
		cMsg := STR0110 + CRLF		// #Recibos anulados correctamente:#
		aEval( aAnulados , {|x| cMsg += x + CRLF})
	Endif

	If Len(aNoAnulados) > 0
		cMsg += STR0111 + CRLF		// #Recibos no anulados (verifique la causa y reintente):#
		aEval( aNoAnulados , {|x| cMsg += x + CRLF})
	Endif

	If !Empty(cMsg)
		MsgInfo( cMsg , STR0091 )	// #Complemento de Recepción de Pagos#
	Endif
Endif

Return

/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ xAtuaSE1 ¦ Autor ¦ BRUNO SOBIESKI        ¦ Data ¦ 20.01.99 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Actualizar los titulos del cuentas a Recibir.              ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦Uso       ¦ RCBO019                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Function f088AtuaSE1(cSerie,cRecibo,lUpdtDados,cParamParcela,cChaveSE1)
Local cAliasAnt		:= ALIAS()
Local nOrderAnt		:=IndexOrd()
Local nRecno		:=	Recno()
Local nRecAnt		:= 0   
Local cRecTmp		:= ""
Local cNumero		:= ""
Local cSerTmp		:= ""
Local cTitAnt		:= ""
Local cCliente		:= ""
Local aAreaSE1		:={}
Local nVlrSld		:= 0
Local nVlrBaiP		:= 0
Local nVlrDac		:= 0
Local lAtuSld		:= .F.
Local nRecSE5  		:=	0
Local nValorBaix	:=	0
Local aAreaAnt		:={}
Local cLstDesc		:= FN022LSTCB(2)	//Lista das situacoes de cobranca (Descontada)
Local oModelBxR		:= Nil
Local oFKA			:= Nil
Local lRet			:= .T.
Local cLog			:= ''
Local nSaldoAnt  	:= 0
Local nSaldo		:= 0
Local cChaveTit 	:= ""
Local cChaveFK7 	:= ""
Local lExistFJU 	:= FJU->(ColumnPos("FJU_RECPAI")) >0 .and. FindFunction("FinGrvEx")
Local cFilOrig		:= ""
Local nVA			:= 0

Default lUpdtDados		:= .T.
Default cParamParcela	:= ""
Default cChaveSE1		:= ""

// Posiciona Order - Sergio Camurca
SA1->(DbSetOrder(1))             

DbSelectArea("SE1")
DbSetOrder(1)

SE5->(dBSetOrder(7))
IF SE5->(DbSeek(xFilial("SE5")+SEL->EL_PREFIXO + SEL->EL_NUMERO + SEL->EL_PARCELA + SEL->EL_TIPO + SEL->EL_CLIORIG + SEL->EL_LOJORIG ))
	cFilOrig:= xFilial("SE1",SE5->E5_FILORIG)	
Else        
	cFilOrig:= xFilial("SE1")
Endif 

cChaveSE1 := cFilOrig+ SEL->EL_PREFIXO + PadR(SEL->EL_NUMERO,TamSX3("E1_NUM")[1]) + SEL->EL_PARCELA 

If Subs(SEL->EL_TIPODOC,1,2) == "TB"
	cChaveSE1 += SEL->EL_TIPO
Else
	cChaveSE1 += PadR(SEL->EL_TIPODOC,TamSX3("E1_TIPO")[1])
Endif

If DbSeek(cChaveSE1) 
	
	// Posiciona Cliente - Sergio Camurca
	SA1->(DbSeek(xFilial()+SE1->E1_CLIENTE+SE1->E1_LOJA))
	
	RecLock("SE1",.F.)
	If Subs(SEL->EL_TIPODOC,1,2)=="TB"
		cRecTmp	:=	SEL->EL_RECIBO
		cSerTmp :=  SEL->EL_SERIE
		cNumero := Padr(SE1->E1_NUM,TamSX3("EL_NUMERO")[1])
		SE5->(DbSetOrder(2))
		//Nos casos de baixas parciais pelo recibo gera registros com a mesma chave.
		//A diferenca estah no campo E5_ORDREC(numero do recibo)		
		If SE5->(DbSeek(xFilial("SE5")+IIF(SE1->E1_SITUACA $ cLstDesc,"V2","BA")+;        
							 SEL->EL_PREFIXO+SEL->EL_NUMERO+SEL->EL_PARCELA+SEL->EL_TIPO))
			While xFilial("SE5") == SE5->E5_FILIAL .And. SEL->EL_PREFIXO == SE5->E5_PREFIXO .And.;
				SEL->EL_NUMERO == SE5->E5_NUMERO .And. SEL->EL_PARCELA == SE5->E5_PARCELA .And.;  
				SEL->EL_TIPO == SE5->E5_TIPO .And. IIF(SE1->E1_SITUACA $ cLstDesc,SE5->E5_TIPODOC=="V2",SE5->E5_TIPODOC=="BA") .And.!SE5->(Eof())  
				If SE5->E5_ORDREC == cRecTmp .And. SE5->E5_SERREC== cSerTmp .And. nVlrBaiP == 0
					nVlrBaiP := Iif(cPaisLoc<>"BRA",IIf(Val(SE5->E5_MOEDA)<>1,SE5->E5_VALOR,SE5->E5_VLMOED2),SE5->E5_VALOR)
					nRecSE5	 :=	SE5->(Recno())   
				ElseIf SE5->E5_ORDREC == cRecTmp .And. SE5->E5_SERREC== cSerTmp .And. nVlrBaiP <> 0 .And. cPaisLoc=="MEX" .And. SE5->E5_MOTBX <> "DAC"
					nVlrBaiP := SE5->E5_VLMOED2
					nRecSE5	 :=	SE5->(Recno()) 
				ElseIf SE5->E5_MOTBX == "DAC" .And. Empty(SE5->E5_SITUACA) .And.;
					SEL->EL_CLIENTE+SEL->EL_LOJA == SE5->E5_CLIFOR+SE5->E5_LOJA
					nVlrDac	:= Iif(cPaisLoc<>"BRA",SE5->E5_VLMOED2,SE5->E5_VALOR)
        			aAreaSE1:=GetArea()     
					
        			If AllTrim( SE5->E5_TABORI ) == "FK1"
						aAreaAnt	:= GetArea()
						oModelBxR	:= FWLoadModel("FINM010") //Recarrega o Model de movimentos para pegar o campo do relacionamento (SE5->E5_IDORIG)
						oModelBxR:SetOperation( MODEL_OPERATION_UPDATE ) //Alteração
						oModelBxR:Activate()
						oModelBxR:SetValue( "MASTER", "E5_GRV", .T. ) //Habilita gravação SE5
						//E5_OPERACAO 1 = Altera E5_SITUACA da SE5 para 'C' e gera estorno na FK1
						oModelBxR:SetValue( "MASTER", "E5_OPERACAO", 1 )
						
						//Posiciona a FKA com base no IDORIG da SE5 posicionada
             			oFKA := oModelBxR:GetModel( "FKADETAIL" )
						oFKA:SeekLine( { {"FKA_IDORIG", SE5->E5_IDORIG } } )
						
						If oModelBxR:VldData()
					       oModelBxR:CommitData()
					       oModelBxR:DeActivate()
						Else
							lRet := .F.
							cLog := cValToChar(oModelBxR:GetErrorMessage()[MODEL_MSGERR_IDFIELDERR]) + ' - '
							cLog += cValToChar(oModelBxR:GetErrorMessage()[MODEL_MSGERR_ID]) + ' - '
							cLog += cValToChar(oModelBxR:GetErrorMessage()[MODEL_MSGERR_MESSAGE]) 
				    		
				    		Help( ,,"MF088ATUSE1",,cLog, 1, 0 )
						Endif
					EndIf
					RestArea(aAreaSE1)
				EndIf			
				SE5->(DbSkip())
		   EndDo
        EndIf

       SE5->(MsGoTo(nRecSE5))

		If lUpdtDados
			nSaldoAnt := E1_SALDO
			
			If lExistVa
				nVA	:= (FxLoadFK6("FK1",SE5->E5_IDORIG,"VA")[1,2])
			EndIf

			DbSelectArea("SE1")    

			nSaldo	:=  E1_SALDO + If(nVlrDac=E1_SALDO,0,nVlrDac) + If(nVlrBaiP=E1_SALDO .And. E1_STATUS == "B",0,xMoeda((nVlrBaiP), 1,SE1->E1_MOEDA,E1_BAIXA,4,1,SE5->E5_VALOR/SE5->E5_VLMOED2)) + xMoeda((SE5->E5_VLDESCO - SE5->E5_VLJUROS - SE5->E5_VLMULTA), 1,SE1->E1_MOEDA,E1_BAIXA,4,1,SE5->E5_VALOR/SE5->E5_VLMOED2)
			Replace E1_DESCONT		With (E1_DESCONT - xMoeda(SE5->E5_VLDESCO,1,E1_MOEDA,E1_BAIXA,4,1,SE5->E5_VALOR/SE5->E5_VLMOED2))
			Replace E1_VALLIQ		With 0
			Replace E1_JUROS		With (E1_JUROS   - xMoeda(SE5->E5_VLJUROS,1,E1_MOEDA,E1_BAIXA,4,1,SE5->E5_VALOR/SE5->E5_VLMOED2))
			Replace E1_MULTA		With (E1_MULTA   - xMoeda(SE5->E5_VLMULTA,1,E1_MOEDA,E1_BAIXA,4,1,SE5->E5_VALOR/SE5->E5_VLMOED2))
			Replace E1_SALDO		With nSaldo - nVA
			
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			*³A consistência acima sobre o saldo deixa de atualizá-lo quando³
			*³existem dois ou mais recebimentos no mesmo valor , pois o     ³
			*³saldo e o valor de recebimento podem acabar com o mesmo valor ³
			*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙÄÄÄÄÄÄ*/
			If E1_SALDO == nSaldoAnt .And. cPaisLoc $ "COS"
				Replace E1_SALDO With E1_SALDO + nVlrDac + nVlrBaiP + xMoeda((SE5->E5_VLDESCO - SE5->E5_VLJUROS - SE5->E5_VLMULTA - nVA),1,SE1->E1_MOEDA,E1_BAIXA,4,1,SE5->E5_VALOR/SE5->E5_VLMOED2)
			EndIf

			//Apenas para evitar saldos negativos
			If E1_SALDO < 0
				Replace E1_SALDO With 0
			EndIf

			Replace E1_STATUS	With If(SE1->E1_SALDO<=0,"B","A")
		EndIf

		nValorBaix	:=	nVlrDac + nVlrBaiP + xMoeda((SE5->E5_VLDESCO - SE5->E5_VLJUROS - SE5->E5_VLMULTA - nVA),1,SE1->E1_MOEDA,E1_BAIXA,4,1,SE5->E5_VALOR/SE5->E5_VLMOED2)	    
	    
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		*³Verifica se h  abatimentos para voltar a carteira			    	³
		*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		aAreaSE1:=GetArea()
		//Atualiza o status de viagem
		If (ALLTRIM(SE1->E1_ORIGEM) == "FINA677")
			FINATURES(SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA),.F.,SE1->E1_ORIGEM,"R")
		Endif

		dbSetOrder(1)

		If lUpdtDados
			cTitAnt := SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA
		Else
			cTitAnt := SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM+cParamParcela
		EndIf

		cCliente:= SE1->E1_CLIENTE+SE1->E1_LOJA
		nVlrSld := E1_VALOR - E1_SALDO

		If dbSeek(cTitAnt)
			While !SE1->(Eof()) .and. cTitAnt == SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA
 				If !SE1->E1_TIPO $ MVABATIM .Or. (SE1->E1_CLIENTE+SE1->E1_LOJA != cCliente)
					SE1->(dbSkip())
					Loop
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Retornar o valor do abatimento           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IF SE1->E1_VALOR == nVlrSld
					RecLock("SE1",.F.)
					Replace SE1->E1_SALDO With nVlrSld
					Replace SE1->E1_BAIXA With cTOd(Spac(08))
					MsUnLock()
					lAtuSld := .T.
				EndIf
				SE1->(dbSkip())
			Enddo
		Endif
		RestArea(aAreaSE1)
        If lAtuSld
			E1_SALDO += nVlrSld
        EndIf

		If lUpdtDados
			AtuSalDup(IIF(SE1->E1_TIPO$MVRECANT+"/"+MV_CRNEG,"-","+"),nValorBaix,SE1->E1_MOEDA,SE1->E1_TIPO,,SE1->E1_EMISSAO)
		EndIf

  		DbSelectArea("SE1")
		SEL->(DbSetOrder(2))
		SEL->(DbSeek(xFilial("SEL")+SE1->E1_PREFIXO+cNumero+SE1->E1_PARCELA+SE1->E1_TIPO+;
				SE1->E1_CLIENTE+SE1->E1_LOJA))
		While SEL->(!EOF()) .AND. SEL->EL_PREFIXO==SE1->E1_PREFIXO .AND. SEL->EL_NUMERO==cNumero;
				.AND. SEL->EL_PARCELA==SE1->E1_PARCELA .AND. SEL->EL_TIPO==SE1->E1_TIPO .AND.;
				SEL->EL_CLIENTE==SE1->E1_CLIENTE .AND. SEL->EL_LOJA==SE1->E1_LOJA
				If !SEL->EL_CANCEL .and. SEL->EL_RECIBO <> cRecTmp .and. SEL->EL_SERIE <> cSerTmp
					nRecAnt := SEL->(recno())
				EndIf
				SEL->(DbSkip())
		Enddo
		If	nRecAnt > 0 // Existe outra baixa
			SEL->(DbGoTo(nRecAnt))
			Replace E1_BAIXA  With SEL->EL_DTDIGIT
			Replace E1_RECIBO WITH SEL->EL_RECIBO 
			Replace E1_SERREC WITH SEL->EL_SERIE
		Else // Unica Baixa
			Replace E1_BAIXA  With CTOD("  /  /  ")
			Replace E1_RECIBO WITH space(LEN(SEL->EL_RECIBO))
			Replace E1_SERREC WITH space(LEN(SEL->EL_SERIE))
		EndIf
					
			
		//Atualiza saldo dos valores acessórios (FKD)
		If lExistFKD
			FAtuFKDBx(.T.)
		EndIf
		
	ElseIf lUpdtDados
      AtuSalDup(IIF(SE1->E1_TIPO$MVRECANT+"/"+MV_CRNEG,"+","-"),SE1->E1_VALOR,SE1->E1_MOEDA,SE1->E1_TIPO,(SE1->E1_VLCRUZ/SE1->E1_VALOR),SE1->E1_EMISSAO)
		SEA->(DbSetOrder(1))
		If SEA->(DbSeek(xFilial("SEA")+SE1->E1_NUMBOR+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO))
			aAreaAnt:=GetArea()
			DbSelectarea("SEA")
			RecLock("SEA",.F.)
			SEA->(DbDelete())
			MsUnLock()		
			RestArea(aAreaAnt)
		EndIf	
		If lExistFJU 
			FinGrvEx("R")
		Endif		
		SE1->(DbDelete())
		
	Endif
	MsUnLock()
	/*
	Atualiza o status do titulo no SERASA */
	If cPaisLoc == "BRA"
		cChaveTit := xFilial("SE1") + "|" +;
					SE1->E1_PREFIXO + "|" +;
					SE1->E1_NUM		+ "|" +;
					SE1->E1_PARCELA + "|" +;
					SE1->E1_TIPO	+ "|" +;
					SE1->E1_CLIENTE + "|" +;
					SE1->E1_LOJA
		cChaveFK7 := FINGRVFK7("SE1",cChaveTit)
		F770BxRen("3","",cChaveFK7)
	Endif	
Endif
DbSelectArea(cAliasAnt)
DbSetOrder(nOrderant)
DbGoTo(nRecno)
Return


/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ xDelSE5  ¦ Autor ¦ BRUNO SOBIESKI        ¦ Data ¦ 20.01.99 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Borrar los movimientos en SE5.                             ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
Uso       ¦ RCBO019                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/

// Substituido pelo assistente de conversao do AP5 IDE em 09/09/99 ==> Function xDelSE5
Function F088DelSE5(cSerie,cNumero)
Local aBaixaSE3 	:= {}
Local cAliasAnt	:=ALIAS()
Local nOrderAnt	:=IndexOrd()
Local oModelBxR	:= Nil
Local oFKA			:= Nil
Local lRet			:= .T.
Local cLog			:= ''
Local cProc       	:= ""
Local cProcAux    	:= ""
Local cSeq     := ""
Local lFina088 := FunName()=="FINA088"
Local cCondic := IIf(lFina088,""," (SE5->E5_SEQ == cSeq) ")

DbSelectArea("SE5")
SE5->(dBSetOrder(8)) //E5_FILIAL+E5_ORDREC+E5_SERREC

If SE5->(DbSeek(xFilial("SE5") + cNumero + cSerie))
	If !lFina088
	cSeq := SE5->E5_SEQ
End If
EndIf

Do While !SE5->(EOF()) .And. (xFilial("SE5")==SE5->E5_FILIAL.And.cNumero==SE5->E5_ORDREC .And. cSerie == SE5->E5_SERREC) .And. IIf(!Empty(cCondic),&cCondic,.T.)
	If SE5->E5_RECPAG <> 'R'
		SE5->(DbSkip())
	EndIf
	If !(E5_TIPODOC $ "BA/JR/MT/OG/DC") .And. E5_TIPO!="CH"
		AtuSalBco(E5_BANCO,E5_AGENCIA,E5_CONTA,E5_DATA,E5_VALOR,"-")
	Endif
	If E5_RECPAG=="R" .Or. (E5_RECPAG=="P" .And. E5_TIPODOC=="ES")
		aadd(aBaixaSE3,{ SE5->E5_MOTBX , SE5->E5_SEQ , SE5->(Recno()) })
		
		cProcAux := FINProcFKs( SE5->E5_IDORIG, "FK1" )
		If AllTrim( SE5->E5_TABORI ) == "FK1" .AND. SE5->E5_TIPODOC $ "BA|VL" .AND. cProc <> cProcAux
			cProc := cProcAux
			
			oModelBxR	:= FWLoadModel("FINM010") //Recarrega o Model de movimentos para pegar o campo do relacionamento (SE5->E5_IDORIG)
			oModelBxR:SetOperation( MODEL_OPERATION_UPDATE ) //Alteração
			oModelBxR:Activate()
			oModelBxR:SetValue( "MASTER", "E5_GRV", .T. ) //Habilita gravação SE5
			//E5_OPERACAO 1 = Altera E5_SITUACA da SE5 para 'C' e gera estorno na FK1
			oModelBxR:SetValue( "MASTER", "E5_OPERACAO", 1 )
			oModelBxR:SetValue( "MASTER", "HISTMOV", OemToAnsi( STR0082 ) + cNumero )
			
			//Posiciona a FKA com base no IDORIG da SE5 posicionada
			oFKA := oModelBxR:GetModel( "FKADETAIL" )
			oFKA:SeekLine( { {"FKA_IDORIG", SE5->E5_IDORIG } } )
			
			If oModelBxR:VldData()
		       oModelBxR:CommitData()
		       oModelBxR:DeActivate()
			Else
				lRet := .F.
				cLog := cValToChar(oModelBxR:GetErrorMessage()[MODEL_MSGERR_IDFIELDERR]) + ' - '
				cLog += cValToChar(oModelBxR:GetErrorMessage()[MODEL_MSGERR_ID]) + ' - '
				cLog += cValToChar(oModelBxR:GetErrorMessage()[MODEL_MSGERR_MESSAGE]) 
	    		
	    		Help( ,,"MF088DELSE5",,cLog, 1, 0 )
			Endif
		Else
			RecLock( "SE5", .F. )
			Replace E5_SITUACA WITH "C"
			SE5->( MsUnLock() )
		EndIf
	Endif
	
	SE5->(DbSkip())
	
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estorna Comissao                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Fa440DeleB(aBaixaSE3,.F.,.F.,"FINA087")
//

DbSelectArea(cAliasAnt)
DbSetOrder(nOrderant)

Return


/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ xDelNCC  ¦ Autor ¦ Guilherme/Leonardo    ¦ Data ¦ 27.07.01 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Borrar los movimientos en SE1 referente aos NCC gerados aut¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦+Uso       ¦ FINA088                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Function F088DelNCC(cSerie,cNumero,cVersao)
Local aArea := GetArea()
Local lExistFJU := FJU->(ColumnPos("FJU_RECPAI")) >0 .and. FindFunction("FinGrvEx")
//
DbSelectArea("SEL")
DbSetOrder(8)
DbSeek(xFilial("SEL")+cSerie+cNumero)
//
While !EOF() .AND. xFilial('SEL')+cSerie+cNumero == EL_FILIAL+EL_SERIE+EL_RECIBO
	If cVersao == Nil .Or. cVersao == EL_VERSAO
		DbSelectArea("SE1")
		DbSetOrder(2)
		SE1->(DbSeek(xFilial("SE1")+SEL->EL_CLIENTE+SEL->EL_LOJA+"REC"+SEL->EL_RECIBO))
		Do While !SE1->(Eof()) .and. ;
				SE1->E1_FILIAL+SE1->E1_CLIENTE+SE1->E1_LOJA+"REC"+SE1->E1_NUM = xFilial("SE1")+SEL->EL_CLIENTE+;
				SEL->EL_LOJA+"REC"+SEL->EL_RECIBO
			If (SE1->E1_TIPO $ MV_CRNEG+","+MVRECANT) .And. (Upper(AllTrim(SE1->E1_ORIGEM)) = "FINA087A" .Or.Upper(AllTrim(SE1->E1_ORIGEM)) = 'FINA840')
				If lExistFJU
					FingrvEx("R")
				EndIf
				SE1->(RecLock("SE1",.F.))
				SE1->(DbDelete())
				SE1->(MsUnLock())
			EndIf   
			SE1->(DbSkip())
		EndDo
	Endif
	DbSelectArea('SEL')
	dBsKIP()
EnddO
RestArea(aArea)

Return         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA088DelRAºAutor  ³Microsiga           º Data ³  26/06/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida se os titulos do tipo RA (processo de adiantamento) º±±
±±º          ³ foram compensados e caso não os exclui.                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFIN - Mexico                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FA088DelRA()
Local aArea		:= GetArea()
Local aAreaSE1	:= SE1->(GetArea())
Local aAreaSEL	:= SEL->(GetArea())
Local cAliasQry := GetNextAlias()
Local cQuery	:= ""

DbSelectArea("SEL")
DbSetOrder(8) //EL_FILIAL+EL_SERIE+EL_RECIBO+EL_TIPODOC+EL_PREFIXO+EL_NUMERO+EL_PARCELA+EL_TIPO
If DbSeek(xFilial("SEL")+TRB->SERIE+TRB->NUMERO)

	cQuery := "	SELECT SE1.R_E_C_N_O_ SE1_RECNO							   	"+CRLF
	cQuery += "		FROM " + RetSQLName("SE1") + " SE1					   	"+CRLF
	cQuery += "			INNER JOIN "+ RetSQLName("SED")+" SED ON		   	"+CRLF
	cQuery += "				SE1.E1_NATUREZ = SED.ED_CODIGO				   	"+CRLF
	cQuery += "		WHERE SE1.E1_FILIAL		= '" + XFilial("SE1") + "'	   	"+CRLF
	cQuery += "			AND SED.ED_FILIAL	= '" + XFilial("SED") + "'	   	"+CRLF
	cQuery += "			AND SE1.D_E_L_E_T_	= ''						   	"+CRLF
	cQuery += "			AND SED.D_E_L_E_T_	= ''						  	"+CRLF
	cQuery += "			AND SE1.E1_CLIENTE	= '" + SEL->EL_CLIENTE + "'	   	"+CRLF
	cQuery += "			AND SE1.E1_LOJA		= '" + SEL->EL_LOJA + "'		"+CRLF
	cQuery += "			AND SE1.E1_TIPO		= '" + Substr(MVRECANT,1,3) + "'"+CRLF //"RA" no Mexico
	cQuery += "			AND SE1.E1_RECIBO	= '" + SEL->EL_RECIBO + "'		"+CRLF
	cQuery += "			AND SE1.E1_ORIGEM	= 'FINA087A'					"+CRLF
	cQuery += "			AND SED.ED_OPERADT	= '1'							"+CRLF //Operacao de adiantamento igual a SIM

	cQuery := ChangeQuery(cQuery)

	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.T.,.T.)

	While (cAliasQry)->(!Eof())

		SE1->(DbGoTo((cAliasQry)->SE1_RECNO))
		RecLock("SE1",.F.)
		SE1->(DbDelete())
		SE1->(MsUnLock())

	(cAliasQry)->(DbSkip())
	EndDo

	(cAliasQry)->(DbCloseArea())

EndIf

RestArea(aAreaSEL)
RestArea(aAreaSE1)
RestArea(aArea)

Return Nil

/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ RCBO020  ¦ Autor ¦ BRUNO SOBIESKI        ¦ Data ¦ 12.05.99 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ CANCELACION DEL Recibo (Visualizacao)                      ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ FINA088                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Function fa088Visual(cAlias)        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99

Local cRecibo   
Local cSerie 
Local cCliOrig
Local cLojOrig
Local nZ := 0
Local aAux := {}
Local nA := 0

Private aHeader :={}
Private aCols :={}

If Empty(cAlias)
	nDecs    := MsDecimais(Val(SEL->EL_MOEDA))
	mv_par06 := Val(SEL->EL_MOEDA)
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
DbSeek("EK_VALOR")
Aadd(aHeader,{OemToAnsi(STR0022) ,"DETALLE"    ,"@!",15,0,".T.",X3_usado,"C","SEL"}) //"Tipo de Valor"
Aadd(aHeader,{OemToAnsi(STR0058) ,"EL_PREFIXO" ,"@!",3 ,0,".T.",X3_usado,"C","SEL"}) //"Prefixo"
Aadd(aHeader,{OemToAnsi(STR0023) ,"EL_SERIE"   ,"@!",3 ,0,".T.",X3_usado,"C","SEL"}) //"Serie"
Aadd(aHeader,{OemToAnsi(STR0024) ,"EL_NUMERO"  ,"@!",12,0,".T.",X3_usado,"C","SEL"}) //"Numero"
Aadd(aHeader,{OemToAnsi(STR0025) ,"EL_PARCELA" ,"@!",1 ,0,".T.",X3_usado,"C","SEL"}) //"Cuota"
Aadd(aHeader,{OemToAnsi(STR0026) ,"EL_TIPO"    ,"@!",3 ,0,".T.",X3_usado,"C","SEL"}) //"Tipo"
Aadd(aHeader,{OemToAnsi(STR0027+GetMv("MV_MOEDA"+Str(mv_par06,1))) ,"EL_VLMOED1" ,PesqPict("SEL","EL_VALOR",17,mv_par06),17 ,nDecs,".t.",X3_usado,"N","SEL"}) //"Valor "
Aadd(aHeader,{OemToAnsi(STR0028) ,"EL_DTDIGIT" ,""  , 8,0,".T.",X3_usado,"D","SEL"}) //"Emision"

aCols:={}
DbSelectArea("SEL")
DbSetOrder(8)
If ! Empty(cAlias)
	cCliente	:= TRB->CLIENTE
	cLoja		:= TRB->SUCURSAL   
	cSerie      := TRB->SERIE
	cRecibo		:= TRB->NUMERO 
	cCliOrig	:= TRB->CLIORIG
	cLojOrig	:= TRB->SUCORIG
	DbSeek(xFilial("SEL")+TRB->SERIE+TRB->NUMERO)
Else      
	cSerie      := SEL->EL_SERIE
	cRecibo		:= SEL->EL_RECIBO 
	cCliOrig	:= SEL->EL_CLIORIG
	cLojOrig	:= SEL->EL_LOJORIG
	DbSeek(xFilial("SEL")+SEL->EL_SERIE+SEL->EL_RECIBO )
Endif

cRecibo := SEL->EL_RECIBO  
cSerie  := SEL->EL_SERIE

nZ:=0
While xFilial("SEL")==EL_FILIAL .And. cRecibo==EL_RECIBO .And. cSerie == EL_SERIE
	nZ		:=nZ+1
	aAux	:={}
	Aadd(aAux,Space(20))
	For nA:=2  to Len(aHeader)
		Aadd(aAux,Criavar(aHeader[nA,2]))
	Next

	Aadd(aAux,.F.)
	Aadd(aCols,aAux)

	Do Case
		Case Subs(SEL->EL_TIPODOC,1,2)=="TB"
			aCols[nZ][1]:= OemToAnsi(STR0029)  // "Titulo Cobrado"
		Case Subs(SEL->EL_TIPODOC,1,2)=="RA"
			aCols[nZ][1]:= OemToAnsi(STR0030)	// "Rec.Anticipado"
		Case Subs(SEL->EL_TIPODOC,1,2)=="RG"
			aCols[nZ][1]:= OemToAnsi(STR0031)	// "Ret. Ganancias"
		CASE Subs(SEL->EL_TIPODOC,1,2) =="RV"
			aCols[nZ][1]:= OemToAnsi(STR0032)	// "Ret. I.V.A."
		Case Subs(SEL->EL_TIPODOC,1,2)=="RI"
			aCols[nZ][1]:= OemToAnsi(STR0033)	// "Ret.Ing.Brut."
		OtherWise
			aCols[nZ][1]:= OemToAnsi(STR0034)	// "Valor Recib."
	EndCase

	aCols[nZ][2]:=SEL->EL_PREFIXO  
	aCols[nZ][3]:=SEL->EL_SERIE
	aCols[nZ][4]:=SEL->EL_NUMERO
	aCols[nZ][5]:=SEL->EL_PARCELA
	aCols[nZ][6]:=SEL->EL_TIPO
	aCols[nZ][7]:=Round(If( mv_par06==1,EL_VLMOED1,xMoeda(EL_VALOR,Max(Val(EL_MOEDA),1),mv_par06,EL_DTDIGIT,nDecs+1)),nDecs)
	aCols[nZ][8]:=SEL->EL_DTDIGIT

	SEL->(DbSkip()	)
EndDo

oDialog := MSDialog():New(65, 0, 280, 600, OemToAnsi(STR0011),,,,,,,,,.t.,,,)
@  1,4  To 30,297
IW_MultiLine(33,4,105,297,.F.,.F.,,500)
@  7,6  Say OemToAnsi(STR0035) + cSerie + Iif(Empty(cSerie),' ',"-")+ cRecibo  SIZE 200,10  //"Detalles del Recibo Nro  "
@ 19,6  Say OemToAnsi(STR0036) + cCliOrig SIZE 80,10   //"Cliente : "
@ 19,64 Say OemToAnsi(STR0037) + cLojOrig SIZE 60,10   //"Sucursal :"
Activate Dialog oDialog CENTERED

If !Empty(cAlias)
	DbSelectArea("TRB")
EndIf	

Return


/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ RCBO021  ¦ Autor ¦ BRUNO SOBIESKI        ¦ Data ¦ 12.05.99 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ AxPesqui para cancelacion de Recibo.                       ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ FINA088                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Function fa088Buscar()        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("CCAMPO,CORD,AORD,NOPT1,")

cCampo := Space(TamSx3("EL_SERIE")[1]) + Space(TamSx3("EL_RECIBO")[1])
cOrd   := OemToAnsi(STR0002) // "Recibo"
aOrd   := {}
Aadd(aOrd,OemToAnsi(STR0002)) // "Recibo"
@ 5,5 TO 68,400 DIALOG oDlg TITLE OemToAnsi(STR0038) //"Buscar"

@ 1.6 ,002 COMBOBOX cOrd ITEMS aOrd SIZE 165,44 // ON CHANGE (nOpt1:=oCbx:nAt)  OF oDlg
@ 15  ,002 GET cCampo SIZE 165,10
@ 1.6 ,170 BMPBUTTON TYPE 1 ACTION Buscar(cCampo)
@ 14.6,170 BMPBUTTON TYPE 2 ACTION Salir()
ACTIVATE DIALOG oDlg CENTERED
RETURN

Static Function Buscar(cCampo)
DbSelectArea("TRB")
TRB->(DbSeek(cCampo,.T.))
Close(oDlg)
Return


Static Function Salir()
Close(oDlg)
Return

/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦FA088COMIS¦ Autor ¦ Paulo Augusto         ¦ Data ¦ 15.08.02 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Monta array para calcular a comissao do cobrador           ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ FINA088                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/

Function fa088Comis()
Local nPerc:=0         
Local aCpoSEX:={} 
Local aArea:=GetArea()
// Verifica comissao de cobrador
SEX->(DbSetorder(2))
If SEX->(DbSeek(xFilial("SEX")+SEL->EL_COBRAD+SEL->EL_RECIBO+SEL->EL_TIPODOC+SEL->EL_NUMERO+SEL->EL_SERIE))
	If SEX->EX_DATA <> cToD("  /  /  ")
		SAQ->(DbSetOrder(1))
		SAQ->(Dbseek(xFilial("SAQ")+SEL->EL_COBRAD))
		nPerc:=SAQ->AQ_COMIS
	 	//SE MUDAR ALGUMA POSICAO DO ARRAY ABAIXO, PRECISA CORRIGIR TB NOS FONTES FINA016/FINA87A/FINA088.	
	 	AADD(aCpoSEX,SEL->EL_COBRAD )  
		AADD(aCpoSEX,SEL->EL_SERIE )	 	
		AADD(aCpoSEX,SEL->EL_RECIBO )
		AADD(aCpoSEX,SEL->EL_DTDIGIT )
		AADD(aCpoSEX,SEL->EL_CLIORIG)
		AADD(aCpoSEX,SEL->EL_LOJORIG)
		AADD(aCpoSEX,SEL->EL_VALOR * (-1))
		AADD(aCpoSEX, nPerc)
		AADD(aCpoSEX,Val(SEL->EL_MOEDA))
		AADD(aCpoSEX,(SEL->EL_VALOR * (-1)) *(nPerc/100) )
		AADD(aCpoSEX,SEL->EL_TIPODOC )	
		AADD(aCpoSEX,SEL->EL_NUMERO)
		Fa016Calc(aCpoSEX)
	Else
		RecLock("SEX",.F.)
		SEX->(dbDelete())
		MsUnLock("SEX")
	EndIf
EndIf	
RestArea(aArea)
Return()		

Function F088NumPend(cSerie,cRecibo)
Local aArea:=GetArea() 
Local cRecComp, cSerComp

dbSelectArea("SEL")   
DbSetOrder(8)
DbSeek(xFilial("SEL")+cSerie+cRecibo)
If !Empty(SEL->EL_COBRAD)
	DbSelectArea("SAQ")
	DbSetOrder(1)
	If dbSeek(xFilial("SAQ")+SEL->EL_COBRAD) 
		cTipo:=AQ_TIPOREC   
		CSerComp:= cSerie
		cRecComp:= cRecibo
		DbSelectArea("SEY")
		DbSetOrder(1)
		If dbSeek(xFilial("SEY")+SEL->EL_COBRAD)
			While !EOF() .and. SEL->EL_COBRAD == SEY->EY_COBRAD 	
   			If  cTipo == SEY->EY_TIPOREC .and. cRecComp  >= SEY->EY_RECINI .and. cRecComp <= SEY->EY_RECFIN .and. cSerComp == SEY->EY_SERIE  
   		 		RecLock("SEY",.f.)
   		 		SEY->EY_RECPEND 	:=SEY->EY_RECPEND +1
   		 		If SEY->EY_STATUS == "2"
   		        	MsgStop(OemToAnsi(STR0055)+ SEY->EY_TALAO + OemToAnsi(STR0056) + SEY->EY_COBRAD + OemToAnsi(STR0057)) //"O talao numero : "###" do cobrador numero :"###"  estava encerrado e apartir deste momento sera reaberto "
   		        	SEY->EY_STATUS	:= "1" 	
   		 	   	EndIf
   		 	   	
   		 	   	MsUnlock()
   		 		Exit
   		 	EndIf	
     			DbSkip()
			Enddo
		EndIf
	EndIf
EndIf   
RestArea(aArea)
Return()




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINA088   ºAutor  ³Sabrina P. Soares   º Data ³  24/06/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclusao das retencoes associadas com o recebimento        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F088DelRet(aTitRec, cSerie, cNumero, cCliente, cFilialCl)
Local lEstorna := (GetNewPar("MV_DELRET","D") == "E" )
Local lCmpEst  := SFE->(ColumnPos("FE_NRETORI")) > 0 .And. SFE->(ColumnPos("FE_DTRETOR")) > 0
Local aAreaAux := {}
Local aRegSFE  := {}
Local cRecibo  := ""
Local dEmissao := CtoD('')
Local nI

Default cCliente := ""
Default cFilialCl := ""

Private acerts:= {}
cAliasAnt:=ALIAS()
nOrderAnt:=IndexOrd() 

If FunName() == "FINA846" .And. cPaisLoc == "ARG"
	SEL->(DbSelectArea("SEL"))
	SEL->(DbSetOrder(8)) //EL_FILIAL+EL_SERIE+EL_RECIBO+EL_TIPODOC+EL_PREFIXO+EL_NUMERO+EL_PARCELA+EL_TIPO
	SEL->(DbSeek(FwxFilial("SEL") + cSerie + cNumero))
	Do While FwxFilial("SEL") == SEL->EL_FILIAL .And. FJT->FJT_RECIBO == SEL->EL_RECIBO .And. FJT->FJT_SERIE == SEL->EL_SERIE
		If FJT->FJT_VERSAO == SEL->EL_VERSAO
			If (Subs(SEL->EL_TIPODOC, 1, 2) $ "RG|RI|RB|RS|RM")
				SFE->(DbSelectArea("SFE"))
				SFE->(DbSetOrder(6)) //FE_FILIAL+FE_RECIBO+FE_TIPO
				SFE->(DbSeek(xFilial("SFE")+Alltrim(cNumero)))
				Do While SFE->(!EOF())
					If xFilial("SFE") == SFE->FE_FILIAL .And. Alltrim(cNumero) == Alltrim(SFE->FE_RECIBO) .And. AllTrim(SFE->FE_CLIENTE) == AllTrim(cCliente) .And. AllTrim(SEL->EL_NUMERO) ==  AllTrim(SFE->FE_NROCERT) .And. AllTrim(SFE->FE_LOJCLI) == AllTrim(cFilialCl) .And. Alltrim(SEL->EL_SERIE) == Alltrim(SFE->FE_SERIE)
						// Genera un registro por retención.
						If Empty(SFE->FE_FORNECE) .And. Empty(SFE->FE_DTESTOR) .And. lEstorna .And. lCmpEst
							// Actualiza el registro de retención actual con los datos del entorno.
							SFE->(RecLock("SFE",.F.))
							Replace SFE->FE_DTESTOR With dDatabase
							MsUnLock()
							
							nRecReg :=SFE->(Recno())
							nValImp:= SFE->FE_VALIMP * (-1)
							nValBase:= SFE->FE_VALBASE * (-1)
							nValReten:= SFE->FE_RETENC * (-1)
							nValDeduc:= SFE->FE_DEDUC * (-1)
							nDtRetOrig := SFE->FE_EMISSAO
							nNroOrig := SFE->FE_NROCERT
							dDtEstor := dDatabase
							nRecInc := 0
							
							PmsCopyReg("SFE",nRecReg,{{"FE_EMISSAO",dDtEstor},{"FE_VALIMP",nValImp},{"FE_VALBASE",nValBase},{"FE_RETENC",nValReten},{"FE_DEDUC",nValDeduc},{"FE_DTRETOR",nDtRetOrig},{"FE_NRETORI",nNroOrig}},@nRecInc)
						ElseIf !lEstorna
							SFE->(RecLock("SFE",.F.))
							SFE->(DbDelete())
							SFE->(MsUnLock())
						EndIf
					EndIf
					SFE->(DbSkip())
				EndDo
			Endif
		Endif
		SEL->(DbSkip())
	EndDo
Else
	If SIX->(DbSeek('SFE6'))
	DbSelectArea("SFE")
	dBsetOrder(6)   // ordem por recibo
	DbSeek(xFilial("SFE")+Alltrim(cNumero))
	Do While (xFilial("SFE")==FE_FILIAL .And. Alltrim(cNumero)==Alltrim(FE_RECIBO))
	//-- Apaga títulos de Retenção gerados pelo configurador de impostos.
		If cPaisLoc == "COS"
			aAreaAux := {SE1->(GetArea()),SEL->(GetArea()),SFE->(GetArea()),GetArea()}
			If (nI := aScan(aTitRec,{|x| x == xFilial("SE1")+SFE->(FE_SERIE+FE_NFISCAL+FE_PARCELA+FE_TPTPAI) } )) > 0
				SE1->(DbSetOrder(1)) //--E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO

				//-- Se não encontrou o titulo principal em outro recibo, exclui a retenção
				If SE1->(MsSeek(aTitRec[nI])) .And. Empty(cRecibo)
					//-- Busca o título de Retenção e o deleta
					If SE1->(MsSeek(Left(aTitRec[nI],Len(aTitRec[nI])-Len(SEL->EL_TIPO))+SFE->FE_TPTIMP))
						RecLock("SE1" ,.F.,.T.)
						dbDelete()
						MsUnLock()
					EndIf
				EndIf
				aEval( aAreaAux, {|xArea| RestArea(xArea) })
			EndIf
			//Atualiza os documentos de retenção criados proporcionalmente pela baixa parcial-
			F088UpDcRetencao(cNumero,cSerie,SFE->FE_FILIAL,SFE->FE_SERIE,SFE->FE_NFISCAL,SFE->FE_PARCELA,SFE->FE_TPTIMP,FE_CLIENTE,SFE->FE_LOJCLI,SFE->FE_VALIMP,SFE->FE_TPTPAI)
		EndIf


		If (cPaisLoc $ "ARG|COS|PAR") .And. Empty(SFE->FE_FORNECE) .And. Empty(FE_DTESTOR) .And. lEstorna		// Gera um registro de estorno das retenções.
				// Atualiza o registro da retenção atual com a data do estorno		
			RecLock("SFE",.F.)
			Replace FE_DTESTOR With dDatabase
			MsUnLock()
				//If cPaisLoc == "ARG"
			If SFE->FE_TIPO == "G"
				cImp:="GANAN"
			ElseIf SFE->FE_TIPO == "B"
				cImp:="IB "
			ElseIf SFE->FE_TIPO == "I"
				cImp:="IVA"
			ElseIf SFE->FE_TIPO == "S"
				cImp:="SU "
			ElseIf SFE->FE_TIPO == "L"
				cImp:="SI "
			ElseIf SFE->FE_TIPO == "Z"
				cImp:="SIS"
			EndIf
				/*Else*/If cPaisLoc == "PER
				If SFE->FE_TIPO == "I"
					cImp:="IGV"	
				EndIf	
			ElseIf cPaisLoc == "COS"
				//cImp := SFE->FE_TPTIMP
			EndIf		
			nRecReg :=SFE->(Recno())
			nValImp:= SFE->FE_VALIMP * (-1)
			nValBase:= SFE->FE_VALBASE * (-1)		                   
			nValReten:= SFE->FE_RETENC * (-1)
			nValDeduc:= SFE->FE_DEDUC * (-1)
			nDtRetOrig := SFE->FE_EMISSAO
			nNroOrig := SFE->FE_NROCERT			
			dDtEstor := dDatabase
			nRecInc := 0               	
			PmsCopyReg("SFE",nRecReg,{{"FE_EMISSAO",dDtEstor},{"FE_VALIMP",nValImp},{"FE_VALBASE",nValBase},{"FE_RETENC",nValReten},{"FE_DEDUC",nValDeduc},{"FE_DTRETOR",nDtRetOrig},{"FE_NRETORI",nNroOrig}},@nRecInc)
		Elseif !lEstorna						  
			RecLock("SFE",.F.)
			DbDelete()
			MsUnLock()
		EndIf
		SFE->(DbSkip())			
	EndDo
EndIf
EndIf

DbSelectArea(cAliasAnt)
DbSetOrder(nOrderant)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Ana Paula N. Silva     ³ Data ³22/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados     ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Local lFA088BTN := ExistBlock("FA088BTN")
Local aRotina 
aRotina:= {	{ OemToAnsi(STR0010),'fa088Buscar',0 ,1,,.F.},; // "bUscar"
					{ OemToAnsi(STR0011),'fa088Visual',0 ,1},;  // "Visualizar"
					{ OemToAnsi(STR0053),'fa088Cancel',0 ,3},;  // "Analuar   "
					{ OemToAnsi(STR0012),'fa088Cancel',0 ,4},;  // "Borrar"
					{ OemToAnsi(STR0070),"FA088Leg",0,5,0,.F.}}	//"Legenda"		

If cPaisLoc == "MEX"
	AADD(aRotina, { OemToAnsi(STR0084),'fa088CFDI',0 ,3})
EndIf

If lFA088BTN
	aRotina := Execblock("FA088BTN",.F.,.F.,aRotina)
EndIF

						
Return(aRotina)
            

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F088TEL   ºAutor  ³Mauricio Pequim Jr  º Data ³  21/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta tela com a markbrowse para escolha dos recibos a se-  º±±
±±º          ³rem cancelados.                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Cancelamento de Recibos (Painel Financeiro apenas)         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function F088TEL(cAlias,cCpoMark,cCpo,aCampos,cMarca,nOpcAuto,aCab,lMsg)
                         
Local nOpca   := 0
Local aCores  := {}

Aadd(aCores, { 'Empty(CANCELADA) .and. Empty(TRB->PODE)', "BR_VERDE" } )//"Titulo Protestado"
Aadd(aCores, { '!Empty(CANCELADA) .OR. !Empty(TRB->PODE)', "BR_VERMELHO" } )// "Titulo em Carteira"

aSize := MSADVSIZE()

DEFINE MSDIALOG oDlg TITLE STR0009 From aSize[7],0 To aSize[6],aSize[5] OF oMainWnd PIXEL  //"Cancelamento do Recibo"
oDlg:lMaximized := .T.

(cALIAS)->(Dbgotop())

oMark:=MsSelect():New(cAlias,cCpoMark,cCpo,aCampos,,cMarca,{02,1,123,316},,,,,aCores)
oMark:oBrowse:lhasMark := .t.
oMark:oBrowse:lCanAllmark := .t.
oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT                                 •
oMark:oBrowse:REFRESH()	

If(Empty(aCab))

	ACTIVATE MSDIALOG oDlg  ON INIT (FaMyBar(oDlg,{|| nOpca := 1,oDlg:End()},{|| nOpcA := 0,oDlg:End()}))

	DbSelectArea("SEL")
	FinVisual("SEL",FinWindow,SE1->(Recno()))

	If nOpca == 1
		Fa088Cancel(cAlias,nOpcAuto)
	Endif
Else
	//Setando a Chave
	SEL->(DbSetOrder(1))
	//Posicionando a Tabela SEL 
	SEL->(DbSeek(xFilial("SEL")+aCab[Ascan(aCab,{|x|x[1]== "EL_RECIBO"})][2]+aCab[Ascan(aCab,{|x|x[1]== "EL_TIPODOC"})][2]+aCab[Ascan(aCab,{|x|x[1]== "EL_PREFIXO"})][2]+aCab[Ascan(aCab,{|x|x[1]== "EL_NUMERO"})][2]))
	
	Fa088Cancel(cAlias,SEL->(Recno()),nOpcAuto,,lMsg)

EndIf
Return




/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FinA088T   ³ Autor ³ Marcelo Celi Marques ³ Data ³ 27.03.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada semi-automatica utilizado pelo gestor financeiro   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA088                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FinA088T(aParam)

	cRotinaExec := "FINA088"
	ReCreateBrow("SEL",FinWindow)      	
	FinA088(aParam[1])
	ReCreateBrow("SEL",FinWindow)      	
	dbSelectArea("SEL")
	
	INCLUI := .F.
	ALTERA := .F.

Return .T.	

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Fa088VldCa  ³ Autor ³ Ana Paula Nasc. Silva³Data ³ 26.11.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ validação do cancelamento para verificar apuração(Peru)    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA088                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function Fa088VldCa(cNumero,lHelp,lBorrar)
Local aArea		:= GetArea()
Local aAreaSE1	:= SE1->(GetArea())
Local aAreaSEL	:= SEL->(GetArea())
Local cAliasQry := GetNextAlias()
Local aDatas	:= {}
Local aFiles	:= Iif(cPaisLoc=="PER",Array(ADIR("*.IG")),{})
Local cQuery	:= ""
Local lRet		:= .T.
Local nX		:= 0
Local lCfdi33 := SuperGetMv("MV_CFDI33",.F.,.F.)
Default lHelp	:=	.T.
Default lBorrar :=	.F.

If cPaisLoc=="PER"
	DbSelectArea("SFE") 
	DbSetOrder(6)   // / Pesquisa por recibo
	If	SFE->(dbSeek(xFilial("SFE")+ cNumero+ "P"))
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
				If Aviso(STR0059,STR0060+CHR(13)+CHR(10)+STR0061,{STR0062,STR0063}) == 2
					lRet	:=	.F.	
				Endif			
				Exit
			Endif
		Next	
	Endif

ElseIf cPaisLoc == "MEX" .And. X3Usado("ED_OPERADT")
	
	DbSelectArea("SEL")
	DbSetOrder(8) //EL_FILIAL+EL_SERIE+EL_RECIBO+EL_TIPODOC+EL_PREFIXO+EL_NUMERO+EL_PARCELA+EL_TIPO
	If DbSeek(xFilial("SEL")+FJT->(FJT_SERIE+FJT_RECIBO))
	
		cQuery := "	SELECT SE1.R_E_C_N_O_ SE1_RECNO							   	"+CRLF
		cQuery += "		FROM " + RetSQLName("SE1") + " SE1					   	"+CRLF
		cQuery += "			INNER JOIN "+ RetSQLName("SED")+" SED ON		   	"+CRLF
		cQuery += "				SE1.E1_NATUREZ = SED.ED_CODIGO				   	"+CRLF
		cQuery += "		WHERE SE1.E1_FILIAL		= '" + XFilial("SE1") + "'	   	"+CRLF
		cQuery += "			AND SED.ED_FILIAL	= '" + XFilial("SED") + "'	   	"+CRLF
		cQuery += "			AND SE1.D_E_L_E_T_	= ''						   	"+CRLF
		cQuery += "			AND SED.D_E_L_E_T_	= ''						  	"+CRLF
		cQuery += "			AND SE1.E1_CLIENTE	= '" + SEL->EL_CLIENTE + "'	   	"+CRLF
		cQuery += "			AND SE1.E1_LOJA		= '" + SEL->EL_LOJA + "'		"+CRLF
		cQuery += "			AND SE1.E1_TIPO		= '" + Substr(MVRECANT,1,3) + "'"+CRLF //"RA" no Mexico
		cQuery += "			AND SE1.E1_BAIXA	<> ''                           "+CRLF
		cQuery += "			AND SE1.E1_RECIBO	= '" + SEL->EL_RECIBO + "'		"+CRLF
		cQuery += "			AND SE1.E1_ORIGEM	= 'FINA087A'					"+CRLF
		cQuery += "			AND SED.ED_OPERADT	= '1'							"+CRLF //Operacao de adiantamento igual a SIM

		cQuery := ChangeQuery(cQuery)

		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.T.,.T.)

		If (cAliasQry)->(!Eof())
			lRet := .F.		

			Help(" ",1,"FA088VLDCOMP")
			
		EndIf

		(cAliasQry)->(DbCloseArea())

	EndIf

EndIf

If cPaisLoc == "MEX" .and. lRet .and. lCfdi33
	
	DbSelectArea("SEL")
	DbSetOrder(8) //EL_FILIAL+EL_SERIE+EL_RECIBO+EL_TIPODOC+EL_PREFIXO+EL_NUMERO+EL_PARCELA+EL_TIPO
	If DbSeek(xFilial("SEL")+TRB->SERIE+TRB->NUMERO)
		If !lBorrar .And. Empty(SEL->EL_UUID)
			lRet := .F.
			Help("",1,"PF088VLDUUID",, STR0107 ,1, 0 ) // #No puede anular recibo sin timbrar.#
			
		ElseIf lBorrar .And. !Empty(SEL->EL_UUID)
			lRet := .F.
			Help("",1,"PF088VLDUUID",, STR0108 ,1, 0 )// #No puede borrar recibo timbrado.#
			
		EndIf
	EndIf
	
EndIf

RestArea(aAreaSEL)
RestArea(aAreaSE1)
RestArea(aArea)

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SE5ProcIndºAutor  ³ Pedro Pereira Lima º Data ³  12/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna a posição onde esta o indice E5_FILIAL+E5_PROCTRA  º±±
±±º          ³ pois esses indices estão em desacordo no dicionario atual  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA088 - exclusão de cobranças diversas                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SE5ProcInd()
Local nOrdem := 0

DbSelectArea("SIX")
DbSetOrder(1)
DbSeek("SE5")
While SIX->INDICE == "SE5" .And. !SIX->(Eof())
	nOrdem++
	If SIX->ORDEM == "F" .Or. SIX->CHAVE $ "E5_PROCTRA" //Verifico se o indice posicionado contem o campo E5_PROCTRA
		Exit
	EndIf
	SIX->(DbSkip())
EndDo

Return nOrdem
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA088CkSEF  ºAutor ³ Wagner Montenegro º Data ³ 18/08/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Validação status do cheque p/Geração TRB cancel. recibo   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ Argentina                                                 ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION FA088CkSEF(cBcoCH,cAgeCH,cCtaCH,cPrxCH,cNumCH) 
Local aAreaSEF:=SEF->(GetArea())
Local nRet:=2
	SEF->(DbSetOrder(6))
	If SEF->(DbSeek(xFilial("SEF")+"R"+cBcoCH+cAgeCH+cCtaCH+Substr(cNumCH,1,TamSX3("EF_NUM")[1])+cPrxCH))
	   If SEF->EF_STATUS<>"00"
			If SEF->EF_STATUS<>"01"
			   nRet:=0
			Elseif SEF->EF_STATUS=="01" .and. FRF->(dbSeek(xFilial("FRF")+SEF->EF_BANCO+SEF->EF_AGENCIA+SEF->EF_CONTA+SEF->EF_PREFIXO+SEF->EF_NUM))
   	      nRet:=0
   	   Else
   	   	nRet:=1
			Endif
		Else
			If FRF->(dbSeek(xFilial("FRF")+SEF->EF_BANCO+SEF->EF_AGENCIA+SEF->EF_CONTA+SEF->EF_PREFIXO+SEF->EF_NUM))
				nRet:=0
			Else
				nRet:=2
			Endif
		Endif
   Endif

SEF->(RestArea(aAreaSEF))		
Return(nRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA088MkAll  ºAutor ³ Marcos Berto      º Data ³ 06/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Validação de seleção p/ cancelamento do recibo (ALL)      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ Argentina                                                 ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FA088MkAll(cAlias,cCampo)

While !(cAlias)->(Eof())

	FA088CkCan(cAlias,(cAlias)->&cCampo)
	(cAlias)->(dbSkip())	

EndDo 

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA088CkCan  ºAutor ³ Wagner Montenegro º Data ³ 18/08/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Validação de seleção no TRB p/ cancelamento do recibo     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ Argentina                                                 ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FA088CkCan(cAlias,cRecibo)
Local lRet:=.T. 
Local lMarca := NIL


If Empty((cAlias)->MARK) 
	If Empty((cAlias)->PODE) .and. Empty((cAlias)->CANCELADA)
	 	If (cAlias)->CHEQUE=="N" 
	  		If !IsInCallStack("FA088MkAll")
	  			Help(" ",1,"HELP",STR0064,STR0065,1,0)//"FA088 - CHEQUE EM CARTEIRA"//"Este recibo possui cheque em carteira no Controle de Cheques."
	  		EndIf
	  		lRet:=.F.
	   Elseif (cAlias)->CHEQUE=="U" 
	  		If !IsInCallStack("FA088MkAll")
	  			Help(" ",1,"HELP",STR0066,STR0067,1,0)//"FA088 - RECIBO LIQUIDADO"//"Este recibo não pode ser cancelado ou excluido."
	  		EndIf
	  		lRet:=.F.	   
	  	Endif
		If lRet
		   If (lMarca==NIL)
		   	lMarca := ((cAlias)->MARK== cMarcaTR)
		   Endif
		   TRB->MARK := If(lMarca,"",cMarcaTR)
		Endif
	Else
		If (cAlias)->PODE == "C"
			Help(" ",1,"HELP",STR0080,STR0081,1,0)//"FA088 - MOV. COMPENSADO"//"Este recibo possui mov. bancários compensados"	
		ElseIf !IsInCallStack("FA088MkAll")
			Help(" ",1,"HELP",STR0068,STR0069,1,0)//"FA088 - RECIBO LIQUIDADO"//"Este recibo não pode ser cancelado ou excluido."
		EndIf
		lRet:=.F.
	Endif
Else
   (cAlias)->MARK := ""
Endif	

Return(lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FA088Leg³ Autor ³Wagner Montenegro        ³ Data ³18.08.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Exibe uma janela contendo a legenda                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FA088Leg()

Local aCores     := {}
aAdd(aCores,{"BR_VERDE"		,STR0071}) //"Disponivel"
aAdd(aCores,{"BR_VERMELHO"	,STR0072}) //"Indisponivel"
If cPaisLoc=="ARG"
	aAdd(aCores,{"BR_LARANJA"	,STR0073}) //"Possui Cheque em Carteira"
	aAdd(aCores,{"BR_AMARELO"	,STR0074}) //"Pendente de Cancelamento"
	aAdd(aCores,{"BR_PINK"		,STR0079}) //"Pendente de Cancelamento"
ElseIf cPaisLoc=="MEX"
	aAdd(aCores,{"BR_AZUL"	,STR0083}) //"Timbrado"
Endif
BrwLegenda(cCadastro,STR0075,aCores) //Legenda//"Status para Cancelamento"

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FA088PMS   ³ Autor ³Jandir Deodato        ³ Data ³04/09/12   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Valida se o recibo está apropriado no Totvs Obras e Projetos ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FA088PMS()
Local aArea
Local aAreaSE1
Local aAreaAFT
Local cAliasTMP
Local lRet:=.T.
aArea:=GetArea()
dbSelectArea("SE1")
aAreaSE1:=SE1->(GetArea())
SE1->(dbSetOrder(1))//FILIAL+PREFIXO+NUM+PARCELA+TIPO
dbSelectArea("AFT")
aAreaAFT:=AFT->(GetArea())
AFT->(dbSetOrder(2))//FILIAL+PREFIXO+NUM+PARCELA+TIPO+CLIENTE+LOJA+PROJETO+REVISAO+TAREFA
cAliasTMP:=GetNextAlias()
If SE1->(dbSeek(xFilial("SE1")+SEL->EL_PREFIXO+SEL->EL_NUMERO+SEL->EL_PARCELA+SEL->EL_TIPO))
	If AFT->(dbSeek(xFilial("SE2")+SEL->EL_PREFIXO+SEL->EL_NUMERO+SEL->EL_PARCELA+SEL->EL_TIPO+SEL->EL_CLIENTE+SEL->EL_LOJA))
		cQuery:="SELECT AFT_VIAINT FROM " +RetSqlName("AFT")
		cQuery+=" WHERE AFT_FILIAL = '"+xFilial("AFT") + "' AND AFT_PREFIX ='"+SEL->EL_PREFIXO+"' AND AFT_NUM ='"+SEL->EL_NUMERO+"'"
		cQuery+=" AND AFT_PARCEL='"+SEL->EL_PARCELA+"' AND AFT_TIPO='"+SEL->EL_TIPO+"' AND AFT_CLIENT='"+SEL->EL_CLIENTE+"'"
		cQuery+=" AND AFT_LOJA='"+SEL->EL_LOJA+"' AND D_E_L_E_T_ =' ' "
		cQuery:=ChangeQuery(cQuery)
		If Select(cAliasTMP)>0
			(cAliasTMP)->(dbCloseArea())
		EndIf
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasTMP, .T., .T.)
		(cAliasTMP)->(dbGoTop())
		While (cAliasTMP)->(!EOF()) .and. lRet
			If (cAliasTMP)->AFT_VIAINT=='S'
				lRet:=.F.
				Help( " ", 1, "PMSXTOP",, OemToAnsi(STR0076)+" "+"("+SEL->EL_TIPO+")"+" "+rTrim(SEL->EL_NUMERO)+" " +OemToAnsi(STR0077)+CRLF+OemToAnsi(STR0078), 1, 0 )//O Título + "vinculado a este recibo esta apropriado  no Totvs Obras e Projetos." +"Desfaça a apropriação no TOP antes de cancelar o recibo"
			Endif
			(cAliasTMP)->(dbSkip())
		EndDo
		(cAliasTMP)->(dbCloseArea())
		If lRet
			PMSWriteRC(2,"SE1")//extorno
			PMSWriteRC(3,"SE1")//exclusao
		Endif
	Endif
Endif
RestArea(aAreaAFT)
RestArea(aAreaSE1)
RestArea(aArea)
Return lREt

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FA088PMS   ³ Autor ³Daniel Mendes        ³ Data ³08/05/14    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Valida os documentos de retencao gerados proporcionalmente   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Uso exclusivo da Costa Rica que gera retencao na baixa       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function F088UpDcRetencao(cTrbNumero,cTrbSerieD,cFilialRet,cPrefixRet,cNumeroRet,cParcelRet,cTipoDocRet,cClientRet,cLojCliRet,cVlrDocRet,cTipPaiRet)
Local aAreaAuxTb := {}
Local cParAuxDoc := ""
local cTitAuxPai := ""
Local cAliasAnt  := ""
Local lAchouDcto := .F.
Local lVlrDctoIg := .F.
Local nOrdemSEL  := 0

	If cTipoDocRet$MVABATIM .And. cPaisLoc $ "COS"
		aAreaAux   := {SE1->(GetArea()),SEL->(GetArea()),GetArea()}
		cParAuxDoc := cParcelRet
		cAliasAnt  := Alias()
		SE1->(DbSetOrder(1))

		If SE1->(DbSeek(xFilial("SE1")+cPrefixRet+cNumeroRet+cParcelRet+cTipoDocRet+cClientRet+cLojCliRet))
			cTitAuxPai := SE1->E1_TITPAI
			lVlrDctoIg := SE1->E1_VALOR == cVlrDocRet

			//Faz a busca pelo documento que originou a retenção, a parcela pode ser diferente, portanto é feita uma busca até encontrar o mesmo
			If !SE1->(DbSeek(xFilial("SE1")+cPrefixRet+cNumeroRet+cParcelRet+cTipPaiRet+cClientRet+cLojCliRet))
				While !Empty(AllTrim(cParAuxDoc)) .And. !lAchouDcto
					If AllTrim(cParAuxDoc) == "1"//Parcela anterior é vazia
						cParAuxDoc := Space(Len(SE1->E1_PARCELA))
					Else
						cParAuxDoc := Chr(Asc(cParAuxDoc) - 1)
					EndIf
					If SE1->(DbSeek(xFilial("SE1")+cPrefixRet+cNumeroRet+cParAuxDoc+cTipPaiRet+cClientRet+cLojCliRet))
						If AllTrim(SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA) == AllTrim(cTitAuxPai)
							nOrdemSEL := SEL->(IndexOrd())
							SEL->(DbSetOrder(2))
							If SEL->(DbSeek(xFilial("SEL")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA))
								lAchouDcto := .T.
								F088AtuaSE1(cTrbSerieD,cTrbNumero,.F.,cParcelRet)
							EndIf
							SEL->(DbSetOrder(nOrdemSEL))
						EndIf
					EndIf
				EndDo
			EndIf

			//Apaga o documento de retenção encontrado, caso o documento original também seja encontrado
			If lAchouDcto .And. lVlrDctoIg
				SE1->(DbSeek(xFilial("SE1")+cPrefixRet+cNumeroRet+cParcelRet+cTipoDocRet+cClientRet+cLojCliRet))
				RecLock("SE1",.F.)
				Replace SE1->E1_BAIXA  With Ctod("  /  /  ")
				Replace SE1->E1_RECIBO With Space(Len(SE1->E1_RECIBO))
				Replace SE1->E1_SERREC With Space(Len(SE1->E1_SERREC))
				Replace SE1->E1_SALDO  With cVlrDocRet
				SE1->(DbDelete())
				SE1->(MsUnLock())
			EndIf
		EndIf

		aEval(aAreaAuxTb,{|xArea| RestArea(xArea)})
		dbSelectArea(cAliasAnt)
	EndIf
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fa088CFDI  ³ Autor ³Alfredo Medrano       ³ Data ³08/11/2017 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Timbrado CFDI para Recibos de Cobro                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias: Alias Actual Utilizado tabla Temporal, nReg, nOpcx  ³±±
±±³          ³ nReg : Número de Registro                                   ³±±
±±³          ³ nOpcx: opcion del MenuDef                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Fina088                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function fa088CFDI(cAlias,nReg,nOpcx)

Local 		cSaltoL:= Chr(10)+ Chr(13)
Local 		cCod	:= ""
Local 		cMSg 	:= ""
Local 		aRegPro:= {}
Local 		nCon 	:= 0
Local 		nMark 	:= 0
Local		oMark   := GetMarkBrow()
private 	nContT	:= 0
private 	nRegT	:= 0
Private 	aRegTim:= {}


If cPaisLoc == "MEX" .and. nOpcx == 6

	SEL->(DbSelectArea("SEL"))
	SEL->(DbSetOrder(8))	//EL_FILIAL+EL_SERIE+EL_RECIBO+EL_TIPODOC+EL_PREFIXO+EL_NUMERO+EL_PARCELA+EL_TIPO
	TRB->(DbSelectArea("TRB"))
	TRB->(DbGoTop())
	cCod:= PADR( "RA",TamSx3("EL_TIPODOC")[1]," ")
	While TRB->(!EOF())

		If IsMArk("MARK",cMarcaTR,lInverte)

			If !Empty(TRB->CANCELADA) .Or. !Empty(TRB->PODE) .Or. !Empty(TRB->UUID)
				MsgAlert( STR0109 , STR0091 ) // #Solo recibos disponibles pueden ser timbrados.# #Complemento de Recepción de Pagos#
				Return
			Endif

			nMark++
			If SEL->(Dbseek(xfilial("SEL")+TRB->SERIE+TRB->NUMERO+cCod)) // verifica Recibos tipo RA
				cMSg := iif(nCon == 0, cSaltoL, "") + cMSg + TRB->NUMERO + ", "
				nCon++
			Else
				AADD(aRegPro, {TRB->NUMERO,TRB->SERIE})
			EndIf

		EndIf

		TRB->(DbSkip())
		DbSelectArea("TRB")

	EndDo

	SEL->(DbCloseArea())

	If nMark > 0

		If MSGYESNO( STR0090 , STR0091  ) //"¿Desea realizar el Complemento de Recepción de Pago?"//"Complemento de Recepción de Pagos"
			IIf(!Empty(cMSg),MSGALERT(STR0094 + substr(cMSg,1,Len(cMSg)-2) + cSaltoL + STR0095, STR0083 ),)//"Los Recibos de Anticipo(RA): " // "no serán timbrados" //"Timbrado"
			Processa( {|lEnd| fa088Timb(aRegPro)},STR0092 ,STR0093 , .T. )//"Aguarde..."//"Procesando."
			MSGINFO( alltrim(str(nContT)) + space(1) + STR0088	+ space(1) +  Alltrim(str(nRegT)), STR0089 ) //"Recibos Timbrados de " //"Doctos. Timbrados"
			oMark:oBrowse:Refresh()
		EndIf

	Else

		MSGALERT(STR0096 , STR0083)//"No hay Recibos seleccionados"//"Timbrado"

	EndIf


EndIf

Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fa088Timb  ³ Autor ³Alfredo Medrano       ³ Data ³08/11/2017 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Timbrado CFDI para Recibos de Cobro                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³  aRegPro : array con Recibos diferentes a RA                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Fina088                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static Function fa088Timb (aRegPro)
Local 		aArea	:= GetArea()
Local nI 	:= 0
Local nReg:= 0

nReg := Len(aRegPro)
ProcRegua(nReg)

For nI := 1 to  nReg

	IncProc(STR0097+aRegPro[nI][1])//"Timbrando Recibo: "
	FISA815(aRegPro[nI][1],aRegPro[nI][2]) //función de XML y timbrado

Next
TRB->(DbSelectArea("TRB"))
TRB->(DbSetOrder(1))//"SERIE+NUMERO"
SEL->(DbselectArea('SEL'))
SEL->(DbSetOrder(8))	//EL_FILIAL+EL_SERIE+EL_RECIBO+EL_TIPODOC+EL_PREFIXO+EL_NUMERO+EL_PARCELA+EL_TIPO
nRegT := Len(aRegTim) // array que contiene los recibos timbrados y no timbrados
For nI := 1 to  nRegT

	If aRegTim[nI][3]

		If SEL->(Dbseek(xfilial("SEL")+aRegTim[nI][2]+aRegTim[nI][1]))
			If TRB->(Dbseek(aRegTim[nI][2]+aRegTim[nI][1]))
				RecLock("TRB",.f.)
				TRB->FECTIMB 	:= SEL->EL_FECTIMB
				TRB->UUID 		:= SEL->EL_UUID
				TRB->MARK		:= "  "
				MsUnLock()
			EndIf
		Endif
		nContT++
	Endif

Next
SEL->(DbCloseArea())
aRegTim := {}
RestArea(aArea)
return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FA088CKMX  ³ Autor ³Alfredo Medrano       ³ Data ³08/11/2017 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³valida la seleccion de Recibos timbrados y borrados          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias: Alias Actual Utilizado tabla Temporal, nReg, nOpcx  ³±±
±±³          ³ cRecibo : Número de Recibo                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Fina088                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FA088CKMX(cAlias,cRecibo)
Local lRet	:= .T.
Local lMarca := NIL

If Empty((cAlias)->MARK)

	If !Empty((cAlias)->PODE) .OR. !Empty((cAlias)->CANCELADA)
	  		MSGINFO(STR0085 + space(1) +  STR0086 , STR0002  )//"El Recibo no se puede seleccionar, "//"está anulado"//"Recibo"
	  		lRet:=.F.
	Endif

	If lRet
		If (lMarca==NIL)
		 	lMarca := ((cAlias)->MARK== cMarcaTR)
		Endif
		TRB->MARK := If(lMarca,"",cMarcaTR)
	Endif

Else

   (cAlias)->MARK := ""

Endif

Return(lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FA088AnuBor³ Autor ³A Rodriguez           ³ Data ³20/02/2018 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Valida anulación/borrado de recibos                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lBorrar: .F. = Anular, .T. = Borrar   					   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³FA088Cancel                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FA088AnuBor(lBorrar)

Local aAreaTrb	:= TRB->(GetArea())
Local cMsg		:= ""
Local cMsj		:= ""
Local lRet		:= .T.

TRB->(DbSelectArea("TRB"))
TRB->(DbGoTop())

While TRB->(!EOF())
	If IsMArk("MARK",cMarcaTR,lInverte)
		If !lBorrar
			// Anular; El recibo debe estar timbrado (azul)
			If !Empty(TRB->CANCELADA) .Or. !Empty(TRB->PODE) .Or. Empty(TRB->UUID)
				cMsg += IIf( Empty(cMsg), "", ", " + CRLF ) + TRB->SERIE + TRB->NUMERO + STR0116
			Else
				FA088ChkCFDI( TRB->SERIE , TRB->NUMERO , @cMsj )
			Endif
		Else
			// Borrar; el recibo debe estar disponible (verde)
			If !Empty(TRB->CANCELADA) .Or. !Empty(TRB->PODE) .Or. !Empty(TRB->UUID)
				cMsg += IIf( Empty(cMsg), "", ", " + CRLF ) + TRB->SERIE + TRB->NUMERO
			Endif
		Endif
	EndIf

	TRB->(DbSkip())
EndDo

TRB->(RestArea(aAreaTrb))

If Len(cMsg + cMsj) > 0

	If !lBorrar
		If !Empty(cMsg)
			cMsg := STR0103 + STR0104 + CRLF + cMsg // #El recibo seleccionado no puede ser# #anulado.# ... #Los siguientes recibos no pueden ser# #anulados:#
		Endif
		cMsg += CRLF + cMsj
		MsgAlert( cMsg + CRLF + STR0101, STR0102 ) // ... #Solo es posible anular recibos Timbrados# #Anular recibos#
	Else
		cMsg := STR0103 + STR0105 + CRLF + cMsg // #El recibo seleccionado no puede ser# #borrado.# ... #Los siguientes recibos no pueden ser# #borrados:#
		MsgAlert( cMsg , STR0106 ) // #Borrar recibos#
	EndIf

	lRet := .F.
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función  ³FA088ChkCFDI³ Autor ³ A. Rodriguez         ³ Data ³ 22/02/18 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripción³ Valida archivo XML del CFDI.						      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ FA088CkCFDI( cFile , cRecibo )                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ CFDiRecPag                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FA088ChkCFDI( cSerie, cNumero , cMsj )
Local cDir		:= &(SuperGetmv( "MV_CFDRECP" , .F. , "GetSrvProfString('startpath','')+'\cfd\recPagos\'" ))
Local cFile		:= cDir + "ReciboPago" + Alltrim(cSerie) + Alltrim(cNumero)  + ".xml"
Local cFolio	:= Strtran( cSerie + cNumero, Space(2), Space(1))
Local nHandle	:= 0
Local aInfoFile	:= {}
Local nSize		:= 0
Local nRegs		:= 0
Local nFor		:= 0
Local cBuffer	:= ""
Local cLine		:= ""
Local cString	:= ""
Local lRet		:= .T.

Begin Sequence
	// Validar existencia del CFDI (XML)
	If !File(cFile)
		cMsj += IIf( Empty(cMsj), "", CRLF ) + cSerie + cNumero + STR0112 // # Archivo XML (CFDI) no encontrado.#
		lRet := .F.
		Break
	EndIf

   	nHandle := fOpen(cFile)

	If nHandle <= 0
		cMsj += IIf( Empty(cMsj), "", CRLF ) + cSerie + cNumero + STR0113 // # No fue posible abrir el archivo XML (CFDI).#
		lRet := .F.
		Break
	EndIf

	aInfoFile := Directory(cFile)
	nSize := aInfoFile[ 1 , 2 ]
	nRegs := Int(nSize/2048)

	For nFor := 1 to nRegs
		fRead( nHandle , @cBuffer , 2048 )
		cLine += cBuffer
	Next

	If nSize > nRegs * 2048
		fRead( nHandle , @cBuffer , (nSize - nRegs * 2048) )
		cLine += cBuffer
	Endif

	fClose(nHandle)

	// Corresponda con el recibo y que esté timbrado
	If !('Folio="' + cFolio + '"') $ cLine
		cMsj += IIf( Empty(cMsj), "", CRLF ) + cSerie + cNumero + STR0114 // # El archivo XML (CFDI) no corresponde al recibo.#
		lRet := .F.
	ElseIf !"UUID=" $ cLine
		cMsj += IIf( Empty(cMsj), "", CRLF ) + cSerie + cNumero + STR0115// # El archivo XML (CFDI) no está timbrado.#
		lRet := .F.
	EndIF

End Sequence

Return 	lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o   ³FA088CFDIAnu³ Autor ³A Rodriguez           ³ Data ³20/02/2018 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Cancela CFDI con complemento de pago (Recibo electrónico)    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                       					   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³FA088Cancela                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FA088CFDIAnu()

Local cNomXML	:= "ReciboPago" + Alltrim(TRB->SERIE) + Alltrim(TRB->NUMERO)  + ".xml"
Local aPagos	:= {}
Local aRecibos	:= {{cNomXML, "", "", aPagos}}
Local lRet		:= .F.

Private cDir	:= &(SuperGetmv( "MV_CFDRECP" , .F. , "GetSrvProfString('startpath','')+'\cfd\recPagos\'" ))

lRet := CFDiRecPag(aRecibos, .F.)

Return lRet
