
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSR259    ºAutor  ³Paulo Carnelossi   º Data ³  27/08/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime relatorio de Qt.Usuarios x Eq/Vendedor/Cliente x    º±±
±±º          ³Produto em determinado periodo por operadora                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSR259()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local wnrel
Local cDesc1 := "Este programa tem como objetivo imprimir a relacao de Usuarios / "
Local cDesc2 := "Vendedor por Produto em determinado periodo."
Local cDesc3 := ""
Local cString := "BA1"
Local Tamanho := "M"

PRIVATE cTitulo:= "Relatorio de Usuarios / Vendedor por Produto"
PRIVATE cabec1
PRIVATE cabec2
Private aReturn := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
Private cPerg   := "PLR259"
Private nomeprog:= "PLSR259" 
Private nLastKey:=0
Private cCodInt := ""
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
wnrel := "PLR259"         

AjustaSX1()

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho,,.F.)

If nLastKey == 27
   Return
End

SetDefault(aReturn,cString)

If nLastKey == 27
   Return ( NIL )
End

RptStatus({|lEnd| PLSR259Imp(@lEnd,wnRel,cString)},cTitulo)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³PLSR259Imp³ Autor ³ Paulo Carnelossi      ³ Data ³ 27/08/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Impressao relacao de Usuarios / Vendedores por Cliente      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³PLSR259Imp(lEnd,wnRel,cString)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSR259Imp(lEnd,wnRel,cString)
Local cbcont,cbtxt
Local tamanho:= "G"
Local nTipo

LOCAL cSql
Local cArqTrab := CriaTrab(nil,.F.)
Local cCodOpe  := mv_par01
Local lPlano, lEquipe, lVendedor, cCodPla, cCodEquipe, cCodVen
Local cCodEmp

Local cTitular := GetMV("MV_PLCDTIT")
Local cDepend  := GetNewPar("MV_PLCDDEP", "D")

Local nTitular := nDepend := nAgregado := 0
Local	nPlanoTitular := nPlanoDepend := nPlanoAgregado := 0
Local nEqTitular := nEqDepend := nEqAgregado := 0
Local nVenTitular := nVenDepend := nVenAgregado := 0
Local	nTotTitular := nTotDepend := nTotAgregado := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCodInt  := cCodOpe
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag    := 1

cTitulo :=	"Relacao de Qtde de Usuarios x Vendedor x Produto no Periodo de "
cTitulo += DTOC(mv_par06) +" a "+DTOC(mv_par07)
cTitulo +=  "   ***  Operadora : "+cCodOpe+" - "+ Padr(Posicione("BA0",1,xFilial("BA0")+cCodOpe,"BA0_NOMINT"),45)

nTipo:=GetMv("MV_COMP")

cSql := "SELECT BA3.BA3_CODPLA, BA3.BA3_EQUIPE, BA3.BA3_CODVEN, BA1.BA1_CODEMP, "
cSql += "BA1.BA1_TIPUSU, COUNT(BA1_CODEMP) AS TOTUSU FROM "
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
//--PRODUTOS
cSql += "	BA3.BA3_CODPLA >='"+MV_PAR08+"' AND BA3.BA3_CODPLA <='"+MV_PAR09+"'"

cSql += "	AND "
//--Equipe de Vendas
cSql += "	BA3.BA3_EQUIPE >='"+MV_PAR04+"' AND BA3.BA3_EQUIPE <='"+MV_PAR05+"'"

cSql += "	AND "
cSql += "	BA1.BA1_DATINC >= '"+DTOS(MV_PAR06)+"' AND "
cSql += "	(BA1.BA1_DATBLO = '   ' OR BA1.BA1_DATBLO >'"+DTOS(MV_PAR07)+"') AND"
cSql += "	(BA1.BA1_DATTRA = '   ' OR BA1.BA1_DATTRA >'"+DTOS(MV_PAR07)+"')"

cSql += " GROUP BY BA3_CODPLA, BA3_EQUIPE, BA3_CODVEN, BA1.BA1_CODEMP, BA1.BA1_TIPUSU"
cSql += " ORDER BY BA3_CODPLA, BA3_EQUIPE, BA3_CODVEN, BA1.BA1_CODEMP, BA1.BA1_TIPUSU"

PLSQuery(cSql,cArqTrab)

dbSelectArea(cArqTrab)
SetRegua(RecCount())
(cArqTrab)->(dbGotop())

While	(cArqTrab)->(! EOF())

	IncRegua()
	nPlanoTitular := nPlanoDepend := nPlanoAgregado := 0
	lPlano        := .T.
	cCodPla       :=(cArqTrab)->(BA3_CODPLA)

	While (cArqTrab)->( ! Eof() .And. BA3_CODPLA == cCodPla)

		nEqTitular := nEqDepend := nEqAgregado := 0
		lEquipe    := .T.
		cCodEquipe :=(cArqTrab)->(BA3_EQUIPE)
	
		While (cArqTrab)->( ! Eof() .And. BA3_CODPLA == cCodPla .And.;
													 BA3_EQUIPE == cCodEquipe)
	
			nVenTitular := nVenDepend := nVenAgregado := 0
	      lVendedor   := .T.
	   	cCodVen :=(cArqTrab)->(BA3_CODVEN)
	
			While (cArqTrab)->( ! Eof() .And. BA3_CODPLA == cCodPla .And.;
															 BA3_EQUIPE == cCodEquipe .And. ;
																BA3_CODVEN == cCodVen )
	
	
				cCodEmp := (cArqTrab)->(BA1_CODEMP)
	   
				nTitular := nDepend := nAgregado := 0
	      
				While (cArqTrab)->( ! Eof() .And. BA3_CODPLA == cCodPla .And.;
														BA3_EQUIPE == cCodEquipe .And. ;
														BA3_CODVEN == cCodVen .And. ;
														BA1_CODEMP == cCodEmp)
	
			      If (cArqTrab)->BA1_TIPUSU = cTitular
				      nTitular 		+= (cArqTrab)->TOTUSU
				      nPlanoTitular 	+= (cArqTrab)->TOTUSU
				      nEqTitular 		+= (cArqTrab)->TOTUSU
						nVenTitular 	+= (cArqTrab)->TOTUSU
				      nTotTitular 	+= (cArqTrab)->TOTUSU
			
				   ElseIf (cArqTrab)->BA1_TIPUSU = cDepend
			      	nDepend 			+= (cArqTrab)->TOTUSU
			      	nPlanoDepend 	+= (cArqTrab)->TOTUSU
			      	nEqDepend 		+= (cArqTrab)->TOTUSU
			      	nVenDepend 		+= (cArqTrab)->TOTUSU
			      	nTotDepend 		+= (cArqTrab)->TOTUSU
			      	
			      Else	// demais vou considerar agregado
			      	nAgregado 		+= (cArqTrab)->TOTUSU
			      	nPlanoAgregado += (cArqTrab)->TOTUSU
			      	nEqAgregado 	+= (cArqTrab)->TOTUSU
			      	nVenAgregado 	+= (cArqTrab)->TOTUSU
			      	nTotAgregado 	+= (cArqTrab)->TOTUSU
			      	
			      EndIf
				   (cArqTrab)->(dbSkip())
					
				End
			
				IF li > 58
					cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
				End
				
				If lPlano
					@ li, 000 Psay "*** Produto: " + cCodPla + " - " + Posicione("BI3",1,xFilial("BI3")+cCodOpe+cCodPla,"BI3_DESCRI")
					li += 2
					lPlano := .F.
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
			      @ li, 000 PSAY Padr( cCodEmp +" - "+ Posicione("BG9",1,xFilial("BG9")+cCodOpe+cCodEmp,"BG9_DESCRI"),70)
			      @ li, 071 PSAY Str( nTitular,15)
			      @ li, 086 PSAY Str( nDepend,15)
			      @ li, 101 PSAY Str( nAgregado,15)
			      @ li, 116 PSAY Str( nTitular+nDepend+nAgregado, 15)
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
			@ li, 030 PSay Repl("-", 102)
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
		@ li, 020 PSay Repl("-", 112)
		li++
	
	End   

	//imprime TOTAL do Produto
	li++
	
	@li,000 PSAY "** Total Produto **"
	@li,071 PSAY Str(nPlanoTitular, 15)
	@li,086 PSAY Str(nPlanoDepend, 15)
	@li,101 PSAY Str(nPlanoAgregado, 15)
	@li,116 PSAY Str(nPlanoTitular+nPlanoDepend+nPlanoAgregado, 15)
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
dbSelectArea(cArqTrab)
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
Local cPerg := "PLR259"
        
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