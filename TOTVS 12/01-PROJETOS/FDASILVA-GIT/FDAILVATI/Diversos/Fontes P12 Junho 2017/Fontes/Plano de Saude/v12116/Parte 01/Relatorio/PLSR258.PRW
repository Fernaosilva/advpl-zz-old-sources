

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSR258    ºAutor  ³Paulo Carnelossi   º Data ³  25/08/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime relatorio de Qt Usuarios x Regiao/Eq.Vendas/Vendedorº±±
±±º          ³por Cliente determinado periodo por operadora               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSR258()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local wnrel
Local cDesc1 := "Este programa tem como objetivo imprimir a relacao de Qt.Usuarios / "
Local cDesc2 := "Regiao/Equipe Vendas/Vendedor por Cliente em determinado periodo."
Local cDesc3 := ""
Local cString := "BA1"
Local Tamanho := "M"

PRIVATE cTitulo:= "Relatorio de Usuarios x Regiao/Vendedor por Cliente"
PRIVATE cabec1
PRIVATE cabec2
Private aReturn := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
Private cPerg   := "PLR258"
Private nomeprog:= "PLSR258" 
Private nLastKey:=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao dos cabecalhos                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cabec1:= "Grupo/Empresa                                                              +---------------------Quantidades-----------------------+"
cabec2:= "                                                                             Titulares    Dependentes      Agregados          Total"
//        123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//                 1         2         3         4         5         6         7         8         9        10        11        12        13        14        15
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := "PLR258"
                      
AjustaSx1()
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho,,.F.)

If nLastKey == 27
   Return
End

SetDefault(aReturn,cString)

If nLastKey == 27
   Return ( NIL )
End

RptStatus({|lEnd| PLSR258Imp(@lEnd,wnRel,cString)},cTitulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³PLSR258Imp³ Autor ³ Paulo Carnelossi      ³ Data ³ 25/08/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Impressao relacao de Usuarios / Vendedores por Cliente      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³PLSR258Imp(lEnd,wnRel,cString)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSR258Imp(lEnd,wnRel,cString)
Local nCtd
Local cbcont,cbtxt
Local tamanho:= "G"
Local nTipo

LOCAL cSql
Local cArqTrab  := CriaTrab(nil,.F.)
Local cArqTrab1 := CriaTrab(nil,.F.)

Local cCodOpe  := mv_par01
Local lEquipe, lVendedor, lRegiao, cCodEquipe, cCodVen, cCodRegiao
Local cCodEmp, cCodMun, cMatric

Local cTitular := GetMV("MV_PLCDTIT")
Local cDepend  := GetNewPar("MV_PLCDDEP", "D")

Local nTitular := nDepend := nAgregado := 0
Local nRegTitular := nRegDepend := nRegAgregado := 0
Local nEqTitular := nEqDepend := nEqAgregado := 0
Local nVenTitular := nVenDepend := nVenAgregado := 0
Local	nTotTitular := nTotDepend := nTotAgregado := 0
Local aStruct := {	{"BA1_CODEMP", "C", 4, 0},;
							{"BA1_MATRIC", "C", 6, 0},;
							{"BA1_CODMUN", "C", 7, 0},;
							{"BA1_TIPUSU", "C", 1, 0},;
							{"BA3_EQUIPE", "C", 3, 0},;
							{"BA3_CODVEN", "C", 6, 0},;
							{"BA1_CODREG", "C", 3, 0}	}
Local cArqTrab2 := CriaTrab(aStruct,.T.)

DBUSEAREA( ,__LocalDriver, cArqTrab2, "cArqTrab2",.F.,.F.)
IndRegua ( "cArqTrab2",cArqTrab2,"BA1_CODREG+BA3_EQUIPE+BA3_CODVEN+BA1_CODEMP",,,"Selecionando Registros...")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag    := 1

cTitulo :=	"Relacao de Qtde de Usuarios x Regiao x Vendedor x Cliente no Periodo de "
cTitulo += DTOC(mv_par06) +" a "+DTOC(mv_par07)
cTitulo +=  "   ***  Operadora : "+cCodOpe+" - "+ Padr(Posicione("BA0",1,xFilial("BA0")+cCodOpe,"BA0_NOMINT"),45)

nTipo:=GetMv("MV_COMP")

cSql := "SELECT BA1.BA1_CODEMP, BA1.BA1_MATRIC, BA1.BA1_CODMUN, BA1.BA1_TIPUSU,   "
cSql += "BA3.BA3_EQUIPE, BA3.BA3_CODVEN FROM "
cSql += RetSQLName("BA1")+" BA1, "+RetSQLName("BA3")+" BA3 "

//--relacionar usuario com familia
cSql += "WHERE "
cSql += "BA1.BA1_FILIAL = BA3.BA3_FILIAL AND "
cSql += "BA1.BA1_CODINT  = BA3.BA3_CODINT AND "
cSql += "BA1.BA1_CODEMP = BA3.BA3_CODEMP AND "
cSql += "BA1.BA1_MATRIC = BA3.BA3_MATRIC AND "

//--considerar somente registros validos
cSql += "BA1.D_E_L_E_T_ <> '*' AND BA3.D_E_L_E_T_ <> '*'  AND "

//--condicao principal 
cSql += "	BA1.BA1_FILIAL = '"+xFilial("BA1")+"' AND "
cSql += "	BA3.BA3_FILIAL = '"+xFilial("BA3")+"' AND "
cSql += "	BA1.BA1_CODINT = '"+MV_PAR01+"' AND "

//--Vendedores
cSql += "	BA3.BA3_CODVEN >='"+MV_PAR02+"' AND BA3.BA3_CODVEN <='"+MV_PAR03+"'"

cSql += "	AND "
//--Equipe de Vendas
cSql += "	BA3.BA3_EQUIPE >='"+MV_PAR04+"' AND BA3.BA3_EQUIPE <='"+MV_PAR05+"'"

cSql += "	AND "
cSql += "	BA1.BA1_DATINC >= '"+DTOS(MV_PAR06)+"' AND "
cSql += "	(BA1.BA1_DATBLO = '   ' OR BA1.BA1_DATBLO >'"+DTOS(MV_PAR07)+"') AND"
cSql += "	(BA1.BA1_DATTRA = '   ' OR BA1.BA1_DATTRA >'"+DTOS(MV_PAR07)+"')"
cSql += "	ORDER BY BA1_CODEMP+BA1_MATRIC "

PLSQuery(cSql,cArqTrab1)

dbSelectArea(cArqTrab1)
(cArqTrab1)->(dbGotop())

While	(cArqTrab1)->(! EOF())
	
	cMatric := (cArqTrab1)->BA1_MATRIC
	aRecno := {}
	lCodMun := .F.
	
	While (cArqTrab1)->(! EOF() .And. BA1_MATRIC == cMatric)
		
		If (cArqTrab1)->BA1_TIPUSU == cTitular
			cCodMun := (cArqTrab1)->BA1_CODMUN
			lCodMun := .T.
		EndIf
		
		//gravar no arquivo temporario a regiao
		dbSelectArea("cArqTrab2")
		cArqTrab2->(dbAppend())
		cArqTrab2->BA1_CODEMP := (cArqTrab1)->BA1_CODEMP
		cArqTrab2->BA1_MATRIC := (cArqTrab1)->BA1_MATRIC
		cArqTrab2->BA1_CODMUN := (cArqTrab1)->BA1_CODMUN
		cArqTrab2->BA1_TIPUSU := (cArqTrab1)->BA1_TIPUSU
		cArqTrab2->BA3_EQUIPE := (cArqTrab1)->BA3_EQUIPE
		cArqTrab2->BA3_CODVEN := (cArqTrab1)->BA3_CODVEN
		cArqTrab2->BA1_CODREG := ""
		aAdd(aRecno, cArqTrab2->(Recno()) )
		
		(cArqTrab1)->(dbSkip())
		
	End
	
	//coloca em todos os registro o cod municipio do titular
	If lCodMun
		
		dbSelectArea("cArqTrab2")
		For nCtd := 1 TO Len(aRecno)
			dbGoto(aRecno[nCtd])
			cArqTrab2->BA1_CODMUN = cCodMun
		Next
		
	EndIf
	
	dbSelectArea("BIC")
	
	//descobre a regiao correspondente ao municipio na Tabela BIC
	If lCodMun
		cSql := " SELECT BIC.BIC_CODREG FROM "
		cSql += RetSQLName("BIC")+" BIC "
		cSql += " WHERE BIC_CODINT = '"+MV_PAR01+"' AND "
		cSql += " BIC_CODMUN = '"+cCodMun+"' AND "
		cSql += " BIC.D_E_L_E_T_ <> '*' "
	Else
		//considerar regiao do ultimo registro
		dbGoto(aRecno[Len(aRecno)])
		cSql := " SELECT BIC.BIC_CODREG FROM "
		cSql += RetSQLName("BIC")+" BIC "
		cSql += " WHERE BIC_CODINT = '"+MV_PAR01+"' AND "
		cSql += " BIC_CODMUN = '"+cArqTrab2->BA1_CODMUN+"' AND "
		cSql += " BIC.D_E_L_E_T_ <> '*' "
		
	EndIf
	
	PLSQuery(cSql,cArqTrab)
	
	dbSelectArea(cArqTrab)
	(cArqTrab)->(dbGotop())
	If (cArqTrab)->(! Eof())
		cCodReg := (cArqTrab)->BIC_CODREG
	Else
		cCodReg := "ZZZ"
	EndIf
	dbSelectArea(cArqTrab)
	dbCloseArea()
	
	dbSelectArea("cArqTrab2")
	For nCtd := 1 TO Len(aRecno)
		dbGoto(aRecno[nCtd])
		cArqTrab2->BA1_CODREG = cCodReg
	Next
	
End

dbSelectArea("cArqTrab2")
SetRegua(RecCount())
cArqTrab2->(dbGotop())

While	cArqTrab2->(! EOF())
	
	IncRegua()
	
	nRegTitular := nRegDepend := nRegAgregado := 0
	lRegiao    := .T.
	cCodRegiao :=cArqTrab2->(BA1_CODREG)
	
	While cArqTrab2->( ! Eof() .And. BA1_CODREG == cCodRegiao)
		
		
		nEqTitular := nEqDepend := nEqAgregado := 0
		lEquipe    := .T.
		cCodEquipe :=cArqTrab2->(BA3_EQUIPE)
		
		While cArqTrab2->( ! Eof() .And. BA1_CODREG == cCodRegiao .And. ;
			BA3_EQUIPE == cCodEquipe)
			
			
			nVenTitular := nVenDepend := nVenAgregado := 0
			lVendedor   := .T.
			cCodVen :=cArqTrab2->(BA3_CODVEN)
			
			While cArqTrab2->( ! Eof() .And. BA1_CODREG == cCodRegiao .And. ;
				BA3_EQUIPE == cCodEquipe .And. ;
				BA3_CODVEN == cCodVen )
				
				
				cCodEmp := cArqTrab2->(BA1_CODEMP)
				
				nTitular := nDepend := nAgregado := 0
				
				While cArqTrab2->( ! Eof() .And. BA1_CODREG == cCodRegiao .And. ;
					BA3_EQUIPE == cCodEquipe .And. ;
					BA3_CODVEN == cCodVen .And. ;
					BA1_CODEMP == cCodEmp)
					
					If cArqTrab2->BA1_TIPUSU = cTitular
						nTitular++
						nRegTitular++
						nEqTitular++
						nVenTitular++
						nTotTitular++
						
					ElseIf cArqTrab2->BA1_TIPUSU = cDepend
						nDepend++
						nRegDepend++
						nEqDepend++
						nVenDepend++
						nTotDepend++
						
					Else	// demais vou considerar agregado
						nAgregado++
						nRegAgregado++
						nEqAgregado++
						nVenAgregado++
						nTotAgregado++
						
					EndIf
					cArqTrab2->(dbSkip())
					
				End
				
				IF li > 58
					cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
				End
				
				If lRegiao
					@ li, 000 Psay "*** Regiao: " + cCodRegiao + " - " + If(cCodRegiao == "ZZZ", "Regiao nao Cadastrada", Posicione("BIB",1,xFilial("BIB")+cCodOpe+cCodRegiao,"BIB_DESCRI"))
					li += 2
					lRegiao  := .F.
				EndIf
				
				If lEquipe
					@ li, 020 Psay "*** Equipe de Vendas: " + cCodEquipe + " - " + Posicione("BWN",1,xFilial("BWN")+cCodEquipe,"BWN_NOME")
					li += 2
					lEquipe := .F.
				EndIf
				
				If lVendedor
					@ li, 030 Psay "*** Vendedor: " + cCodVen + " - " + Posicione("SA3",1,xFilial("SA3")+cCodVen,"A3_NOME")
					li += 2
					lVendedor := .F.
				EndIf
				
				If nTitular+nDepend+nAgregado > 0 .And. mv_par10 < 2 // mv_par08 = 1 analitico
					@ li, 000 PSAY Padr( cCodEmp + " - " + Posicione("BG9",1,xFilial("BG9")+cCodOpe+cCodEmp,"BG9_DESCRI"),70)
					@ li, 071 PSAY Str(nTitular,15)
					@ li, 086 PSAY Str(nDepend,15)
					@ li, 101 PSAY Str(nAgregado,15)
					@ li, 116 PSAY Str(nTitular+nDepend+nAgregado, 15)
					li+=2
				EndIf
				
			End
			
			//imprime TOTAL do vendedor
			li++
			
			@li,030 PSAY "** Total Vendedor " + Alltrim(cCodVen) +" **"
			
			@li,071 PSAY Str(nVenTitular, 15)
			@li,086 PSAY Str(nVenDepend, 15)
			@li,101 PSAY Str(nVenAgregado, 15)
			@li,116 PSAY Str(nVenTitular+nVenDepend+nVenAgregado, 15)
			li++
			@ li, 000 PSay Repl("-", 132)
			li++
			
		End
		
		//imprime TOTAL da Equipe
		li++
		
		@li,020 PSAY "** Total da Equipe **"
		@li,071 PSAY Str(nEqTitular, 15)
		@li,086 PSAY Str(nEqDepend, 15)
		@li,101 PSAY Str(nEqAgregado, 15)
		@li,116 PSAY Str(nEqTitular+nEqDepend+nEqAgregado, 15)
		li++
		@ li, 000 PSay Repl("-", 132)
		li++
		
	End
	//imprime TOTAL da Regiao
	li++
	
	@li,000 PSAY "** Total da Regiao **"
	@li,071 PSAY Str(nRegTitular, 15)
	@li,086 PSAY Str(nRegDepend, 15)
	@li,101 PSAY Str(nRegAgregado, 15)
	@li,116 PSAY Str(nRegTitular+nRegDepend+nRegAgregado, 15)
	li++
	@ li, 000 PSay Repl("-", 132)
	li++
	
End


//imprime TOTAL do relatorio
li++

@li,000 PSAY "** Total Geral **"

@li,071 PSAY Str(nTotTitular, 15)
@li,086 PSAY Str(nTotDepend, 15)
@li,101 PSAY Str(nTotAgregado, 15)
@li,116 PSAY Str(nTotTitular+nTotDepend+nTotAgregado, 15)
li++
@ li, 000 PSay Repl("-", 132)
li++

IF li != 80
	roda(cbcont,cbtxt,tamanho)
End
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera a Integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("cArqTrab2")
dbCloseArea()

dbSelectArea("BA1")

Set Device To Screen

If aReturn[5] = 1
   Set Printer To
	dbCommitAll()
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return
          
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX1    ³ Autor ³Microsiga              ³Data  ³ 04/03/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta campos do SX1                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AjustaSX1( )                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum												      	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1()
Local cPerg := "PLR258"
        
If SX1->(MsSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"03")) .and. alltrim(SX1->(X1_F3)) <> "SA3"
    SX1->(RecLock("SX1",.F.))
    SX1->X1_F3 := "SA3"
    SX1->(MsUnLock())
Endif     
     
If SX1->(MsSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"04")) .and. alltrim(SX1->(X1_F3)) <> "BXLPLS"
    SX1->(RecLock("SX1",.F.))
    SX1->X1_F3 := "BXLPLS"
    SX1->(MsUnLock())
Endif     

If SX1->(MsSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"05")) .and. alltrim(SX1->(X1_F3)) <> "BXLPLS"
    SX1->(RecLock("SX1",.F.))
    SX1->X1_F3 := "BXLPLS"
    SX1->(MsUnLock())
Endif    

Return
