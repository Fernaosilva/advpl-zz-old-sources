STATIC m_pag      := 01

#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³PLSR675   º Autor ³ Daher	             º Data ³  25/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ 															  º±±
±±º          ³ 				 											  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSR675


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1       := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2       := "de acordo com os parametros informados pelo usuario."
Local cDesc3       := "Relatórios de Serviços Prestados"
Local cPict        := ""
Local titulo       := "Relatórios de Serviços Prestados"
Local nLin         := 80

Local imprime      := .T.
Local Cabec1       := "Nome do Paciente                                    Nome Titular                                     Matricula         Empresa                                                             Plano"
Local Cabec2       := "N.Peg   N.Guia   Codigo/Nome da Rda                              Especialidade                            Local Atendimento                        CID "
Local Cabec3       := "                   Codigo Proc.     Descricao Procedimento                                      Qtd             Vlr. / CH           VLR US              Valor Real"
Local Cabec4       := " Nome do Paciente                                   Data     N. Peg   N. Guia     Valor Real"

Private aOrd       := {"Empresa + Contrato + Nome do Paciente","RDA + Data de Atendimento + Alfabetica","Contrato + SubContrato + Nome Paciente","Data de Atendimento + Alfabetica"}
Private lEnd       := .F.
Private lAbortPrint:= .F.
Private limite     := 220
Private tamanho    := "G"
Private nomeprog   := "PLRS675" // Coloque aqui o nome do programa para impressao no cabecalho
Private cPerg      := "PLR675"
Private nTipo      := 18
Private aReturn    := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey   := 0
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private wnrel      := "PLSR675" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString := "BD6"

dbSelectArea("BD6")
dbSetOrder(1)

CriaSx1()
Pergunte(cPerg,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RunReport(Cabec1,Cabec2,Cabec3,Titulo,nLin,Cabec4) },Titulo)
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ Daher              º Data ³  25/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunReport(Cabec1,Cabec2,Cabec3,Titulo,nLin,Cabec4)

Local nOrdem   := aReturn[8]
Local lanalitico
Local cSql     := " "
Local cBD6Name := RetSqlName("BD6")
Local _cNome   := ""
Local _cNomTit := ""
Local _cTotCnt := 0
Local _nTotSub := 0
Local _nTotCont:= 0
Local nLinOLD  := 0
Local _cInterc := ""
Local _cCodGui := ""
Local _cConEmp := ""
Local _cSubCon := ""
Local aGuias   := {}
lanalitico:= Iif(MV_PAR01 == 1, .T.,.F.)
m_pag := 01
DbSelectArea(cString)

cSql:= "SELECT BD6_FILIAL,BD6_OPEUSR,BD6_CODEMP,BD6_MATRIC,BD6_TIPREG,BD6_CODOPE,BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,"
cSql+= "       BD6_NOMUSR,BD6_DATPRO,BD6_SITUAC,BD6_FASE,BD6_CODRDA,BD6_CODESP,BD6_CID,BD6_CONEMP,BD6_SUBCON,BD6_VERCON,"
cSql+= "       BD6_VERSUB,BD6_CODPLA,BD6_MATANT,BD6_DESPRO,BD6_QTDPRO,BD6_VLRTPF,BD6_DESLOC,BD6_NOMRDA,BD6_ORIMOV,BD6_SEQUEN, "
cSql+= "       BD6_CODPRO,BD6_DESPRO,BD6_STATUS,BD6_ANOPAG,BD6_MESPAG,BD6_SEQPF "

cSql+= "FROM "+cBD6Name+" "
cSql+= "WHERE BD6_FILIAL = '"+xFilial("BD6")+"' "

cSql+= "  AND BD6_CODESP BETWEEN '"+MV_PAR10+"' AND '"+MV_PAR11+"'"
cSql+= "  AND BD6_CODLOC BETWEEN '"+MV_PAR12+"' AND '"+MV_PAR13+"'"
cSql+= "  AND BD6_CODEMP BETWEEN '"+MV_PAR15+"' AND '"+MV_PAR16+"'"
cSql+= "  AND BD6_CONEMP BETWEEN '"+MV_PAR17+"' AND '"+MV_PAR18+"'"
cSql+= "  AND BD6_SUBCON BETWEEN '"+MV_PAR19+"' AND '"+MV_PAR20+"'"
cSql+= "  AND BD6_CODPLA BETWEEN '"+MV_PAR21+"' AND '"+MV_PAR22+"'"
cSql+= "  AND BD6_CODPRO BETWEEN '"+MV_PAR23+"' AND '"+MV_PAR24+"'"
cSql+= "  AND BD6_DATPRO BETWEEN '"+DTOS(MV_PAR04)+"' AND '"+DTOS(MV_PAR05)+"'"
cSql+= "  AND BD6_CODRDA BETWEEN '"+MV_PAR06+"'   AND '"+MV_PAR07+"'"
cSql+= "  AND ( (BD6_MESPAG = '"+MV_PAR02+"' AND BD6_ANOPAG = '"+MV_PAR03+"') OR"
 
cAux := PLSDIMAM(MV_PAR03,MV_PAR02,"0")
cSql+= "  (BD6_MESPAG = '"+Subs(cAux,5,2)+"' AND BD6_ANOPAG = '"+Subs(cAux,1,4)+"') OR"
  
cAux := PLSDIMAM(Subs(cAux,1,4),Subs(cAux,5,2),"0")
cSql+= "  (BD6_MESPAG = '"+Subs(cAux,5,2)+"' AND BD6_ANOPAG = '"+Subs(cAux,1,4)+"') OR"
  
cAux := PLSDIMAM(Subs(cAux,1,4),Subs(cAux,5,2),"0")
cSql+= "  (BD6_MESPAG = '"+Subs(cAux,5,2)+"' AND BD6_ANOPAG = '"+Subs(cAux,1,4)+"') OR"
 
cAux := PLSDIMAM(Subs(cAux,1,4),Subs(cAux,5,2),"0")
cSql+= "  (BD6_MESPAG = '"+Subs(cAux,5,2)+"' AND BD6_ANOPAG = '"+Subs(cAux,1,4)+"') OR"
 
cAux := PLSDIMAM(Subs(cAux,1,4),Subs(cAux,5,2),"0")
cSql+= "  (BD6_MESPAG = '"+Subs(cAux,5,2)+"' AND BD6_ANOPAG = '"+Subs(cAux,1,4)+"') )"
 

If MV_PAR26 = 1
	cSql+= "  AND BD6_FASE = '1'"
ElseIf MV_PAR26 = 2
	cSql+= "  AND BD6_FASE = '2'"
ElseIf MV_PAR26 = 3
	cSql+= "  AND BD6_FASE = '3'"
Elseif MV_PAR26 = 4
	cSql+= "  AND BD6_FASE = '4'"
Elseif MV_PAR26 = 5
	cSql+= "  AND (BD6_FASE = '3' OR BD6_FASE = '4') "
EndIf

If MV_PAR25 = 1
	cSql+= "  AND BD6_SITUAC = '1'"
ElseIf MV_PAR25 = 2
	cSql+= "  AND BD6_SITUAC = '2'"
ElseIf MV_PAR25 = 3
	cSql+= "  AND BD6_SITUAC = '3'"
EndIf      

If MV_PAR27 = 1
	cSql+= ""
ElseIf MV_PAR27 = 2
	cSql+= "  AND BD6_BLOCPA <> '1'"
Endif  

If MV_PAR28 = 2
	cSql+= "  AND BD6_SEQPF <> '      '"
ElseIf MV_PAR28 = 3
	cSql+= "  AND BD6_SEQPF = '      '"
Endif             

If MV_PAR29 = 1  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ BDH'S COBRADOS													     	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cSql += " AND BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_ANOPAG+BD6_MESPAG+BD6_SEQPF IN"
	cSql += " (SELECT BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT+BDH_SEQPF "
	cSql += " FROM "+RetSqlName("BDH")+" "
	cSql += " WHERE "                 
	cSql += " BDH_FILIAL = BD6_FILIAL AND "
	cSql += " BDH_CODINT = BD6_OPEUSR AND "
	cSql += " BDH_CODEMP = BD6_CODEMP AND "
	cSql += " BDH_MATRIC = BD6_MATRIC AND "
	cSql += " BDH_TIPREG = BD6_TIPREG AND "
	cSql += " BDH_ANOFT  = BD6_ANOPAG AND "
	cSql += " BDH_MESFT  = BD6_MESPAG AND "
	cSql += " BDH_SEQPF  = BD6_SEQPF  AND "
	cSql += " BDH_NUMFAT <> '          ' )"
ElseIf MV_PAR29 = 2 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³  NAO COBRADOS													     	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cSql += " AND BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_ANOPAG+BD6_MESPAG+BD6_SEQPF NOT IN"
	cSql += " (SELECT BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT+BDH_SEQPF "
	cSql += " FROM "+RetSqlName("BDH")+" "
	cSql += " WHERE "                 
	cSql += " BDH_FILIAL = BD6_FILIAL AND "
	cSql += " BDH_CODINT = BD6_OPEUSR AND "
	cSql += " BDH_CODEMP = BD6_CODEMP AND "
	cSql += " BDH_MATRIC = BD6_MATRIC AND "
	cSql += " BDH_TIPREG = BD6_TIPREG AND "
	cSql += " BDH_ANOFT  = BD6_ANOPAG AND "
	cSql += " BDH_MESFT  = BD6_MESPAG AND "
	cSql += " BDH_SEQPF  = BD6_SEQPF  AND "
	cSql += " BDH_NUMFAT <> '          '   )"
Endif           

cSql+= "  AND "+cBD6Name+".D_E_L_E_T_ = ' '"  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se houver filtro executa parse para converter expressoes adv para SQL    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! Empty(aReturn[7])
	cSQL += " AND " + PLSParSQL(aReturn[7])
Endif
If lAnalitico
	If nOrdem == 1
		cSql+= " ORDER BY BD6_CODEMP,BD6_CONEMP,BD6_VERCON,BD6_NOMUSR,BD6_DATPRO,BD6_CODPEG,BD6_NUMERO"
	ElseIf nOrdem == 2
		cSql+= " ORDER BY BD6_CODRDA,BD6_NOMUSR,BD6_DATPRO,BD6_CODPEG,BD6_NUMERO"
	ElseIf nOrdem == 3
		cSql+= " ORDER BY BD6_CODEMP,BD6_CONEMP,BD6_VERCON,BD6_SUBCON,BD6_VERSUB,BD6_NOMUSR,BD6_DATPRO,BD6_CODPEG,BD6_NUMERO"
	Else
		cSql+= " ORDER BY BD6_DATPRO,BD6_NOMUSR,BD6_CODRDA,BD6_CODPEG,BD6_NUMERO"
	EndIf
Else
	cSql+= " ORDER BY BD6_CODEMP,BD6_CONEMP,BD6_VERCON,BD6_NOMUSR,BD6_DATPRO,BD6_CODPEG,BD6_NUMERO"
EndIf         

cSQL := PLSAvaSQL(cSQL)
PlsQuery(cSql, "TRBBD6")

DbSelectArea("TRBBD6")

//--GROUP BY BD5_CODLDP,BD5_CODPEG,BD5_CODRDA
nTot := 0     
TRBBD6->(DBEval( { | | nTot++ }))
SetRegua(nTot)

TRBBD6->(dbGoTop())

_cSubCon:= TRBBD6->(BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)
_cConEmp:= TRBBD6->(BD6_CODEMP+BD6_CONEMP+BD6_VERCON)

While TRBBD6->(!EOF())                             
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona os arquivos necessarios								    |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(TRBBD6->(BD6_NOMUSR))
	ProcessMessage()
	
	BA3->(DbSetOrder(1))
	BA3->(MsSeek(xFilial("BA3")+TRBBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC)))
    
	BA1->(DbSetOrder(2))
	BA1->(MsSeek(xFilial("BA1")+TRBBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))

    If !Empty(BA1->BA1_CODPLA)
	    cCodPla := BA1->BA1_CODPLA
	Else
	    cCodPla := BA3->BA3_CODPLA
	EndIf    
	BT5->(DbSetOrder(1))
    BT5->(MsSeek(xFilial("BT5")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON)))
    
    BQC->(DbSetOrder(1))
    BQC->(MsSeek(xFilial("BQC")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB)))
    
    BAQ->(DbSetOrder(1))
    BAQ->(MsSeek(xFilial("BAQ")+TRBBD6->(BD6_CODESP+BD6_CODRDA)))
    
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Comeca de fato o relatorio...                             			³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_cMatric  := TRBBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)
	_cInterc:= Posicione("BT5",1,xFilial("BT5")+TRBBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON),"BT5_INTERC")
	lFirst  := .T.
	  
	If !Empty(BA1->BA1_NOMTIT)
		_cNomTit:= BA1->BA1_NOMTIT
	Else
		_cNomTit:= BA1->BA1_NOMUSR
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAbortPrint
		@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao do cabecalho do relatorio. . .                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
	If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
		
		R003Cab(Titulo,Cabec1,Cabec2,Cabec3,NomeProg,Tamanho,nTipo,lAnalitico,Cabec4,nOrdem)
		nLin := 11
		If lAnalitico
			@nLin,00 PSAY TRBBD6->BD6_NOMUSR+" "+_cNomTit+" "+ IIf(_cInterc <> "1",Transform(TRBBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG),;
				  		  "@R 9999.9999.999999.99"),Padr(TRBBD6->BD6_MATANT,25))+" "+BQC->BQC_DESCRI+" "+cCodPla 
			nLin++
		Else
			@nLin,00 PSAY Padr(TRBBD6->BD6_NOMUSR,50)+" "
		EndIf
	Endif   

	While TRBBD6->(!EOF()) .AND. _cMatric  == TRBBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se nao eh para imprimir as cobradas. . .                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If _cCodGui <> TRBBD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
			If lAnalitico
				@nLin,00 PSAY TRBBD6->BD6_CODPEG+" "+TRBBD6->BD6_NUMERO+" "+TRBBD6->BD6_CODRDA+"-"+TRBBD6->BD6_NOMRDA+" "+BAQ->BAQ_DESCRI+;
				" "+TRBBD6->BD6_DESLOC+Iif(MV_PAR14=1,TRBBD6->BD6_CID,Space(04)) 
				nLin++
			Else
				If lFirst
					@nLin,52 PSAY DTOC(TRBBD6->BD6_DATPRO)+" "+TRBBD6->BD6_CODPEG+" "+TRBBD6->BD6_NUMERO
					lFirst:=.F.
				Else
					@nLin,00 PSAY Padr(TRBBD6->BD6_NOMUSR,50)+" "
					@nLin,52 PSAY DTOC(TRBBD6->BD6_DATPRO)+" "+TRBBD6->BD6_CODPEG+" "+TRBBD6->BD6_NUMERO
				EndIf
			EndIf
			_cCodGui:= TRBBD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
		EndIf
		If lAnalitico
			  BD7->(DbSetOrder(1))
              If BD7->(MsSeek(xFilial("BD7")+TRBBD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
              	While !BD7->(Eof()) .and. TRBBD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN) == ;
              								  BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
              	            
			            @nLin,00 PSAY Space(11)+DTOC(TRBBD6->BD6_DATPRO)+" "+TRBBD6->BD6_CODPRO+" "+TRBBD6->BD6_DESPRO+" "+TRANSFORM(TRBBD6->BD6_QTDPRO,;
						"@E 99,999,999.99")+" "+BD7->BD7_CODUNM+" "+IIF(Alltrim(BD7->BD7_TPCOPF) == 'R$',TRANSFORM(1,"@E 99,999,999.99"),;
						TRANSFORM(BD7->BD7_RFTDEC,"@E 99,999,999.99"))+" "+BD7->BD7_UNITDE+" "+TRANSFORM(BD7->BD7_COEFPF,;
						"@E 99,999,999.99")+" "+BD7->BD7_TPCOPF+" "+TRANSFORM(BD7->BD7_VLRTPF,"@E 99,999,999.99")+" "+TRBBD6->(BD6_ANOPAG+BD6_MESPAG)+' '+UPPER(X3COMBO("BD6_FASE",TRBBD6->BD6_FASE))  
      					
      					nLin++ // Avanca a linha de impressao
              		BD7->(DbSkip())
              	Enddo
              Endif
		EndIf
		_cTotCnt+= TRBBD6->BD6_VLRTPF
		If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
			R003Cab(Titulo,Cabec1,Cabec2,Cabec3,NomeProg,Tamanho,nTipo,lAnalitico,Cabec4,nOrdem)
			nLin := 11
			If lAnalitico
				@nLin,00 PSAY TRBBD6->(BD6_NOMUSR)+" "+_cNomTit+" "+ IIf(_cInterc <> "1",Transform(TRBBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG),;
				"@R 9999.9999.999999.99"),Padr(TRBBD6->BD6_MATANT,25))+" "+BQC->BQC_DESCRI+" "+cCodPla
				nLin++
			EndIf
		Endif
		If Ascan(aGuias,{ | x |  x[1] == TRBBD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO) }) == 0
    		aadd(aGuias,{TRBBD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
    	Endif 
		TRBBD6->(dbSkip()) // Avanca o ponteiro do registro no arquivo
	EndDo
	
	_nTotSub  += _cTotCnt
	_nTotCont += _cTotCnt
	
	If lAnalitico
		If _cMatric  <> TRBBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)
			_cMatric  := TRBBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)
			@nLin,121 PSAY "Valor Total da Conta ->" + Transform(_cTotCnt,"@E 99,999,999.99")
			nLin    +=2
			_cTotCnt:= 0
			If nOrdem == 3
				If  _nTotSub > 0  .And.  TRBBD6->(BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB) <> _cSubCon
					@nLin,130 PSAY "Valor Total do SubCon   ->" + Transform(_nTotSub,"@E 999,999,999.99")
					nLinOLD:= nLin
					nLin:= 80
					_cSubCon:= TRBBD6->(BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)
					_nTotSub:= 0
				EndIf
			Else
				nLinOLD:= nLin
			EndIf
			
			If TRBBD6->(!EOF())
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se nao eh para imprimir as cobradas. . .                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				BA1->(DbSetOrder(2))
				BA1->(MsSeek(xFilial("BA1")+TRBBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))
                
				If !Empty(BA1->BA1_NOMTIT)
					_cNomTit:= BA1->BA1_NOMTIT
				Else
					_cNomTit:= BA1->BA1_NOMUSR
				EndIf
				
				If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
					//Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
					R003Cab(Titulo,Cabec1,Cabec2,Cabec3,NomeProg,Tamanho,nTipo,lAnalitico,Cabec4,nOrdem)
					nLin := 11
				EndIf
				
				@nLin,00 PSAY TRBBD6->(BD6_NOMUSR)+" "+_cNomTit+" "+ IIf(_cInterc <> "1",Transform(TRBBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG),;
				"@R 9999.9999.999999.99"),Padr(TRBBD6->BD6_MATANT,25))+" "+BQC->BQC_DESCRI+" "+cCodPla
				nLin++
				
			EndIf
			_cCodGui:= " "
		EndIf
	Else
		nLinOLD:= nLin
		If _cMatric  <> TRBBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)
			@nLin,77 PSAY TRANSFORM(_cTotCnt,"@E 99,999,999.99")
			nLin++
			_cTotCnt:= 0
			@nLin,00 PSAY Padr(TRBBD6->BD6_NOMUSR,50)+" "
		EndIf
	EndIf
	
	If  _nTotCont > 0  .And.  TRBBD6->(BD6_CODEMP+BD6_CONEMP+BD6_VERCON) <> _cConEmp
		nLin:= nLinOld+1
		@nLin,Iif(lAnalitico,130,51) PSAY "Valor Total do Contrato ->" + Transform(_nTotCont,"@E 999,999,999.99")
		nLin++
		@nLin,Iif(lAnalitico,130,65) PSAY "Total de Guias ->" + str(Len(aGuias)) 

		nLin:= 80
		_cConEmp:= TRBBD6->(BD6_CODEMP+BD6_CONEMP+BD6_VERCON)
		_nTotCont:= 0
	EndIf
	
EndDo

If  _nTotCont > 0
	@nLin,Iif(lAnalitico,130,65) PSAY "Valor Total do Contrato ->" + Transform(_nTotCont,"@E 999,999,999.99")
	nLin++
	@nLin,Iif(lAnalitico,130,65) PSAY "Total de Guias ->" + str(Len(aGuias))

	nLin:= 80
	_cConEmp:= TRBBD6->(BD6_CODEMP+BD6_CONEMP+BD6_VERCON)
	_nTotCont:= 0
EndIf              


Roda(cbcont)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

TRBBD6->(dbClosearea())

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ CriaSX1   ³ Autor ³ Daher			     ³ Data ³ 03.02.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Atualiza SX1                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

Static Function CriaSX1()

Local aRegs	:=	{}

aadd(aRegs,{cPerg,"01","Tipo Relatorio                ","","","mv_ch1","N", 1,0,1,"C","","MV_PAR01","Analitico"   ,"","","","","Sintetico"      	,"","","","",""				,"","","","",""       	,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"02","Mes Base                      ","","","mv_ch2","C", 2,0,0,"G","","MV_PAR02",""            ,"","","","",""	            	,"","","","",""				,"","","","",""       	,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"03","Ano Base                      ","","","mv_ch3","C", 4,0,0,"G","","MV_PAR03",""            ,"","","","",""	            	,"","","","",""				,"","","","",""       	,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"04","Data De                       ","","","mv_ch4","D", 8,0,0,"G","","MV_PAR04",""	        ,"","","","",""	            	,"","","","",""				,"","","","",""       	,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"05","Data Ate                      ","","","mv_ch5","D", 8,0,0,"G","","MV_PAR05",""         	,"","","","",""            		,"","","","",""				,"","","","",""       	,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"06","RDA De                        ","","","mv_ch6","C", 6,0,0,"G","","MV_PAR06",""         	,"","","","",""            		,"","","","",""				,"","","","",""       	,"","","","","","","","","BA0",""})
aadd(aRegs,{cPerg,"07","RDA Ate                       ","","","mv_ch7","C", 6,0,0,"G","","MV_PAR07",""		    ,"","","","",""					,"","","","",""				,"","","","",""       	,"","","","","","","","","BA0",""})
aadd(aRegs,{cPerg,"08","Fornecedor De                 ","","","mv_ch8","C", 6,0,0,"G","","MV_PAR08",""	        ,"","","","",""	            	,"","","","",""				,"","","","",""       	,"","","","","","","","","SA2",""})
aadd(aRegs,{cPerg,"09","Fornecedor Ate                ","","","mv_ch9","C", 6,0,0,"G","","MV_PAR09",""	        ,"","","","",""	            	,"","","","",""				,"","","","",""       	,"","","","","","","","","SA2",""})
aadd(aRegs,{cPerg,"10","Especialidade De              ","","","mv_cha","C", 3,0,0,"G","","MV_PAR10",""	        ,"","","","",""	            	,"","","","",""				,"","","","",""       	,"","","","","","","","","BAQ",""})
aadd(aRegs,{cPerg,"11","Especialidade Ate             ","","","mv_chb","C", 3,0,0,"G","","MV_PAR11",""		    ,"","","","",""	            	,"","","","",""				,"","","","",""       	,"","","","","","","","","BAQ",""})
aadd(aRegs,{cPerg,"12","Local de Atendimento De       ","","","mv_chc","C", 3,0,0,"G","","MV_PAR12",""	    	,"","","","",""	            	,"","","","",""				,"","","","",""       	,"","","","","","","","","BGT",""})
aadd(aRegs,{cPerg,"13","Local de Atendimento Ate      ","","","mv_chd","C", 3,0,0,"G","","MV_PAR13",""         	,"","","","",""            		,"","","","",""				,"","","","",""       	,"","","","","","","","","BGT",""})
aadd(aRegs,{cPerg,"14","Imprimi CID ?                 ","","","mv_che","N", 1,0,1,"C","","MV_PAR14","Sim"     	,"","","","","Nao"		    	,"","","","",""				,"","","","",""			,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"15","Empresa De                    ","","","mv_chf","C", 4,0,0,"G","","MV_PAR15",""			,"","","","",""			     	,"","","","",""				,"","","","",""       	,"","","","","","","","","B7A",""})
aadd(aRegs,{cPerg,"16","Empresa Ate                   ","","","mv_chg","C", 4,0,0,"G","","MV_PAR16",""	    	,"","","","",""	            	,"","","","",""				,"","","","",""       	,"","","","","","","","","B7A",""})
aadd(aRegs,{cPerg,"17","Contrato De                   ","","","mv_chh","C",12,0,0,"G","","MV_PAR17",""	        ,"","","","",""	            	,"","","","",""				,"","","","",""       	,"","","","","","","","","B7B",""})
aadd(aRegs,{cPerg,"18","Contrato Ate                  ","","","mv_chi","C",12,0,0,"G","","MV_PAR18",""		    ,"","","","",""	            	,"","","","",""				,"","","","",""       	,"","","","","","","","","B7B",""})
aadd(aRegs,{cPerg,"19","Sub-Contrato De               ","","","mv_chj","C", 9,0,0,"G","","MV_PAR19",""         	,"","","","",""            		,"","","","",""				,"","","","",""       	,"","","","","","","","","B7C",""})
aadd(aRegs,{cPerg,"20","Sub-Contrato Ate              ","","","mv_chk","C", 9,0,0,"G","","MV_PAR20",""         	,"","","","",""            		,"","","","",""				,"","","","",""       	,"","","","","","","","","B7C",""})
aadd(aRegs,{cPerg,"21","Plano De                      ","","","mv_chl","C", 4,0,0,"G","","MV_PAR21",""         	,"","","","",""            		,"","","","",""				,"","","","",""       	,"","","","","","","","","B2D",""})
aadd(aRegs,{cPerg,"22","Plano Ate                     ","","","mv_chm","C", 4,0,0,"G","","MV_PAR22",""         	,"","","","",""            		,"","","","",""				,"","","","",""       	,"","","","","","","","","B2D",""})
aadd(aRegs,{cPerg,"23","Procedimento De               ","","","mv_cho","C",16,0,0,"G","","MV_PAR23",""		    ,"","","","",""	            	,"","","","",""				,"","","","",""       	,"","","","","","","","","BR8",""})
aadd(aRegs,{cPerg,"24","Procedimento Ate              ","","","mv_chp","C",16,0,0,"G","","MV_PAR24",""	    	,"","","","",""	            	,"","","","",""				,"","","","",""       	,"","","","","","","","","BR8",""})
aadd(aRegs,{cPerg,"25","Situacao                      ","","","mv_chq","N", 1,0,1,"C","","MV_PAR25","Ativa"     	,"","","","","Bloqueada"    	,"","","","","Cancelada"	,"","","","","Pronta+Faturada"  	,"","","","","Todas","","","",""   ,""})
aadd(aRegs,{cPerg,"26","Fase                          ","","","mv_chr","N", 1,0,3,"C","","MV_PAR26","Digitacao" 	,"","","","","Conferencia"    	,"","","","","Pronta"		,"","","","","Faturada"	,"","","","","Todas","","","",""   ,""})
aadd(aRegs,{cPerg,"27","Imprimir com bloq. da PF?       ","","","mv_chs","N", 1,0,1,"C","","MV_PAR27","Sim"		,"","","","","Nao"    	        ,"","","","",""	,"","","","",""  	,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"28","Consolidadas ?      ","","","mv_cht","N", 1,0,1,"C","","MV_PAR28","Ambas"      	    ,"","","","","Consolidadas"    	        ,"","","","","Nao Consolidadas"		,"","","","",""	,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"29","Cobradas ?      ","","","mv_chu","N", 1,0,1,"C","","MV_PAR29","Sim"      	    ,"","","","","Nao"    	        ,"","","","","Ambas"		,"","","","",""	,"","","","","","","","",""   ,""})

PlsVldPerg( aRegs )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ R003Cabec³ Autor ³ Daher				    ³ Data ³ 01/12/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cabecalho do Relatorio                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Unimed Chapeco                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R003Cab(Titulo,Cabec1,Cabec2,Cabec3,NomeProg,Tamanho,nTipo,lAnalitico,Cabec4,nOrdem)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis Utilizadas na funcao IMPR                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE li          := 00   								// Variavel padrao para controlar numero de linha
PRIVATE wnRel       := "PLSR300" 							// Nome do Relatorio
PRIVATE nLargura	:= Iif( lAnalitico, 220 , 132 )
PRIVATE nTamanho    := Iif( lAnalitico, "G", "P" )			// P=Pequeno;M=Medio;G=Grande -> P=80;M=132;G=220 (colunas)
PRIVATE AT_PRG  	:= "PLSR300"
PRIVATE wCabec0 	:= 1
PRIVATE wCabec1		:= Cabec1
PRIVATE wCabec2		:= Cabec2
PRIVATE wCabec3		:= Cabec3
PRIVATE wCabec4		:= Cabec4
PRIVATE CONTFL		:= 1
Private _cConv      := " "
If nOrdem == 3
	Titulo:= "Relatórios de Serviços Prestados - Competencia "+ MV_PAR02+ "/"+MV_PAR03+ " - Empresa : "+ BQC->BQC_DESCRI
Else           
    _cConv:= Posicione("BT5",1,xFilial("BT5")+TRBBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON),"BT5_NOME")
	Titulo:= "Relatórios de Serviços Prestados - Competencia "+ MV_PAR02+ "/"+MV_PAR03+ " - Cliente : "+_cConv
EndIf

lWin 	:= .F.
Li      := 1

IF TYPE("__DRIVER") == "C"
	IF "DEFAULT"$__DRIVER
		lWin := .t.
	Endif
Endif

@ 00,00 PSAY AvalImp(nLargura)
Impr(__PrtThinLine(),"C")
//@(Li:=0),0 PSAY IIF(!lWin,Chr(13),"")+REPLI("*",nLargura)
//Li++
@Li, 0 PSAY " "+ALLTRIM(SM0->M0_NOME)
@Li,nLargura-18  PSAY RptFolha+"  "+TRANSFORM(m_pag,'9999')+"   "
Li++
@Li, 0 PSAY "SIGA /"+NomeProg+"/v."+cVersao
@Li,(xStr:=(Len(NomeProg)+Len(cVersao)+10)) PSAY PADC(TRIM(Titulo),nLargura-xStr-18)+RptDtRef+" "+DTOC(dDataBase)+""
Li++
@Li,0 PSAY ""+RptHora+" "+time()
@Li,nLargura-18  PSAY RptEmiss
@Li,nLargura- 9  PSAY MsDate()
@Li,nLargura-1 PSAY ""
Li++
//@Li,000 PSAY REPLICATE("*",nLargura)
Impr(__PrtThinLine(),"C")
//Li++
If lAnalitico
	@li,001 PSAY Cabec1
	Li++
	@Li,001 PSAY Cabec2
	Li++
	@Li,001 PSAY Cabec3
	Li++
	//@Li,000 PSAY REPLICATE("*",nLargura)
Else
	@li,001 PSAY Cabec4
	Li++
EndIf
Impr(__PrtThinLine(),"C")
//Li++

Li:=6
m_pag++

Return(.T.)
