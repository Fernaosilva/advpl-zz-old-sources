#INCLUDE "FIVEWIN.CH"
#INCLUDE "ACAR365.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR365  ³ Autor ³ Flavia Monzano        ³ Data ³ 17/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a Planilha de Orcamentos de Cursos.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAR365                                                    ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Acar365()

Local cString		:= "JGV"
Local aOrd			:= {}
Local wnrel			:= "ACAR365"
Local cDesc1		:= STR0002			// Emite a Planilha de Orcamento de Cursos. 
Local cDesc2		:= ""
Local cDesc3		:= ""

Private nLastKey	:= 0
Private cTitulo		:= STR0001			// Planilha de Orcamento de Cursos
Private aReturn		:= {STR0004, 1, STR0005, 2, 2, 1, "",1 } 	//"Zebrado" / "Administracao"
Private cPerg		:= "ACR365"
Private cOrder		:= "" 
Private nomeprog	:= "ACAR365"			
Private cTamanho	:= "M"
Private cArqTmp		:= ""

AjustaSX1( cPerg )
                    
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,cTamanho)

If nLastKey == 27
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
EndIf

//*****************************************************************************************************************
//Chamada da Rotina de Armazenamento de Dados.
//*****************************************************************************************************************
Processa( { || AcaTrb365() } )

//*****************************************************************************************************************
//Chamada da Rotina de Impressao do Relat¢rio...
//*****************************************************************************************************************
RptStatus( { |lEnd| ProcRel365(@lEnd,wnrel,cString) }, cTitulo)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB365³ Autor ³ Flavia Monzano        ³ Data ³ 17/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ ACAR365                         				              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AcaTrb365()
Local cQuery	:= ""

//*****************************************************************************************************************
//Cria o arquivo de Trabalho
//*****************************************************************************************************************
cQuery := "SELECT DISTINCT "
cQuery += "JA3.JA3_CODLOC CODLOC, JA3.JA3_DESLOC DESLOC, JAH.JAH_CODIGO CODCUR, JAH.JAH_DESC DESCUR, "
cQuery += "JGV.JGV_ITEM ITEM, JGU.JGU_DESITE DESITE, JGV.JGV_VALPRE VALPRE, JGV.JGV_VALREA VALREA "

cQuery += "FROM "
cQuery += RetSqlName("JAH") + " JAH, " 
cQuery += RetSqlName("JAF") + " JAF, " 
cQuery += RetSqlName("JGV") + " JGV, " 
cQuery += RetSqlName("JHB") + " JHB, " 
cQuery += RetSqlName("JGU") + " JGU, " 
cQuery += RetSqlName("JAR") + " JAR, "       
cQuery += RetSqlName("SX5") + " SX5, "
cQuery += RetSqlName("JA3") + " JA3 "    

cQuery += "WHERE " 
cQuery += "JAH.JAH_FILIAL = '" + xFilial( "JAH" ) + "' AND "
cQuery += "JGV.JGV_FILIAL = '" + xFilial( "JGV" ) + "' AND "
cQuery += "JHB.JHB_FILIAL = '" + xFilial( "JHB" ) + "' AND "
cQuery += "JGU.JGU_FILIAL = '" + xFilial( "JGU" ) + "' AND "
cQuery += "JA3.JA3_FILIAL = '" + xFilial( "JA3" ) + "' AND "       
cQuery += "JAF.JAF_FILIAL = '" + xFilial( "JAF" ) + "' AND "       
cQuery += "JAR.JAR_FILIAL = '" + xFilial( "JAR" ) + "' AND "
cQuery += "SX5.X5_FILIAL  = '" + xFilial( "SX5" ) + "' AND "

//cQuery += "JAH.JAH_CODRAT = JHB.JHB_CODRAT AND "
cQuery += "JAH.JAH_CODRAT = JHB.JHB_CODRAT AND "
cQuery += "JGU.JGU_CODRAT = JHB.JHB_CODRAT AND "   
cQuery += "JGV.JGV_CODCUR = JAH.JAH_CODIGO AND "  
cQuery += "JGV.JGV_ITEM   = JGU.JGU_ITEM AND "
cQuery += "JAH.JAH_UNIDAD = JA3.JA3_CODLOC AND "
cQuery += "JAH.JAH_CURSO  = JAF.JAF_COD AND "
cQuery += "JAH.JAH_VERSAO = JAF.JAF_VERSAO AND "                  
cQuery += "SX5.X5_TABELA = 'F5' AND SX5.X5_CHAVE = JAH.JAH_TURNO AND "     
cQuery += "JAR.JAR_CODCUR = JAH.JAH_CODIGO AND "
cQuery += "JAR.JAR_CODCUR = JAH.JAH_CODIGO AND "
/*
cQuery += "JAR.JAR_PERLET BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' AND "
cQuery += "JAR.JAR_PERLET BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "' AND "
cQuery += "JAR.JAR_PERLET BETWEEN '" + mv_par11 + "' AND '" + mv_par12 + "' AND "
*/
cQuery += "JAR.JAR_PERLET BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' AND "
cQuery += "JAR.JAR_ANOLET BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "' AND "
cQuery += "JAR.JAR_PERIOD BETWEEN '" + mv_par11 + "' AND '" + mv_par12 + "' AND "

cQuery += "JAF.JAF_AREA BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' AND "
cQuery += "JAF.JAF_COD BETWEEN '"  + mv_par01 + "' AND '" + mv_par02 + "' AND "
cQuery += "JA3.JA3_CODLOC BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' AND "     
cQuery += "JAH.JAH_TURNO BETWEEN '" + mv_par13 + "' AND '" + mv_par14 + "' AND "

cQuery += "JAH.D_E_L_E_T_ <> '*' AND "
cQuery += "JGV.D_E_L_E_T_ <> '*' AND "
cQuery += "JHB.D_E_L_E_T_ <> '*' AND "
cQuery += "JGU.D_E_L_E_T_ <> '*' AND "
cQuery += "JA3.D_E_L_E_T_ <> '*' AND "       
cQuery += "JAR.D_E_L_E_T_ <> '*' AND "
cQuery += "SX5.D_E_L_E_T_ <> '*' AND "
cQuery += "JAF.D_E_L_E_T_ <> '*' "

cQuery += "ORDER BY DESLOC, DESCUR, ITEM"

cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ProcRel365³ Autor ³ Flavia Monzano        ³ Data ³ 17/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ ACAR365												  	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProcRel365(lEnd,wnrel,cString)
Local cUnidade	:= ""						// Variavel que Controla a Quebra do Relatorio.
Local cCodCur	:= ""						// Variavel que Controla a Quebra do Relatorio.
Local lAcaLogo	:= ExistBlock("ACALogo") 	// Verifica a Existencia do Ponto de Entrada para o Logo.
Local li		:= 80
Local cMVSimb1	:= GetMV( "MV_SIMB1" )		// Simbolo da Moeda.
Local nCont		:= 0						// Contador de Registros da Query.

//*****************************************************************************************************************
//Inicializa os Codigos de Caracter Comprimido/Normal da Impressora.   
//Contadores de Linha e Pagina.
//*****************************************************************************************************************
Private nTipo  := IIF(aReturn[4]==1,15,18)
Private m_pag	:= 1
Private cbTxt	:= Space(10)
Private cbCont	:= 00

//*****************************************************************************************************************
//Controla a Barra de Progressao.   
//*****************************************************************************************************************
QRY->( dbEval( {|| nCont++ } ) )
SetRegua( nCont )
QRY->( dbGoTop() )

While !lEnd .and. QRY->( !Eof() )

	//*************************************************************************************************************
	//Quebra a Pagina e Imprime o Cabecalho.   
	//*************************************************************************************************************	
	If lAcaLogo
		Cabec(cTitulo,"","",nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(QRY->UNIDADE))
	Else
		Cabec(cTitulo,"","",nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
	EndIf
	
	//*************************************************************************************************************
	//Reinicia Contador de Linha e Imprime Dados de Unidade e Curso.
	//*************************************************************************************************************	
	li := 5
	@ li,000 PSay "UNIDADE: " + QRY->( AllTrim(CODLOC) + " - " + AllTrim(DESLOC) )
	li++
	@ li,000 PSay "CURSO VIGENTE: " + QRY->( AllTrim(CODCUR) + " - " + AllTrim(DESCUR) )
	li++
	@ li,000 PSAY __PrtThinLine()
	li++
	@ li,000 PSay "ITEM"
	@ li,008 PSay "DESCRICAO"
	@ li,060 PSay PadL( "PREVISTO", 18 )
	@ li,085 PSay PadL( "REALIZADO", 18 )
	li++
	@ li,000 PSAY __PrtThinLine()				
	
	//*************************************************************************************************************
	//Atualiza Variaveis Controladoras de Quebra.
	//*************************************************************************************************************	
	cUnidade := QRY->CODLOC
	cCodCur  := QRY->CODCUR
	
	//*************************************************************************************************************
	//Enquanto não for Cancelado pelo o Usuario, Nao for Fim der Arquivo e Codigo do Curso + Unidade for o mesmo.
	//*************************************************************************************************************	
	While !lEnd .and. QRY->( !Eof() .and. cUnidade+cCodCur == CODLOC+CODCUR )
		
		IncRegua()
		
		if li > 55
			@ li,000 PSay "Continua..."
			
			If lAcaLogo
				Cabec(cTitulo,"","",nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(QRY->UNIDADE))
			Else
				Cabec(cTitulo,"","",nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
			EndIf
			
			li := 5
			@ li,000 PSay PadL( "...continuação", 220 )
			li++
			li++
			@ li,000 PSay "UNIDADE: " + QRY->( AllTrim(CODLOC) + " - " + AllTrim(DESLOC) )
			li++
			@ li,000 PSay "CURSO VIGENTE: " + QRY->( AllTrim(CODCUR) + " - " + AllTrim(DESCUR) )
			li++		
			@ li,000 PSAY __PrtThinLine()		

			li++
			@ li,000 PSay "ITEM"
			@ li,008 PSay "DESCRICAO"
			@ li,060 PSay PadL( "PREVISTO", 18 )
			@ li,085 PSay PadL( "REALIZADO", 18 )
			li++
			@ li,000 PSAY __PrtThinLine()				
		endif
		
		li++  
		@ li,000 PSay PadR( AllTrim(QRY->ITEM), 6 )
		@ li,008 PSay PadR( AllTrim(QRY->DESITE), 50 )                                                           
		if cMVSimb1$QRY->DESITE                                                                                  
		//**********************************************************************************************************
		//Caso seja Valor Moeda, Imprime o Simbolo Monetario junto ao valor.
		//**********************************************************************************************************
			@ li,060 PSay PadR( Alltrim(cMVSimb1), 4 )+PadL( Alltrim(Transform( QRY->VALPRE, PesqPict("JGV", "JGV_VALPRE") )), 14 )
			@ li,085 PSay PadR( Alltrim(cMVSimb1), 4 )+PadL( Alltrim(Transform( QRY->VALREA, PesqPict("JGV", "JGV_VALREA") )), 14 )
		elseif "%"$QRY->DESITE
		//**********************************************************************************************************
		//Caso seja Valor Percentual, Imprime o Simbolo % junto ao valor.
		//**********************************************************************************************************
			@ li,060 PSay PadL( Alltrim(Transform( QRY->VALPRE, PesqPict("JGV", "JGV_VALPRE") ))+" %", 18 )
			@ li,085 PSay PadL( Alltrim(Transform( QRY->VALREA, PesqPict("JGV", "JGV_VALREA") ))+" %", 18 )
		else
			@ li,060 PSay PadL( Alltrim(Transform( QRY->VALPRE, PesqPict("JGV", "JGV_VALPRE") )), 18 )
			@ li,085 PSay PadL( Alltrim(Transform( QRY->VALREA, PesqPict("JGV", "JGV_VALREA") )), 18 )
		endif
			
		QRY->( dbSkip() )
	End
End

If li != 80
	If lEnd               
		//**********************************************************************************************************
		//Cancelado pelo Operador.
		//**********************************************************************************************************
		@ ++li,001 PSAY STR0003
	Endif
	roda(CbCont,cbtxt,cTamanho)
EnDif

//******************************************************************************************************************
//Se Impressao em Disco, Chama o Gerenciador de Impressao.
//******************************************************************************************************************
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

//******************************************************************************************************************
//Apaga os Arquivos Temporarios.
//******************************************************************************************************************
QRY->( dbCloseArea() )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ AjustaSX1 º Autor ³ Flavia Monzano    º Data ³ 17/06/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cria Perguntas do Relatorio                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAR365                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1( cPerg )

Local aPerg  := {}
Local nInd   := 0
Local nLen   := 0
                  

Aadd(aPerg,{"01","Curso Padrao De    ?","C",06,0,"G","","","","","","","J03"})
Aadd(aPerg,{"02","Curso Padrao Ate   ?","C",06,0,"G","","","","","","","J03"})
Aadd(aPerg,{"03","Area De            ?","C",06,0,"G","","","","","","","JAG"})
Aadd(aPerg,{"04","Area Ate           ?","C",06,0,"G","","","","","","","JAG"})
Aadd(aPerg,{"05","Unidade De         ?","C",06,0,"G","","","","","","","JA3"})
Aadd(aPerg,{"06","Unidade Ate        ?","C",06,0,"G","","","","","","","JA3"})    
Aadd(aPerg,{"07","Periodo Letivo De  ?","C",02,0,"G","","","","","","",""})
Aadd(aPerg,{"08","Periodo Letivo Ate ?","C",02,0,"G","","","","","","",""})
Aadd(aPerg,{"09","Ano Letivo De      ?","C",04,0,"G","","","","","","",""})
Aadd(aPerg,{"10","Ano Letivo Ate     ?","C",04,0,"G","","","","","","",""})
Aadd(aPerg,{"11","Periodo do Ano De  ?","C",02,0,"G","","","","","","",""})
Aadd(aPerg,{"12","Periodo do Ano Ate ?","C",02,0,"G","","","","","","",""})
Aadd(aPerg,{"13","Turno De           ?","C",03,0,"G","","","","","","","F5"})
Aadd(aPerg,{"14","Turno Ate          ?","C",03,0,"G","","","","","","","F5"})

nLen := Len( aPerg )            

SX1->( dbSetOrder(1) )          
                  
for nInd := 1 To nLen        
	if SX1->( ! dbSeek( cPerg + aPerg[nInd,1], .F. ) )
		RecLock( "SX1", .T. )
		SX1->X1_GRUPO	:= cPerg
		SX1->X1_ORDEM	:= aPerg[nInd,1]
		SX1->X1_PERGUNT	:= aPerg[nInd,2]
		SX1->X1_VARIAVL	:= "mv_ch" + if( Val(aPerg[nInd,1]) < 10, Str(Val(aPerg[nInd,1]),1), Lower(chr(55+Val(aPerg[nInd,1]))) )
		SX1->X1_TIPO	:= aPerg[nInd,3]
		SX1->X1_TAMANHO	:= aPerg[nInd,4]
		SX1->X1_DECIMAL	:= aPerg[nInd,5]
		SX1->X1_GSC		:= aPerg[nInd,6]
		SX1->X1_VAR01	:= "mv_par" + aPerg[nInd,1]
		SX1->X1_DEF01	:= aPerg[nInd,7]
		SX1->X1_CNT01	:= aPerg[nInd,8]
		SX1->X1_DEF02	:= aPerg[nInd,9]
		SX1->X1_DEF03	:= aPerg[nInd,10]
		SX1->X1_DEF04	:= aPerg[nInd,11]
		SX1->X1_DEF05	:= aPerg[nInd,12]
		SX1->X1_F3		:= aPerg[nInd,13]
		SX1->( msUnlock() )
	endif
next nInd

Return .T.