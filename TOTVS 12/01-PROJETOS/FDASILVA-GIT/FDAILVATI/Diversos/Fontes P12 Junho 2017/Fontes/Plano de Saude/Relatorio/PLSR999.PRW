#include "PROTHEUS.CH" 
#include "PLSR999.CH" 

/*/  
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSR999    ºAutor  ³RDS                º Data ³  14/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Limite de Utilizacoes por Usuario                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Plano de Saude - PLS                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSR999() 
 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define Variaveis                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local wnrel
	Local cDesc1 	 := STR0001 //"Impressao de Limites de Utilizacao por Beneficiario"
	Local cDesc2 	 := ""
	Local cDesc3 	 := ""
	Local cString 	 := "BD6"
	Local tamanho 	 := "M"
	
	Public cMatric    := ""
	Public aProcPad   := {}   
	Public nProcPad   := 0
	
	Public cNomUsr   := ""
	Public dAdesao   := CTOD("  /  /    ")
    Public dDataDe   := CTOD("  /  /    ")
	Public dDataAte  := CTOD("  /  /    ")
	
	Private cTitulo	:= STR0002 //"LIMITE DE UTILIZACOES POR BENEFICIARIO"
	Private aReturn := { "Zebrado", 1,"Administracao", 1, 1, 1, "",1 }
	Private cPerg   := "PLR999"
	Private nomeprog:= "PLSR999" 
	Private nLastKey:=0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Env ia controle para a funcao SETPRINT                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	wnrel := "PLSR999"
	
	CriaSX1()
	
	Pergunte(cPerg,.F.)      
	
	wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,"",,tamanho,,.F.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acessa parametros do relatorio...                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cMatric    := mv_par01   // Parametro a ser verificado.
	
	If nLastKey == 27
	   Return
	End
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Configura impressora (padrao)                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SetDefault(aReturn,cString) 
	
	If nLastKey == 27
	   Return ( NIL )
	End
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Emite relat¢rio                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	RptStatus({|lEnd| PLSR999Imp(@lEnd,wnRel,cString)},cTitulo)
	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³PLSR999Imp³ Autor ³ RDS                   ³ Data ³ 14/10/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Impressao 											       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³PLSR999Imp(lEnd,wnRel,cString)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function PLSR999Imp(lEnd,wnRel,cString)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define variaveis...                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local cbcont,cbtxt
	Local cSQL
	Local cArqTrab1 := CriaTrab(nil,.F.)   // Tabela Padrao 
	Local tamanho:= "M"
	
	Local cCodTab
	Local cTipoPer
	Local nQtdProc
	Local cCodProc
    Local cDesProc
	Local nCarProc	
	Local nQtdMov
	Local i
	Local nDia
	Local nMes
	Local nAno                  
	Local dNovaData
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cbtxt    := SPACE(10)
	cbcont   := 0
	li       := 100
	m_pag    := 1
	
	nTipo:=GetMv("MV_COMP")
	                                        
    dbSelectArea("BA1")
	BA1->( dbSetorder(2) ) 
    ("BA1")->(DbGoTop())	
    
	If BA1->(DbSeek(xFilial("BA1")+cMatric))
	   cNomUsr   := Alltrim(BA1->BA1_NOMUSR)
	   dAdesao   := BA1->(BA1_DATINC)
 	Endif
 	
	// Inicia join Procura Procedimentos Padrao c/ Movimento de Contas Medicas
	dbSelectArea("BR8")    
	BR8->( dbSetorder(6) ) 
    ("BR8")->(DbGoTop())
	
    cSQL := "SELECT A.BR8_CODPAD, A.BR8_CODPSA, A.BR8_QTD, A.BR8_QTDLI, B.BD6_QTDPRO, B.BD6_DESPRO "
	cSQL += "FROM " + RetSQLName("BR8")+ " A LEFT JOIN " + RetSQLName("BD6") +  " B ON "
	cSQL += "A.BR8_FILIAL = B.BD6_FILIAL "
  	cSQL += "WHERE B.BD6_FILIAL  = '" + xFilial("BD6") + "' AND " 
    cSQL += "A.BR8_QTDLI > 0 AND "  	
  	cSQL += "A.BR8_CODPSA = B.BD6_CODPRO AND "
    cSQL += "B.BD6_OPEUSR+B.BD6_CODEMP+B.BD6_MATRIC+B.BD6_TIPREG  = '" + cMatric + "' AND "
	cSQL += "B.BD6_SITUAC = '1'  AND " 
	cSQL += "B.BD6_FASE IN (3,4) AND "
 	cSQL += "A.D_E_L_E_T_ <> '*' AND "
 	cSQL += "B.D_E_L_E_T_ <> '*' " 
 	cSQL += "ORDER BY B.BD6_DATPRO"
	
	PLSQuery(cSQL,cArqTrab1)
		
	cCodTab   := ""   // Codigo Tabela Padrao
	cTipoPer  := "3"  // Periodo em meses "3"
	nQtdProc  := 0    // Qtd do Procedimento Padrao
	cCodProc  := ""   // Codigo do Procedimento Padrao
    cDesPro1c := ""   // Descricao do Procedimento
	nCarProc  := 0    // Periodo Procedimento Padrao
	nQtdmov   := 0    // Qtd Utilizada (Movimento)

	dbSelectArea(cArqTrab1) 	
	(cArqTrab1)->(DbGoTop())
	
	Do While ! EOF()
	
	 	// Data de Inclusao do Beneficiario
       dDataDe  := dAdesao

	   cCodTab  := (cArqTrab1)->BR8_CODPAD
       cCodProc := (cArqTrab1)->BR8_CODPSA
	   cDesProc := (cArqTrab1)->BD6_DESPRO
	   nQtdProc := (cArqTrab1)->BR8_QTD
	   nCarProc := (cArqTrab1)->BR8_QTDLI
	   nQtdMov  := (cArqTrab1)->BD6_QTDPRO
	   
 	   // Calcula/Procura Data Final
	   
       Do While .T.
              
          nDia := Day(dDataDe)
          nMes := Month(dDataDe) 
          nAno := Year(dDataDe)
                 
          For i := 1 to nCarProc
              nMes++
              If nMes = 13
                 nAno++
                 nMes := 1
              Endif   
          Next               
                 
          nDia := RIGHT("00"+LTRIM(STR(nDia,2)),2)
                
          dNovaData := Ctod(nDia+"/"+STR(nMes,2)+"/"+STR(nAno,4))
          If Empty(dNovaData)
             dNovaData := LASTDAY( Ctod("01/"+STR(nMes,2)+"/"+STR(nAno,4)) )
          Endif        
       
          If dNovaData > dDataBase
             dDataAte := dNovaData
             Exit
          Else    
             dDataDe  := dNovaData
          Endif            
                 
       Enddo      
       
	   // Alimenta informacoes
	   aAdd( aProcPad, { ;
  			cCodTab																, ; 
			cTipoPer															, ;
			cCodProc															, ;
			cDesProc															, ; 
			nCarProc															, ;
			nQtdProc															, ; 
			dDataDe 															, ; 
			dDataAte															, ; 
			nQtdMov																, ;
			(nQtdProc - nQtdMov)  												} )
	   
	   (cArqTrab1)->(DbSkip())
	   
	   dDataAte := CTOD("  /  /    ")
	   
	Enddo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime Matrícula e Nome Usuário                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
	
    Private cabec1  := " "+STR0003+"..........: " + cMatric + "     "+STR0004+"...: " + Dtoc(dAdesao) //" Matricula" + "Data de Adesao"
	Private cabec2  := " "+STR0005+"....: " + cNomUsr	//"Nome Usuario(a)"     
	
   	nProcPad := Len(aProcPad)
   	
   	For i := 1 to nProcPad
   	
	    IF li > 58
    	   cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
    	   @ li,001 PSAY STR0006+"                                                        "+STR0007+"          "+STR0008+"                             "  //"Procedimento" +"Periodo"+"Intervalo"
		   li++
           @ li,001 PSAY STR0009+"            "+STR0010+"                                         "+STR0011+"  "+STR0012+"   "+STR0013+"         "+STR0014+"         "+STR0015+"   "+STR0016 //"Codigo"+"Descricao"+"(Meses)"+"Qtd"+"De"+"Ate"+"Utilizado"+"Saldo"
 	       li++
	       @ li,001 PSAY Repl("-",131)	 
	       li++
		End
		               
		@ li, 001       Psay aProcPad[i][03]
		@ li, pcol()+2  Psay aProcPad[i][04]
		@ li, pcol()+3  Psay TRANSFORM(aProcPad[i][05],"@R 999")
		@ li, pcol()+3  Psay TRANSFORM(aProcPad[i][06],"@R 999")
		@ li, pcol()+3  Psay DTOC(aProcPad[i][07])
		@ li, pcol()+1  Psay DTOC(aProcPad[i][08])              
		@ li, pcol()+8  Psay TRANSFORM(aProcPad[i][09],"@R 999")
		@ li, pcol()+5  Psay TRANSFORM(aProcPad[i][10],"@R 999")
	    li++			
		
   	Next 
   	    
	IF li != 80
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime rodape do relatorio...                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		roda(cbcont,cbtxt,tamanho)
	End
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Recupera a Integridade dos dados                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(cArqTrab1)
	dbCloseArea()
	
	dbSelectArea("BD6")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Libera impressao                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Set Device To Screen
	
	If aReturn[5] = 1
   		Set Printer To
		dbCommitAll()
   		OurSpool(wnrel)
	Endif

	MS_FLUSH()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fim do Relat¢rio                                                         ³	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
Return    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ CriaSX1   ³ Autor ³ Angelo Sperandio     ³ Data ³ 03.02.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Atualiza SX1                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

Static Function CriaSX1()

Local aRegs	:=	{}

aadd(aRegs,{cPerg,"01",STR0017,"","","mv_ch2","C", 16,0,0,"G",""           ,"mv_par11",""            	,"","","","",""               	,"","","","",""              ,"","","","",""       ,"","","","","","","","","BTSPLS"   ,""}) //"Matricula ?     "

PlsVldPerg( aRegs )
    
Return
