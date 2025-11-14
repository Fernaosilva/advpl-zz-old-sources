#INCLUDE "ACAR480.CH" 
#INCLUDE "PROTHEUS.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR480	³ Autor ³ Regiane Rocha Barreira³ Data ³ 08/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a estatistica de alunos reprovados DP's - disciplina ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcelo Piment³01/10/02³------³ Revisao 								  ³±±
±±³Priscila Prado³12/11/02³------³ Revisao 								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAR480()
Local cString		:= "JBE"
Local wnrel			:= "ACAR480"
Local cDesc1		:= STR0002 //"Emite a estatistica de alunos reprovados DP's - disciplina"
Local cDesc2		:= ""
Local cDesc3		:= ""

Private titulo		:= STR0001
Private _cArqTmp	:= ""
Private nLastKey	:= 0
Private aReturn	:= { STR0003, 1,STR0004, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg		:= "ACR480"
Private nomeprog	:= "ACAR480"
Private _cTamanho	:= "G"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros			  	         ³
//³ mv_par01 				//Area De            ?				 ³
//³ mv_par02 				//Area Ate           ?				 ³
//³ mv_par03 				//Curso Padrao De    ?				 ³
//³ mv_par04 				//Curso Padrao Ate   ?				 ³
//³ mv_par05 				//Periodo Letivo De  ?				 ³
//³ mv_par06 				//Periodo Letivo Ate ?				 ³
//³ mv_par07 				//Turma De           ?				 ³
//³ mv_par08 				//Turma Ate          ?				 ³
//³ mv_par09 				//Unidade De         ?				 ³
//³ mv_par10 				//Unidade Ate        ?				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,.T.,_cTamanho)

If nLastKey == 27
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
EndIf

// Chamada da rotina de armazenamento de dados...
Processa({||ACATRB480() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCREL480(@lEnd,wnrel,cString)},Titulo)

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB480³ Autor ³ Regiane Rocha Barreira³ Data ³ 08/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Academico              				          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACATRB480()

Local _aCampos2  := {}
Local cQuery     := ""

Aadd(_aCampos2,{"DISCIP"   ,"C",006,0})
Aadd(_aCampos2,{"DDISCIP"  ,"C",060,0})
Aadd(_aCampos2,{"CH"       ,"N",004,0})
Aadd(_aCampos2,{"TOTDP"    ,"N",004,0})
Aadd(_aCampos2,{"TOTC"     ,"N",004,0})
Aadd(_aCampos2,{"TOTN"     ,"N",004,0})
Aadd(_aCampos2,{"TOTF"     ,"N",004,0})
Aadd(_aCampos2,{"TOTA"     ,"N",004,0})
Aadd(_aCampos2,{"UNIDAD"   ,"C",006,0})
Aadd(_aCampos2,{"DESLOC"   ,"C",030,0})
Aadd(_aCampos2,{"SERIE"    ,"C",002,0})
Aadd(_aCampos2,{"CHEX"     ,"N",004,0})
Aadd(_aCampos2,{"AREA"	  ,"C",TamSX3("JAG_CODIGO")[1],0})
Aadd(_aCampos2,{"TURMA"    ,"C",TamSX3("JBO_TURMA")[1],0})

_cArqTmp2 := CriaTrab(_aCampos2,.T.)
dbUseArea( .T.,, _cArqTmp2, "TRB2", .F., .F. )
IndRegua ( "TRB2",_cArqTmp2,"UNIDAD+AREA+SERIE+TURMA+DISCIP",,,STR0022)

ProcRegua(2)

IncProc()
             
cQuery := "SELECT DISTINCT "
cQuery += "JAH.JAH_UNIDAD UNIDAD, JC7.JC7_NUMRA, JC7.JC7_DISCIP DISCIP, JAE.JAE_DESC DDISCIP, JAF.JAF_AREA AREA, "
cQuery += "JC7.JC7_PERLET SERIE, JC7.JC7_TURMA TURMA, JAE.JAE_CARGA CH, JAE.JAE_CARGEX CHEX, JC7.JC7_CURDP CURDP, "            
cQuery += "JC7.JC7_SITUAC SITUACAO "

cQuery += "FROM " + RetSQLName("JC7") + " JC7, " + RetSQLName("JAE") + " JAE, " + RetSQLName("JAH") + " JAH, "
cQuery += RetSQLName("JAF") + " JAF "

cQuery += "WHERE JC7.JC7_FILIAL = '" + xFilial("JC7") +"'"
cQuery += " AND JAE.JAE_FILIAL  = '" + xFilial("JAE") +"'"
cQuery += " AND JAF.JAF_FILIAL  = '" + xFilial("JAF") +"'"
cQuery += " AND JAH.JAH_FILIAL  = '" + xFilial("JAH") +"'"
cQuery += " AND JC7.JC7_DPBAIX <> '1'" 
cQuery += " AND JC7.JC7_SITUAC IN ( '3', '4', '5')"
cQuery += " AND JAE.JAE_CODIGO = JC7.JC7_DISCIP"
cQuery += " AND JAH.JAH_CODIGO = JC7.JC7_CODCUR"
cQuery += " AND JAF.JAF_COD = JAH.JAH_CURSO"
cQuery += " AND JAF.JAF_VERSAO = JAH.JAH_VERSAO"

cQuery += " AND JAF.JAF_AREA    BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "'"
cQuery += " AND JAH.JAH_CURSO   BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "'"
cQuery += " AND JC7.JC7_PERLET  BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "'"
cQuery += " AND JC7.JC7_TURMA   BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "'"
cQuery += " AND JAH.JAH_UNIDAD  BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "'"

cQuery += " AND JC7.D_E_L_E_T_ <> '*'"
cQuery += " AND JAE.D_E_L_E_T_ <> '*'"
cQuery += " AND JAF.D_E_L_E_T_ <> '*'"
cQuery += " AND JAH.D_E_L_E_T_ <> '*'"

cQuery += " ORDER BY JAH.JAH_UNIDAD, JC7.JC7_DISCIP"

cQuery := ChangeQuery(cQuery)
      
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

IncProc()

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL480³ Autor ³ Regiane Rocha Barreira³ Data ³ 08/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio								  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	    ³ PADRAO							  					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL480(lEnd,wnrel,cString)

Local cDiscip  := ""
Local cDDiscip := ""
Local cCH      := ""
Local cUnidade := ""
Local cDesLoc  := ""
Local cSerie   := ""
Local cTurma   := ""
Local cArea    := ""
Local cIndTemp := ""		// Indice temporario
Local lQuebra  := .T.	// Quebra de pagina
Local nTipo	   := 0
Local nTOTDP   := 0
Local nTOTC    := 0		// Total por disciplina - Cursando
Local nTOTN    := 0		// Total por disciplina - Reprovado por Nota
Local nTOTF    := 0		// Total por disciplina - Reprovado po Falta
Local nTOTA    := 0		// Total por disciplina - Em Aberto
Local nTGDP    := 0		// Total Geral de DPs
Local nTGC     := 0		// Total Geral - Cursando
Local nTGN     := 0		// Total Geral - Reprovado por Nota
Local nTGF     := 0		// Total Geral - Reprovado po Falta
Local nTGA     := 0		// Total Geral - Em Aberto

Local nUnDP := 0		// Total da Unidade - DPs
Local nUnCr := 0		// Total da Unidade - Cursando
Local nUnRn := 0		// Total da Unidade - Rep. por Nota
Local nUnRf := 0		// Total da Unidade - Rep. por Falta
Local nUnAb := 0		// Total da Unidade - Em Aberto

Local cabec1 := ""
Local cabec2 := ""
Local CbCont
                                            
Local lACALogo := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.

SetRegua( TRB->( LastRec() ) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina					             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li := 80
m_pag     := 1
cbTxt		:= Space(10)
cbCont	:= 00

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("TRB")
DbGoTop()
While !Eof()

	cDiscip  := TRB->DISCIP
	cDDiscip := TRB->DDISCIP
	cCh      := Iif(TRB->CHEX > TRB->CH,TRB->CHEX,TRB->CH)
	cUnidade := TRB->UNIDAD
	cDesLoc  := Posicione( "JA3", 1, xFilial( "JA3" ) + TRB->UNIDAD, "JA3_DESLOC" )
	cSerie   := TRB->SERIE
	cArea    := TRB->AREA
	cTurma   := TRB->TURMA

	nTOTDP   := 0
	nTOTC    := 0
	nTOTN    := 0
	nTOTF    := 0
	nTOTA    := 0
	
	While TRB->( UNIDAD + DISCIP ) == cUnidade + cDiscip
		
		IncRegua()

		If ! Empty( TRB->CURDP )
			nTOTC ++
			nTGC  ++
		ElseIf TRB->SITUACAO == "3"
			nTOTN ++
			nTGN  ++
		Else
			nTOTF ++
			nTGF  ++
		EndIf

		nTOTDP ++
		nTGDP  ++
		
		dbSkip()
		
	Enddo

	DbSelectArea("TRB2")
	RecLock( "TRB2",.T. )
	
	TRB2->DISCIP	:= cDiscip
	TRB2->TOTDP		:= nTOTDP
	TRB2->TOTC		:= nTOTC
	TRB2->TOTN		:= nTOTN
	TRB2->TOTF		:= nTOTF
	TRB2->TOTA		:= ( nTOTDP - nTOTC )
	TRB2->DDISCIP	:= cDDiscip
	TRB2->CH		:= cCh
	TRB2->UNIDAD	:= cUnidade
	TRB2->DESLOC	:= cDesloc
	TRB2->SERIE		:= cSerie
	TRB2->AREA		:= cArea
	TRB2->TURMA		:= cTurma
	
	MsUnlock()
	DbSelectArea("TRB")	
	
EndDo

DbSelectArea("TRB2")
cIndTemp := CriaTrab(Nil,.f.)
IndRegua("TRB2",cIndTemp,"UNIDAD+DESCEND(STR(TOTDP))")

SetRegua(RecCount())

cUnidade := TRB2->UNIDAD

nTGDP := 0
nTGC  := 0
nTGN  := 0
nTGF  := 0
nTGA  := 0

While !Eof()
	IncRegua()
	IF ( lEnd )
		@Prow()+1,001 PSAY STR0025 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf

	If li > 55 .or. cUnidade <> TRB2->UNIDAD
		
		If cUnidade <> TRB2->UNIDAD
			@ li,000 PSAY __PrtThinLine()
			li++
			@ li,040 PSAY STR0023
			@ li,171 PSAY Str(nUnDP,4)
			@ li,179 PSAY Str(nUnCr,4)
			@ li,190 PSAY Str(nUnRn,4)
			@ li,201 PSAY Str(nUnRf,4)
			@ li,213 PSAY Str(nUnAb,4)
			li++
			
			nUnDP := 0
			nUnCr := 0
			nUnRn := 0
			nUnRf := 0
			nUnAb := 0
			
			lQuebra := .T.
			
			cUnidade := TRB2->UNIDAD
		EndIf      
		
		If li > 55
			lQuebra := .T.
		EndIf		
		
		If lQuebra
			Cabec1 := STR0024 + TRB2->UNIDAD + "  " + TRB2->DESLOC
			If lACALogo  // Se existir o PE
				Cabec(titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(&(TRB->UNIDAD)))
			Else        //  Se nao existir o PE
				Cabec(titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18))
			Endif				
			li   := 08
		Else
			li   += 03
		EndIf
		
		li+=1
		@ li,000 PSAY STR0009
		li+=1
		@ li,000 PSAY STR0010
		li+=1
		@ li,000 PSAY __PrtThinLine()
		li+=1
	EndIf
	
	@ li,000 PSAY TRB2->DISCIP 		// cDiscip
	@ li,010 PSAY TRB2->DDISCIP 		// cDDiscip
	@ li,081 PSAY Posicione("JAG",1,xFilial("JAG")+TRB2->AREA,"JAG_DESC")
	@ li,115 PSAY TRB2->SERIE  		
	@ li,122 PSAY TRB2->TURMA  
	@ li,128 PSAY Str(TRB2->CH,4) 	// cCH
	@ li,171 PSAY Str(TRB2->TOTDP,4) // nTOTDP
	@ li,179 PSAY Str(TRB2->TOTC,4) 	// nTOTC
	@ li,190 PSAY Str(TRB2->TOTN,4)	// nTOTN
	@ li,201 PSAY Str(TRB2->TOTF,4) 	// nTOTF
	@ li,213 PSAY Str(TRB2->TOTA,4)	// nTOTA	
	li++                                
	
	//Atualiza Unidade
	nUnDP += TRB2->TOTDP
	nUnCr += TRB2->TOTC
	nUnRn += TRB2->TOTN
	nUnRf += TRB2->TOTF
	nUnAb += TRB2->TOTA
	
	//Atualiza Total
	nTGDP += TRB2->TOTDP
	nTGC  += TRB2->TOTC
	nTGN  += TRB2->TOTN
	nTGF  += TRB2->TOTF
	nTGA  += TRB2->TOTA
	DbSkip()
Enddo

If li > 55
	Cabec1 := STR0024 + TRB2->UNIDAD + "  " + TRB2->DESLOC
	If lACALogo // Se existir o PE
		Cabec(titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDAD))
	Else       //  Se nao existir o PE
		Cabec(titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18))
	Endif				
	li := 08
	@ li,000 PSAY __PrtFatLine()
	li+=1
	@ li,000 PSAY STR0009
	li+=1
	@ li,000 PSAY STR0010
	li+=1
	@ li,000 PSAY __PrtThinLine()
	li+=1
Endif

@ li,000 PSAY __PrtThinLine()
li++
			
@ li,040 PSAY STR0023
@ li,172 PSAY Str(nUnDP,4)
@ li,179 PSAY Str(nUnCr,4)
@ li,190 PSAY Str(nUnRn,4)
@ li,201 PSAY Str(nUnRf,4)
@ li,213 PSAY Str(nUnAb,4)
li++

@ li,000 PSAY __PrtThinLine()
li++

@ li,040 PSAY STR0021
@ li,171 PSAY Str(nTGDP,5)
@ li,179 PSAY Str(nTGC,4)
@ li,190 PSAY Str(nTGN,4)
@ li,201 PSAY Str(nTGF,4)
@ li,213 PSAY Str(nTGA,4)

If Li != 80
	roda(CbCont,cbtxt,_cTamanho)
EnDif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios 	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectarea("TRB")
DbCloseArea()
DbSelectarea("TRB2")
DbCloseArea()
FErase(cIndTemp+OrdBagExt())

Return Nil
