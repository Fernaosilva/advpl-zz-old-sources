#include "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSR754S   ºAutor  ³Paulo Carnelossi   º Data ³  21/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Extrato de utilização										  º±±
±±º          ³RDA em determinado periodo			                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSR754S(cCodRda,cLocRda,cDtDe,cDtAte,cGuia,cTipo)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis padroes para todos os relatorios...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL cDesc1    	:= "Este programa tem como objetivo imprimir a relacao de "
LOCAL cDesc2    	:= "autorização de guias ocorridas com os usuarios em determinado periodo."
LOCAL cDesc3    	:= ""
LOCAL cString   	:= "BD6"             

PRIVATE nRel                  
PRIVATE cRdaDe   
PRIVATE cRdaAte  
PRIVATE cDatPDe  
PRIVATE cDatPAte 
PRIVATE nSaIn    
PRIVATE nLiNe    
PRIVATE cCodOpe  
PRIVATE cLocal      
PRIVATE cTamanho	:= "G"  
PRIVATE cTitulo 	:= "Relatorio de Autorizações"
PRIVATE cabec1  	:= "Matricula Nome do Beneficiario                                 Data Proc. Tipo CID     Procedimento        Neg. QTD. Motivo"
PRIVATE cabec2  	:= ""
PRIVATE aReturn 	:= { "Zebrado", 1,"Administracao", 1, 1, 1, "",1 } 
PRIVATE cPerg       := "PL754S"
PRIVATE nomeprog	:= "PLSR754" 
PRIVATE nLastKey	:=0
PRIVATE lCompres    := .F.
PRIVATE lDicion     := .F.
PRIVATE lFiltro     := .T.
PRIVATE lCrystal    := .F.
PRIVATE aOrderns    := {}
PRIVATE aRet 		:= {.T.,""}       
DEFAULT cCodRda		:= ""
DEFAULT cLocRda		:= ""
cLocal := cLocRda
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza variavel														 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nRel := "PLSR754S"+cCodRda+cLocal
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama SetPrint                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nRel := SetPrint(cString,nRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrderns,lCompres,cTamanho,{},lFiltro,lCrystal)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros																 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cCodRda)   
   Return( {.F.,'RDA nao INFORMADA!'} )
EndIf
cRdaDe   := cCodRda
cRdaAte  := cCodRda
cCodOpe  := PLSINTPAD()
cDatPDe  := CTOD(cDtDe)               
cDatPAte := CTOD(cDtAte)
nSaIn    := Val(cGuia)
nLiNe    := Val(cTipo)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura impressora                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetPrintFile(nrel)
SetDefault(aReturn,cString)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ impressão																 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PLSR754Imp(nRel,cString)    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Flush																	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MS_FLUSH()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³PLSR754Imp³ Autor ³ Paulo Carnelossi      ³ Data ³ 07/07/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Impressao relacao de autor. internacao/SADT no periodo      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³PLSR754Imp(lEnd,nRel,cString)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSR754Imp(lEnd,nRel,cString)
LOCAL cbcont
LOCAL cbtxt
LOCAL nTipo
LOCAL cSQL	
LOCAL lTitulo
LOCAL cCodRDA
LOCAL nTotRda	:=0
LOCAL nTotGeral	:=0
LOCAL nQtdAutE	:=0
LOCAL nQtdNegE	:=0
LOCAL nQtdAutC	:=0
LOCAL nQtdNegC	:=0
LOCAL nQtdTAutE	:=0
LOCAL nQtdTNegE	:=0
LOCAL nQtdTAutC	:=0
LOCAL nQtdTNegC	:=0
LOCAL cCodGlo   := ""
LOCAL lConsult  := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
li       := 1
m_pag    := 1

nTipo:=GetMv("MV_COMP")


cSQL := ""
If nSaIn == 1 .OR. nSaIn == 3  // SADT OU Todas
	cSQL += " SELECT 'S' AS TIPO, BEA_CODRDA AS CODRDA, BEA_DATPRO AS DATPRO, BEA_CODLDP, BEA_CODPEG, BEA_NUMGUI, "
	cSQL += " 	BEA_MATRIC AS MATRIC, BEA_TIPREG AS TIPREG, BEA_DIGITO AS DIGITO, "
	cSQL += "	BEA_NOMUSR AS NOMUSR, BEA_CID AS CID, BEA_CANCEL AS CANCEL, "
	cSQL += " 	BE2_CODPRO AS CODPRO, BE2_DESPRO AS DESPRO, BE2_CODPAD AS CODPAD, BE2_SEQUEN AS SEQUEN, BE2_STATUS AS STATUSP, "
	cSQL += " 	BE2_OPEMOV+BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT+BE2_SEQUEN AS CHAVECRI, BE2_QTDPRO AS QTD"
	cSQL += " FROM  "+ RetSQLName("BEA")+", "+RetSQLName("BE2")
	cSQL += " WHERE BEA_FILIAL ='"+xFilial("BEA")+"' "
	cSQL += " AND BEA_OPERDA = '"+cCodOpe+"' "
	cSQL += " AND BEA_CODRDA >= '"+cRdaDe+"' AND BEA_CODRDA <= '"+cRdaAte+"' "
	cSQL += " AND BEA_CODLOC = '"+cLocal+"' "
	cSQL += " AND BEA_DATPRO >= '"+STRTRAN(DTOS(cDatPDe),"/","")+"' AND BEA_DATPRO <= '"+STRTRAN(DTOS(cDatPAte),"/","")+"' "
	cSQL += " AND BEA_LIBERA <> '1' "
	cSQL += " AND "+RetSQLName("BEA")+".D_E_L_E_T_ <> '*' "
	cSQL += " AND BE2_FILIAL = '"+xFilial("BE2")+"' "
	cSQL += " AND BE2_OPEMOV  = BEA_OPEMOV "
	cSQL += " AND BE2_ANOAUT  = BEA_ANOAUT "
	cSQL += " AND BE2_MESAUT  = BEA_MESAUT "
	cSQL += " AND BE2_NUMAUT  = BEA_NUMAUT "
	If nLiNe == 1 // somente liberadas
		cSQL += " AND BE2_STATUS  = '1' "  //1=Autorizada;0=Nao Autorizada 
	ElseIf nLiNe == 2 // somente negadas
		cSQL += " AND BE2_STATUS  = '0' "  
	EndIf
	cSQL += " AND "+RetSQLName("BE2")+".D_E_L_E_T_ <> '*' " 
EndIf	
If nSaIn == 3
   cSQL += " UNION ALL "
EndIf
If nSaIn == 2 .OR. nSaIn == 3  // SADT OU Todas
	cSQL += " SELECT 'I' AS TIPO, BE4_CODRDA  AS CODRDA, BE4_DATPRO AS DATPRO, BE4_CODLDP, BE4_CODPEG, BE4_NUMERO, "
	cSQL += " 	BE4_MATRIC AS MATRIC, BE4_TIPREG AS TIPREG, BE4_DIGITO AS DIGITO, "
	cSQL += " 	BE4_NOMUSR AS NOMUSR, BE4_CID AS CID, BE4_CANCEL AS CANCEL, "
	cSQL += " 	BEJ_CODPRO AS CODPRO, BEJ_DESPRO AS DESPRO, BEJ_CODPAD AS CODPAD, BEJ_SEQUEN AS SEQUEN, BEJ_STATUS AS STATUSP, "
	cSQL += " 	BEJ_CODOPE+BEJ_ANOINT+BEJ_MESINT+BEJ_NUMINT+BEJ_SEQUEN AS CHAVECRI, BEJ_QTDPRO AS QTD"
	cSQL += " FROM "+RetSQLName("BE4")+", "+RetSQLName("BEJ")
	cSQL += " WHERE BE4_FILIAL ='"+xFilial("BE4")+"' "
	cSQL += " AND BE4_SITUAC = '1' "
	cSQL += " AND BE4_CODOPE = '"+cCodOpe+"' "
	cSQL += " AND BE4_CODRDA >= '"+cRdaDe+"' AND BE4_CODRDA <= '"+cRdaAte+"' "
	cSQL += " AND BE4_CODLOC = '"+cLocal+"' "
	cSQL += " AND BE4_DATPRO >= '"+STRTRAN(DTOS(cDatPDe),"/","")+"' AND BE4_DATPRO <= '"+STRTRAN(DTOS(cDatPAte),"/","")+"' "
	cSQL += " AND "+RetSQLName("BE4")+".D_E_L_E_T_ <> '*'  "
	cSQL += " AND BEJ_FILIAL ='"+xFilial("BEJ")+"' "
	cSQL += " AND BEJ_CODOPE = BE4_CODOPE "
	cSQL += " AND BEJ_ANOINT = BE4_ANOINT "
	cSQL += " AND BEJ_MESINT = BE4_MESINT "
	cSQL += " AND BEJ_NUMINT = BE4_NUMINT "
	If nLiNe == 1 // somente liberadas
		cSQL += " AND BEJ_STATUS = '1' "
	ElseIf nLiNe == 2 // somente negadas
		cSQL += " AND BEJ_STATUS = '0' "
	EndIf
	cSQL += " AND "+RetSQLName("BEJ")+".D_E_L_E_T_ <> '*'  "
EndIf	
cSQL += " ORDER BY 2, 3 "
PLSQuery(cSQL,"cArqTrab")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno																	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cArqTrab->(Eof()) 
	aRet := {.F.,"Não existe movimentação"}
	cArqTrab->(DbCloseArea())
	Return(aRet)
EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata se nao existir registros...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTrab->(DbGoTop())
nTotGeral := 0
nQtdTAutE := 0 
nQtdTNegE := 0 
nQtdTAutC := 0 
nQtdTNegC := 0 
While !cArqTrab->(Eof())
	cCodRDA  := cArqTrab->(CODRDA)
	lTitulo  := .T.
	nTotRda  := 0
	nQtdAutE := 0
	nQtdAutC := 0
	nQtdNegE := 0
	nQtdNegC := 0
	While !cArqTrab->(Eof())  .And. cArqTrab->CODRDA == cCodRDA
		If li == 1                               
		   @li,000 PSAY Replicate("-",220)
		   li++
		   @ li, 000 PSAY Space( (132-Len(cTitulo))/2 ) + cTitulo
		   li++
		   @li,000 PSAY Replicate("-",220)
		   li++
		   @ li, 000 PSAY "Periodo de.: "+DTOC(cDatPDe) +" a "+DTOC(cDatPAte)
		   li++
		   @ li, 000 PSAY "Operadora..: "+cCodOpe+" - "+ Padr(Posicione("BA0",1,xFilial("BA0")+cCodOpe,"BA0_NOMINT"),45)
		   li++
		   @li,000 PSAY Replicate("-",220)
		   li++
		   @ li, 000 PSAY cabec1
		   li++
		   @li,000 PSAY Replicate("-",220)
		   li++
		   lTitulo := .T.
		EndIf
		If lTitulo
			@ li, 000 PSAY "RDA : "+cArqTrab->CODRDA +" - "+ Padr(Posicione("BAU",1,xFilial("BAU")+cCodRDA,"BAU_NOME"),40)
			li+=2
			lTitulo := .F.
		EndIf
		lConsult := PLSISCON(cArqTrab->CODPAD,cArqTrab->CODPRO)
		@li,000 PSAY cArqTrab->(MATRIC+"."+TIPREG+'-'+DIGITO)
		@li,012 PSAY Padr(cArqTrab->NOMUSR,50)
		@li,063 PSAY StoD(cArqTrab->DATPRO)
		@li,074 PSAY cArqTrab->TIPO
		@li,079 PSAY cArqTrab->CID
		@li,088 PSAY If(lConsult,'Consulta ->','Proc. ----->')+Trim(cArqTrab->CODPRO)//+"-"+Padr(cArqTrab->DESPRO,25)
		@li,108 PSAY If(cArqTrab->STATUSP == '0', "S", "N")//1=Autorizada;0=Nao Autorizada
		@li,114 PSAY cArqTrab->QTD
		
        cCodGlo := "Critica nao encontrada"
		If cArqTrab->STATUSP == '0'
		    If cArqTrab->TIPO = 'S'
		       BEG->(DbSetOrder(1))
		       If BEG->( MsSeek(xFilial("BEG")+cArqTrab->CHAVECRI) )
			       While !BEG->(Eof()) .And. BEG->(BEG_OPEMOV+BEG_ANOAUT+BEG_MESAUT+BEG_NUMAUT+BEG_SEQUEN) == cArqTrab->CHAVECRI
			       	  If !Empty(BEG->BEG_CODGLO) .And. cCodGlo <> BEG->BEG_CODGLO
					      @li,118 PSAY BEG->(BEG_CODGLO+"-"+Padr(BEG_DESGLO,TamSx3("BEG_DESGLO")[1]))
				          li++       
	          	          cCodGlo := BEG->BEG_CODGLO
				      EndIf    
		  		      BEG->(dbSkip())
				   EndDo
			   Else 
                  If cArqTrab->CANCEL == '1' 
                      cCodGlo := "Atendimento cancelado"
		          EndIf
			      @li,118 PSAY cCodGlo
		          li++       
			   EndIf		   
		    Else
		  	   BEL->(DbSetOrder(1))
		       If BEL->( MsSeek(xFilial("BEL")+cArqTrab->CHAVECRI) )
			       While !BEL->(Eof()) .And. BEL->(BEL_CODOPE+BEL_ANOINT+BEL_MESINT+BEL_NUMINT+BEL_SEQUEN) == cArqTrab->CHAVECRI
			       	  If !Empty(BEL->BEL_CODGLO) .And. cCodGlo <> BEL->BEL_CODGLO
					      @li,118 PSAY BEL->(BEL_CODGLO+"-"+Padr(BEL_DESGLO,TamSx3("BEL_DESGLO")[1]))
				          li++
	          	          cCodGlo := BEL->BEL_CODGLO
				      EndIf    
		  		      BEL->(dbSkip())
				   EndDo
			   Else 
			      If cArqTrab->CANCEL == '1' 
                      cCodGlo := "Atendimento cancelado"
		          EndIf 
			      @li,118 PSAY cCodGlo
		          li++       
			   EndIf		   	   
		    EndIf                                                   
		    If lConsult
				nQtdNegC  := nQtdNegC + cArqTrab->QTD
				nQtdTNegC := nQtdTNegC + cArqTrab->QTD
			Else
				nQtdNegE  := nQtdNegE + cArqTrab->QTD
				nQtdTNegE := nQtdTNegE + cArqTrab->QTD
			EndIf	
		Else	
		    If lConsult
				nQtdAutC  := nQtdAutC + cArqTrab->QTD
				nQtdTAutC := nQtdTAutC + cArqTrab->QTD
			Else
				nQtdAutE  := nQtdAutE + cArqTrab->QTD
				nQtdTAutE := nQtdTAutE + cArqTrab->QTD
			EndIf		
		EndIf
		li++ 
		nTotRda++
		nTotGeral++
		cArqTrab->(dbSkip())
	EndDo
	li++
	@li,000 PSAY 	"Qtd. Iten(s):"+Transform(nTotRda,"9,999")+Space(2)+;
					"Qtd. Consulta(s) Aut.:"+Transform(nQtdAutC,"9,999")+Space(2)+"Neg.:"+Transform(nQtdNegC,"9,999")+Space(4)+;
					"Qtd. Proc.(s) Aut.:"+Transform(nQtdAutE,"9,999")+Space(2)+"Neg.:"+Transform(nQtdNegE,"9,999")
    li++                                        
	@li,000 PSAY Replicate("-",220)
	li+=2
EndDo     
li+=2
@li,000 PSAY 	"Qtd Total de Iten(s):"+Transform(nTotGeral,"9,999")+Space(2)+;
				"Qtd Total Consulta(s) Aut.:"+Transform(nQtdTAutC,"9,999")+Space(2)+"Neg.:"+Transform(nQtdTNegC,"9,999")+Space(4)+;
				"Qtd Total Proc.(s) Aut.:"+Transform(nQtdTAutE,"9,999")+Space(2)+"Neg.:"+Transform(nQtdTNegE,"9,999")
li++

Set Printer To

cArqTrab->(DbCloseArea())

Return
