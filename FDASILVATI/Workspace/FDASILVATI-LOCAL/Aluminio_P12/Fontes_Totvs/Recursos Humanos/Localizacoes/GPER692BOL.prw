#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPER692BOL.CH" 
#DEFINE   nColMax	2350
#DEFINE   nLinMax	2960
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPER692BOLºAutor  ³Ricardo Berti          º Data ³  03/12/15          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Geracao do Formulario de Primas - Declaracao Jurada	   				º±±
±±º          ³(Logica semelhante a de GPER690) 										º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ BOL                                                                  º±±
±±ÇÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¶±±
±±º         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                       º±±
±±ÇÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¶±±
±±ºAnalista	   ³ Data   ³Chamado³  Motivo da Alteracao                              º±±
±±ÇÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¶±±
±±º      	   ³        ³       ³													º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 

Function GPER692BOL()
                             
Local cMes
Local cAno
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Define Variaveis Locais (Basicas)                            ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
//Local cDesc1 		:= STR0001		//"Formulario de Planillas de Primas - Declaración Jurada"
Local cDesc1 		:= "Formulario de Planillas de Primas - Declaración Jurada"
Local cDesc2 		:= STR0002		//"Se imprimira de acuerdo con los parametros solicitados por el usuario."
Local cDesc3 		:= STR0003		//"Obs.: Debe imprimirse un Formulario para cada Filial."
Local cDesc4 		:= "Formulário de Presentación de Planillas de Primas - Declaración Jurada" 
Local cString		:= "SRA"        // alias do arquivo principal (Base)
Local cMsgDic		:= ""			//Mensagem para validacao de dicionario de dados

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Define Variaveis Private(Basicas)                            ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private nomeprog	:= "GPER692BOL"
Private aReturn 	:={ , 1,, 2, 2, 1,"",1 }
Private nLastKey 	:= 0
Private cPerg   	:= "GPR692BOL"

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis Utilizadas na funcao IMPR                          ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private Titulo	    := cDesc1 //STR0001
Private nTamanho    := "M"
Private cFilialDe   := "" 
Private cFilialAte  := ""
Private cMatDe      := ""
Private cMatAte     := ""
Private cCustoDe    := ""
Private cCustoAte   := ""
Private cNomeDe     := ""
Private cNomeAte    := ""
Private cSit        := ""
Private cCat        := ""
Private cProcessos  := ""
//Private cProcedi	:= ""
Private cEmpregNome := ""
Private cEmpregCIC  := ""
Private cFilTot		:= ""
Private cComprDep		:= ""
Private cObservac		:= ""
Private nTipoForm		:= 1
Private nMontoDep		:= 0
Private lTotFil		:= .T.
Private dFechaPres
Private dDataRef
Private dFechaDep
Private oPrint

AjustaHlp()

pergunte("GPR692BOL",.F.)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Envia controle para a funcao SETPRINT                        ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
wnrel:="GPER692BOL"            //Nome Default do relatorio em Disco
wnrel:=SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,,,nTamanho)

If nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Return
Endif

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis utilizadas para parametros                         ³
³ mv_par01        //  Filial De						           ³ 
³ mv_par02        //  Filial Ate					           ³
³ mv_par03        //  Mes/Ano Competencia Inicial?             |
³ mv_par04        //  Matricula De                             ³
³ mv_par05        //  Matricula Ate                            ³
³ mv_par06        //  Centro de Custo De                       ³
³ mv_par07        //  Centro de Custo Ate                      ³
³ mv_par08        //  Nome De                                  ³
³ mv_par09        //  Nome Ate                                 ³
³ mv_par10        //  Situacoes a Imp?                         ³
³ mv_par11        //  Categorias a Imp?                        ³    
³ mv_par12        //  Impressao por filial ou empresa          ³
³ mv_par13        //  Matriz. Usada na impressao por empresa   ³
³ mv_par14        //  Processos ?              				   ³    
³ mv_par15        //  Tipo Declaracao: 1-Original 2-Rectificatoria³
³ mv_par16        //  Num.comprovante deposito             	   ³
³ mv_par17        //  Data deposito    			         	   ³
³ mv_par18        //  Valor deposito    			           ³
³ mv_par19        //  Observacoes	    			           ³
³ mv_par20        //  Data apresentacao 			           ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Carregando variaveis mv_par?? para Variaveis do Sistema.     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
nOrdem   := aReturn[8]

cFilialDe 	:= mv_par01
cFilialAte  := mv_par02 
cMes 		:= Left(mv_par03,02)
cAno 		:= Right(mv_par03,04)  
cMatDe		:= mv_par04
cMatAte     := mv_par05
cCustoDe    := mv_par06
cCustoAte   := mv_par07
cNomeDe     := mv_par08
cNomeAte    := mv_par09
cSit        := mv_par10
cCat        := mv_par11  
lTotFil		:= mv_par12 == 1
cFilTot		:= mv_par13
cProcessos	:= If( Empty(mv_par14),"", ConvQry(alltrim(mv_par14),"RA_PROCES"))
//cProcedi	:= If( Empty(mv_par15),"", ConvQry(AllTrim(mv_par15),"RD_ROTEIR"))
nTipoForm	:= mv_par15
cComprDep	:= mv_par16
dFechaDep	:= mv_par17
nMontoDep	:= mv_par18
cObservac	:= mv_par19
dFechaPres	:= mv_par20

dDataRef 	:= cToD( "01/" + cMes + "/" + cAno)

cEmpregNome	:= fTabela("S007",1,10 )
cEmpregCIC	:= fTabela("S007",1,11 )

	//-- Objeto para impressao grafica
	oPrint 	:= TMSPrinter():New( cDesc4 ) 	                                 
	oPrint:SetPortrait()               


Titulo := cDesc4


RptStatus({|lEnd| IMPBOLPri(@lEnd,wnRel,cString,.F., cMes, cAno )},Capital(Titulo))   

	oPrint:Preview()  							// Visualiza impressao grafica antes de imprimir
                                                                       
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IMPBOLPri ºAutor  ³Microsiga		     º Data ³  03/02/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
 
Static Function IMPBOLPri(lEnd,wnRel,cString,lGeraLanc, cMes, cAno ) 

Local cAcessaSRA	:= &( " { || " + ChkRH( "GPER692BOL" , "SRA", "2" ) + " } " )       
Local cFim := cFilAnt:= ""           
Local cCajaNac := ""
Local cCaj2Nac := ""
Local cFilAux
Local nA := nB := nC := nD := nE := 0
Local nF := nH := nI := nJ := nK := nO := 0
Local nQtdPer 	:= 0
Local nReg 		:= 0
Local nSavRec
Local nSavOrdem   
Local nCont
Local nAux  
Local lAux		:= .T.   
Local lAllProCs := .F.
Local lSomaSRD  := .T.
Local aPerAberto:= aPerFechado:= aPerTodos:= {}  
Local aCodFol   := aTnoTrab := {}
Local lMsgS007	:= .F.
 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis para controle em ambientes TOP.                    ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/ 
Local aVerbasAcum := {}
Local cAlias  := ""
Local cQrySRA := "SRA"
Local cQrySRC := "SRC"  
Local cQrySRD := "SRD"   
Local cQrySR8
Local cQuery        
Local dDtAus1
Local dDtAus2
Local aStruct := {} 
Local aDtAfas := {}
Local aTabS006:= {}
Local lQuery  := .F. 
Local lMovto  := .F.
Local cSexo
Local cVrbPRIMA  := FGETCODFOL("0024") + "/" + FGETCODFOL("0766")

//Vaviaveis private para impressao  
Private aInfo:= {}
Private cNSegSocial
Private cNEmpMTrab
Private cNNit
Private cNRuc
Private cActividad
Private cCorrElectr
Private nTotA		:= nTotB		:= nTotC		:= 0
Private nTotD		:= nTotE		:= nTotF		:= 0   
Private nTotH		:= nTotI		:= nTotJ		:= nTotO := 0
Private nTotK		:= 0
Private nTotTnoTrab	:= nTemporal	:= nPermParc	:= 0
Private nCajaNac 	:= nOtrasCajas	:= nExtraM := nExtraF := 0
Private nAFPPrevis	:= nAFPFutBol	:= nMonCajaNac  := 0
Private nMonOtrCajas:= nMonAFPPrev  := nMonFutBol 	:= 0  
Private nAtivosM := nAtivosF := nJubilaM := nJubilaF := nDiscapaM := nDiscapaF :=0	
Private nMonCaj2Nac:=0
Private nCaj2Nac:=0
Private cCajaNom := ''
Private cCaj2Nom := ''

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Objetos para Impressao Grafica - Declaracao das Fontes Utilizadas.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private oFont07, oFont07n, oFont08, oFont08n, oFont09, oFont09n, oFont10n, oFont12n 

oFont07	:= TFont():New("Calibri",07,07,,.F.,,,,.T.,.F.)
oFont08	:= TFont():New("Calibri",08,08,,.F.,,,,.T.,.F.)
oFont09	:= TFont():New("Calibri",09,09,,.F.,,,,.T.,.F.) 

oFont07n	:= TFont():New("Calibri",07,07,,.T.,,,,.T.,.F.) 
oFont08n	:= TFont():New("Calibri",08,08,,.T.,,,,.T.,.F.)     //Negrito//
oFont09n	:= TFont():New("Calibri",09,09,,.T.,,,,.T.,.F.) 
oFont10n	:= TFont():New("Calibri",10,10,,.T.,,,,.T.,.F.)     //Negrito//
oFont12n	:= TFont():New("Calibri",12,12,,.T.,,,,.T.,.F.)     //5o.Negrito//9o.   /10o.Underline

nEpoca:= SET(5,1910)
//-- MUDAR ANO PARA 4 DIGITOS 
SET CENTURY ON 

#IfDef TOP    			
		
	//Filtra do SRA: filial, matricula de/ate, centro de custo de/ate, categoria e situacoes   
	cAlias := "SRA"
	
	cQrySRA := "QSRA"
		       
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Buscar Situacao e Categoria em formato para SQL              ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/ 
	cSitu   := "(" 
	For nAux := 1 To (Len( cSit )-1)
		cSitu += "'" + Substr( cSit, nAux, 1) + "',"
	Next nAux
	cSitu 	+= "'" + Substr( cSit, len(cSit)-1, 1) + "')" 
		          
	cCateg   := "("
	For nAux := 1 To (Len( cCat )-1)
		cCateg += "'" + Substr( cCat, nAux, 1) + "',"
	Next nAux
	cCateg	+= "'" + Substr( cCat, len(cCat)-1, 1) + "')" 

    // Verifica el Proceso
	lAllProCs 	:= Iif(AllTrim( cProcessos ) == "*" .Or. Empty(cProcessos), .T., .F.)
			
	//montagem da query
	cQuery := "SELECT "
 	cQuery += " RA_FILIAL, RA_MAT, RA_CC, RA_NOME, RA_ADMISSA, RA_DEMISSA, RA_JUBILAC, RA_NACIONA,"
  	cQuery += " RA_TNOTRAB, RA_CATFUNC, RA_TPAFP, RA_CAJSAL, RA_SITFOLH, RA_TPCONTR, RA_DEFIFIS, RA_SEXO, R_E_C_N_O_ AS SRARECNO" 		
	cQuery += " FROM " + RetSqlName(cAlias)
	cQuery += " WHERE "
	cQuery += " RA_FILIAL BETWEEN '" + cFilialDe + "' AND '" + cFilialAte + "'"
	cQuery += "  AND "
	cQuery += " RA_MAT BETWEEN '" + cMatDe + "' AND '" + cMatAte + "'"
	cQuery += "  AND "
	cQuery += " RA_NOME BETWEEN '" + cNomeDe + "' AND '" + cNomeAte + "'"
	cQuery += "  AND "
	cQuery += " RA_CC BETWEEN '" + cCustoDe + "' AND '" + cCustoAte + "'"
	cQuery += "  AND "
	cQuery += " RA_SITFOLH IN " + cSitu 
	cQuery += "  AND "                
	cQuery += " RA_CATFUNC IN " + cCateg
	cQuery += "  AND "                	
	If !(lAllProCs)
		cQuery	+= "RA_PROCES  IN (" + cProcessos + ") AND "
	EndIf
	cQuery += " D_E_L_E_T_=' ' " 
	cQuery += " ORDER BY RA_FILIAL, RA_MAT "
          
	cQuery := ChangeQuery(cQuery)      
	aStruct := (cAlias)->(dbStruct())  
			
	If  MsOpenDbf(.T.,"TOPCONN",TcGenQry(, ,cQuery),cQrySRA,.T.,.T.)
		For nAux := 1 To Len(aStruct)
			If ( aStruct[nAux][2] <> "C" )
				TcSetField(cQrySRA,aStruct[nAux][1],aStruct[nAux][2],aStruct[nAux][3],aStruct[nAux][4])
			EndIf
		Next nAux
	Endif  
   
	lQuery := .T.
	dbSelectArea(cQrySRA)
	(cQrySRA)->(dbGoTop())	 
 
#ELSE

	dbSelectArea("SRA")
	nSavRec   := RecNo()
	nSavOrdem := IndexOrd()
	dbSetOrder(1)
	dbSeek( cFilialDe + cMatDe, .T. )

#ENDIF

	cFim     := cFilialAte + cMatAte
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Regua de Processamento                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SetPrc(0,0)

	SetRegua((cQrySRA)->(RecCount()))
	
	While (cQrySRA)->(!Eof()) .And. ((cQrySRA)->(RA_FILIAL+RA_MAT) <= cFim )
	  
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Movimenta Regua de Processamento                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 	IncRegua() 
	     
		If lEnd
			@Prow()+1,0 PSAY cCancel
			Exit
	    Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Consiste Parametrizacao do Intervalo de Impressao            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  !lQuery .And. ;
			((SRA->RA_MAT < cMatDe)   .Or. (SRA->RA_MAT > cMatAte)    .Or. ;
			(SRA->RA_CC  < cCustoDe) .Or. (SRA->RA_CC  > cCustoAte)  .Or. ;
			(SRA->RA_NOME < cNomeDe) .Or. (SRA->RA_NOME > cNomeAte)  .Or. ;
			!(SRA->RA_CATFUNC $ cCat) .Or. !(SRA->RA_SITFOLH $ cSit) .Or. ;
			!(lAllProCs .And. !(SRA->RA_PROCES $ cProcessos)))
			SRA->(dbSkip(1))
			Loop
		EndIf

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Consiste Filiais e Acessos                                             ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		IF !( (cQrySRA)->RA_FILIAL $ fValidFil() ) .or. !Eval( cAcessaSRA )
	      	(cQrySRA)->( dbSkip() )
	       	Loop
		Endif

		If cFilAnt <> (cQrySRA)->RA_FILIAL       //se filial eh diferente da anterior

			If lTotFil // totaliza por filial
				If nTotTnoTrab <> 0
					//imprime relatorio
					oPrint:Endpage()
					GeraPriBol(cMes, cAno, cFilAnt)
				Endif

				//zera variaveis
				nMonAFPPrev := nMonFutBol := 0
				nTotA		:= nTotB		:= nTotC	   := nTotD		  := nTotE := 0
				nTotF		:= nTotH		:= nTotI	   := nTotJ		  := nTotK := nTotO := 0
				nAtivosM := nAtivosF  := nTotTnoTrab := 0
				nCajaNac    := nOtrasCajas := 0
				nAFPPrevis  := nAFPFutBol 	:= nMonCajaNac := nMonOtrCajas:= 0
				aTnoTrab:= {}
				nCaj2Nac := nExtraM := nExtraF := nJubilaM := nJubilaF := nDiscapaM := nDiscapaF :=0
				nMonCaj2Nac:=0
			EndIf
			 
			//Carrega os periodos abertos e fechados
			cFilAux:= (cQrySRA)->RA_FILIAL 
			PerCompAGU(cFilAux, @aPerAberto, @aPerFechado, @aPerTodos, cMes, cAno )

			If len(aPerFechado) < 1 .And. FWModeAccess('RCH') == 'C' 
				cFilAux:= xFilial('RCH')
				PerCompAGU(cFilAux, @aPerAberto, @aPerFechado, @aPerTodos, cMes, cAno )
			Endif

			//Carrega as informacoes sobre as caixas de saude cadastradas
			aTabS006 := Array(0)
			cCajaNac := ""
			cCaj2Nac := ""
			cCajaNom := ""
			cCaj2Nom := ""
			fCarrTab ( @aTabS006, "S006", dDataRef, .T.)
			If !Empty(aTabS006)
				For nReg := 1 To Len(aTabS006)
					If aTabS006[nReg][7] == "S" .And. Empty(cCajaNac)
						cCajaNac := aTabS006[nReg][5] // + "/"
						cCajaNom := aTabS006[nReg][6]
					ElseIf aTabS006[nReg][7] == "S" .And. Empty(cCaj2Nac)
						cCaj2Nac := aTabS006[nReg][5] // + "/"
						cCaj2Nom := aTabS006[nReg][6]
					EndIf
				Next nReg			
			EndIf

	    	//busca campos que nao existem em SM0 para preencher o "Datos Generales de la empresa..." 

			cNSegSocial := IF( FTABELA("S007",1,4,) <> NIL, FTABELA("S007",1,4,), lMsgS007:=.T.)
			cNEmpMTrab  := IF( FTABELA("S007",1,5,) <> NIL, FTABELA("S007",1,5,), lMsgS007:=.T.)
			cNRuc       := IF( FTABELA("S007",1,6,) <> NIL, FTABELA("S007",1,6,), lMsgS007:=.T.)
			cNNit       := IF( FTABELA("S007",1,7,) <> NIL, FTABELA("S007",1,7,), lMsgS007:=.T.)
			cActividad  := IF( FTABELA("S007",1,8,) <> NIL, FTABELA("S007",1,8,), lMsgS007:=.T.)
			cCorrElectr := IF( FTABELA("S007",1,9,) <> NIL, FTABELA("S007",1,9,), lMsgS007:=.T.)

			If lMsgS007
				Help(" ",1,"GPR690S007")
				Return (.F.)
		  	EndIf

			fInfo(@aInfo, (cQrySRA)->RA_FILIAL)

			cFilAnt	:= (cQrySRA)->RA_FILIAL 

			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Carrega Variaveis Codigos Da Folha                           ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			If !fP_CodFol(@aCodFol,(cQrySRA)->RA_FILIAL)
				Return
			Endif
			
		Endif      
		
		 //consiste se o funcionario foi empregado depois do per. em questao
		If (cQrySRA)->RA_ADMISSA <> NIL
			If !len(aPerAberto) < 1 .And. (cQrySRA)->RA_ADMISSA > aPerAberto[len(aPerAberto)][6]
				(cQrySRA)->(dbSkip(1))
				Loop 
			Endif          
		Endif
				
		//se funcionario foi demitido, considera-se somente se foi demitido no periodo em questao.
	    If (cQrySRA)->RA_SITFOLH == "D" 
	    	If !len(aPerFechado) < 1 .And. (cQrySRA)->RA_DEMISSA < aPerFechado[1][5]
		    	(cQrySRA)->(dbSkip(1))
		    	Loop
			EndIf
	    Endif 
                                  
  		//zera variaveis para cada funcionario
		nA:= nB:= nC:= nD:= nE:= 0
		nF:= nH:= nI:= nJ:= nK:= nO := 0
		lAux:= .T.
		cSexo := (cQrySRA)->RA_SEXO
		lMovto:=.F.
			
		//procura registros do funcionario no SRD
		nQtdPer := Len(aPerFechado) 
		If !( nQtdPer < 1)

			// Posiciona SRA antes da funcao fBuscaAcmPer()
			SRA->(dbGoto( (cQrySRA)->SRARECNO ))
			
			aVerbasAcum := fBuscaAcmPer(cVrbPRIMA,,,,,aPerFechado[1][1],aPerFechado[len(aPerFechado)][1],,,,.T.)

			If Len(aVerbasAcum) >=1
				For nAux := 1 to Len(aVerbasAcum)
					If aVerbasAcum[nAux,1] $ cVrbPRIMA
			   			nA += NoRound(aVerbasAcum[nAux,3])
						lMovto := .T.
					EndIf
				Next
			EndIf

		Endif
		
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Considera o funcionario apenas se existe PRIMA para ele		|
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If lMovto

			//totaliza variaveis
			nTotA+=nA
			nTotB+=nB
			nTotC+=nC
			nTotD+=nD
			nTotE+=nE
			nTotF+=nF
			nTotH+=nH
			nTotI+=nI
			nTotJ+=nJ
			nTotO+=nO
			nTotK+=nK
			
			If cSexo=='M'
				nativosM++
			Else
				nativosF++
			EndIf
			If ! (cQrySRA)->RA_NACIONA $"20*22"
				If cSexo=='M'
					nExtraM++
				Else
					nExtraF++
				EndIf
			EndIf
			If (cQrySRA)->RA_JUBILAC=='1'
				If cSexo=='M'
					nJubilaM++
				Else
					nJubilaF++
				EndIf
			EndIf
			If (cQrySRA)->RA_DEFIFIS=='1'
				If cSexo=='M'
					nDiscapaM++
				Else
					nDiscapaF++
				EndIf
			EndIf

			If Empty((cQrySRA)->RA_TNOTRAB) 
				lAux:= .F.
			Else
			   	For nAux:=1 to len(aTnoTrab)
			   		If (cQrySRA)->RA_TNOTRAB == aTnoTrab[nAux]
			   			lAux:=.F.
			   			nAux:=len(aTnoTrab)	
			   		Endif
			   	Next nAux
			Endif

		   	If lAux .And. ( len(aPerAberto) > 0 .Or. len(aPerFechado) > 0 )
		   		aAdd(aTnoTrab, (cQrySRA)->RA_TNOTRAB)
		   		nTotTnoTrab+= 1
			Endif    

			If nH > 0
				If (cQrySRA)->RA_TPAFP == "1"
					nAFPPrevis += 1 
					nMonAFPPrev+= nH
				Elseif (cQrySRA)->RA_TPAFP == "2"
					nAFPFutBol += 1 
					nMonFutBol += nH
				EndIf
			EndIf

			If (nA + nB + nC + nD + nE + nF) > 0
				If (cQrySRA)->RA_CAJSAL $ cCajaNac
					nCajaNac+= 1  
					nMonCajaNac+= nA + nB + nC + nD + nE + nF + nO
				ElseIf (cQrySRA)->RA_CAJSAL $ cCaj2Nac
					nCaj2Nac+= 1  
					nMonCaj2Nac+= nA + nB + nC + nD + nE + nF + nO
				Else 
					nOtrasCajas+= 1 
					nMonOtrCajas+= nA + nB + nC + nD + nE + nF + nO
				EndIf
			EndIf

		EndIf

		(cQrySRA)->(dbSkip())				
	End	

	If nTotTnoTrab <> 0
		//imprime relatorio
		oPrint:Endpage()
		GeraPriBol(cMes, cAno, cFilAnt )
	Endif

	If !lQuery		
		dbSelectArea(cQrySRA)
		dbSetOrder(nSavOrdem)
		dbGoTo(nSavRec)      
	Endif                             

If lQuery
	If Select(cQrySRA) > 0
	 (cQrySRA)->(dbCloseArea())
	Endif
	If Select(cQrySRC) > 0
	 (cQrySRC)->(dbCloseArea())
	Endif
EndIf		

	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GERAPRIBOLºAutor  ³Microsiga		     º Data ³  12/20/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GeraPriBol(cMes, cAno, cFilAnt)

Local cDireccion  := " "    
Local cNum        := " "
Local cFileLogo1  := ""
Local cFileLogo2  := ""
Local cStartPath  := GetSrvProfString("Startpath","")
Local cDescPrima   := ""
Local nTotG
Local nTotL
Local oBrushC	    := TBrush():New( ,  RGB(228, 228, 228)  ) //cinza normal
	        	
//totaliza campos "CONCEPTOS" restantes
nTotG := nTotA+nTotB+nTotC+nTotD+nTotE+nTotF+nTotO
nTotL := nTotH+nTotI+nTotJ

If !lTotFil //Se totalização for por empresa, pega os dados da matriz informada
	fInfo(@aInfo, cFilTot)
EndIf

//separa endereco do numero
If aInfo[4] <>  ""
	If "Nr." $ aInfo[4]
		cDireccion := Left(aInfo[4], (Rat("Nr.", aInfo[4]))-2)
		cNum	   := Right(aInfo[4], (Len(aInfo[4]) - Len(cDireccion)-5))
	Else
		cDireccion:= Left(aInfo[4], (Rat(",", aInfo[4]))-1)   
		cNum      := Right(aInfo[4], (Len(aInfo[4])- Len(cDireccion)-1))   
    Endif
Endif   

// Descrição Prima
If cMes <= '11'
	cDescPrima := "(Primera"
Else
	cDescPrima := "(Segunda"
EndIf
cDescPrima := cDescPrima+" Prima)"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³FORMULARIO DE PRESENTACION DE PLANILLAS DE PRIMAS        |
//|				DECLARACION JURADA 		                    |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
oPrint:StartPage() 			//Inicia uma nova pagina   

oPrint:Box ( 0026, 0043, nLinMax, nColMax-8 )		// box pagina
oPrint:Box ( 0027, 0044, nLinMax-1, nColMax-7 )
                                          
cFileLogo1 	:= cStartPath+ "BOL_ESTADO.BMP"
cFileLogo2 	:= cStartPath+ "BOL_MTRAB.BMP"

If File( cFileLogo1 )
	oPrint:SayBitmap(0065,0085, cFileLogo1,274,248)
EndIf	
If File( cFileLogo2 )
	oPrint:SayBitmap(0160,1930, cFileLogo2,382,154)
EndIf

oPrint:say ( 0075, 2040, "OVTDJ-P01 Ver. 01", oFont08 )
oPrint:Box ( 0070, 2020, 0115, nColMax-75 )	// box


oPrint:say ( 0075, 0820, "FORMULARIO DE PRESENTACIÓN DE PLANILLAS DE PRIMAS", oFont08n )   //STR0005 "FORMULARIO ÚNICO DE PRESENTACIÓN TRIMESTRAL DE PLANILLAS" 
oPrint:say ( 0115, 1050, "DECLARACIÓN JURADA", oFont08n )   //STR0032 "DECLARACIÓN JURADA"

oPrint:say ( 0250, 0410,'1. '+	"DATOS DEL FORMULARIO", oFont08n )   //"DATOS DEL FORMULARIO"

oPrint:say ( 0250, 0970,'1.1 '+	"Nº de orden", oFont08 )   //"Nº de orden"
oPrint:Box ( 0245, 1250, 0280, 1900 )					// box
oPrint:Fillrect( {0247, 1251, 0279, 1899 }, oBrushC, "-2") // Quadro na Cor Cinza
oPrint:say ( 0248, 1470, 		"Presentación física", oFont08 )   //"Presentación física"

oPrint:say ( 0287, 0970,'1.2 '+	"Original", oFont08 )   //"Original"
oPrint:say ( 0287, 1420, 		"Rectificatoria", oFont08 )   //"Rectificatoria"
oPrint:Box ( 0280, 1250, 0320, 1300 )

If nTipoForm == 1
	oPrint:say ( 0287, 1270, 		"X", oFont08 )   //"Original"
Else
	oPrint:say ( 0287, 1850, 		"X", oFont08 )   //"Rectificatoria"
EndIf
oPrint:Box ( 0280, 1820, 0320, 1900 )

oPrint:say ( 0325, 0970,'1.3 '+	"Nº de orden que rectifica", oFont08 )   //"Nº de orden que rectifica"
oPrint:Box ( 0320, 1640, 0360, 1900 )
oPrint:Fillrect( {0322, 1641, 0359, 1899 }, oBrushC, "-2") // Quadro na Cor Cinza

oPrint:say ( 0420, 0075,'2. '+	"DATOS DE LA PRESENTACIÓN", oFont08n )	//"DATOS DE LA PRESENTACIÓN"
oPrint:Box ( 0379, 0044, 0380, nColMax-7 )

oPrint:say ( 0420, 0620,"2.1 "+	"Total nacional", oFont08 )   //"Total nacional"
oPrint:Box ( 0415, 0970, 0455, 1050 )

oPrint:say ( 0420, 1250,"2.2 "+	"Oficina central o nº de sucursal", oFont08 )   //"Oficina central o nº de sucursal"
If !lTotFil
	oPrint:say ( 0420, 1000, 		"X", oFont08 )
	oPrint:say ( 0420, 1850, "Oficina central", oFont08 )
Else
	oPrint:say ( 0420, 1850, 		cFilAnt, oFont08 )   //"Filial"
EndIf
oPrint:Box ( 0415, 1800, 0455, nColMax-30 )			//box

oPrint:Fillrect( {0456, 1801, 0494, nColMax-31 }, oBrushC, "-2") // Quadro na Cor Cinza
oPrint:say ( 0460, 1250,"2.3 "+	"Mes de presentación", oFont08 )   //"Mes de presentación"
oPrint:say ( 0460, 1850,	AllTrim(MesExtenso(cMes))+" "+cDescPrima, oFont08 )
oPrint:Box ( 0455, 1800, 0495, nColMax-30 )			//box

oPrint:say ( 0540, 0075, "3. "+	"DATOS GENERALES DEL EMPLEADOR", oFont08n )	//"DATOS GENERALES DEL EMPLEADOR"
oPrint:box ( 0535, 0044, 0575, nColMax-7 )

oPrint:say ( 0630, 0085,"3.1 "+	"Nº de empleador MTEPS", oFont08 )		//"Nº de empleador MTEPS"
oPrint:Box ( 0610, 0600, 0675, 0980 ) 					//box
oPrint:say ( 0630, 0650,		cNEmpMTrab, oFont09 )		//campo

oPrint:say ( 0615, 1045,"3.2 "+	"Nº patronal de", oFont08 )		//"Nº patronal de"
oPrint:say ( 0645, 1045, 		"seguro social", oFont08 )		//"seguro social"
oPrint:Box ( 0610, 1330, 0678, 1830 ) 					//box
oPrint:say ( 0625, 1380, 	cNSegSocial, oFont09 )		//campo

oPrint:say ( 0615, 1950,"3.3 "+	"Nº de", oFont08 )		//"Nº de"
oPrint:say ( 0645, 1950, 		"NIT", oFont08 )		//"NIT"
oPrint:Box ( 0610, 2090, 0678, nColMax-30 )			//box
oPrint:say ( 0625, 2120,			cNNit, oFont09)				//campo
                       
oPrint:say ( 0700, 0085,"3.4 "+	"Nombre o razón social", oFont08 )		//"Nombre o razón social"
oPrint:Box ( 0695, 0600, 0738, 1280 )					//box
oPrint:say ( 0700, 0620,			aInfo[3],oFont08)	   		//campo  

oPrint:say ( 0700, 1390,"3.5 "+	"Actividad económica principal", oFont08 )   //"Actividad económica principal"  
oPrint:Box ( 0695, 1940, 0738, nColMax-30 )			//box
oPrint:say ( 0700, 1955, cActividad, oFont08)      	//campo

oPrint:say ( 0760, 0085,"3.6 "+	"Departamento", oFont08 )   //"Departamento"  
oPrint:Box ( 0755, 0600, 0798, 0980 )					//box
oPrint:say ( 0760, 0620,			aInfo[6],oFont08)	   		//campo  

oPrint:say ( 0760, 1050,"3.7 "+	"Ciudad o localidad", oFont08 )   //"Ciudad o localidad"
oPrint:Box ( 0755, 1390, 0798, 1850 ) 					//box
oPrint:say ( 0760, 1410,			aInfo[5],oFont08)	   		//campo  

oPrint:say ( 0760, 1950,"3.8 "+	"Zona", oFont08 )		//"Zona"
oPrint:Box ( 0755, 2090, 0798, nColMax-30 )			//box
oPrint:say ( 0760, 2110,			aInfo[13], oFont07)		//campo

oPrint:say ( 0820, 0085,"3.9 "+	"Dirección", oFont08 )   //"Dirección"  
oPrint:Box ( 0815, 0600, 0858, 1850 )					//box
oPrint:say ( 0820, 0620,			cDireccion,oFont08)	   		//campo  

oPrint:say ( 0820, 1950,"3.10 "+"Nº", oFont08 )		//"Nº"
oPrint:Box ( 0815, 2090, 0858, nColMax-30 )			//box
oPrint:say ( 0820, 2110,				cNum, oFont08)		//campo

oPrint:say ( 0880, 0085,"3.11 "+"Teléfono", oFont08 )   //"Teléfono"
oPrint:Box ( 0875, 0600, 0918, 0875 )					//box
oPrint:say ( 0880, 0620,			aInfo[10],oFont08)	   	//campo  

oPrint:say ( 0880, 0890,"3.12 "+"Fax", oFont08 )   //"Fax"
oPrint:Box ( 0875, 1050, 0918, 1290 )					//box
oPrint:say ( 0880, 1060,			aInfo[11],oFont08)	   	//campo  

oPrint:say ( 0880, 1390,"3.13 "+"Correo electrónico", oFont08 )   //"Correo electrónico"
oPrint:Box ( 0875, 1940, 0918, nColMax-30 )					//box
oPrint:say ( 0880, 1950,			cCorrElectr,oFont07)	   	//campo  

oPrint:Line( 0980, 0044, 0980, nColMax-7,  , "-4")
oPrint:say ( 0985, 0075, "4. "+"PROTECCIÓN SOCIAL A CORTO Y LARGO PLAZO", oFont08n )   //"PROTECCIÓN SOCIAL A CORTO Y LARGO PLAZO"
oPrint:Line( 1020, 0044, 1020, nColMax-7,  , "-4")

nLin :=1100

oPrint:say ( nLin-40, 0085,	"Seguro social a corto plazo",oFont08n)	   	//campo  

oPrint:Box ( nLin-3, 0870, nLin+33, 0970 )					//box
oPrint:say ( nLin, 0085,"4.1.1 Nº de asegurados al ente gestor 1", oFont08 )   //
oPrint:say ( nLin, 0890,	Transform( nCajaNac, "@E 9,999,999"),oFont08)	   	//campo  

oPrint:Box ( nLin-3, 1390, nLin+33, 1640 )					//box
oPrint:say ( nLin, 1045,"4.2.1 Monto aportado 1(Bs)", oFont08 )   //
oPrint:say ( nLin, 1450,Transform((nMonCajaNac*0.1), "@E 999,999,999.99"),oFont08)	   	//campo  

oPrint:Box ( nLin-5, 1940, nLin+33, nColMax-30 )					//box
oPrint:say ( nLin, 1700,"4.3.1 Ente gestor 1", oFont08 )   //
If nCajaNac > 0
	oPrint:say ( nLin, 1955,cCajaNom,oFont07)	   	//campo  
EndIf

nLin += 50
oPrint:Box ( nLin-5, 0870, nLin+33, 0970 )					//box
oPrint:say ( nLin, 0085,"4.1.2 Nº de asegurados al ente gestor 2", oFont08 )   //
oPrint:say ( nLin, 0890,	Transform((nCaj2Nac), "@E 9,999,999"),oFont08)	   	//campo  

oPrint:Box ( nLin-5, 1390, nLin+33, 1640 )					//box
oPrint:say ( nLin, 1045,"4.2.2 Monto aportado 2(Bs)", oFont08 )   //
oPrint:say ( nLin, 1450,Transform((nMonCaj2Nac*0.1), "@E 999,999,999.99"),oFont08)	   	//campo  

oPrint:Box ( nLin-5, 1940, nLin+33, nColMax-30 )					//box
oPrint:say ( nLin, 1700,"4.3.2 Ente gestor 2", oFont08 )   //
If nCaj2Nac > 0
	oPrint:say ( nLin, 1955,cCaj2Nom,oFont07)	   	//campo
EndIf  

nLin += 50
oPrint:Box ( nLin-5, 0870, nLin+35, 0970 )					//box
oPrint:say ( nLin, 0085,"4.1.3 Nº de asegurados a otros entes gestores", oFont08 )   //
oPrint:say ( nLin, 0890,	Transform(nOtrasCajas, "@E 9,999,999"),oFont08)	   	//campo  

oPrint:Box ( nLin-5, 1390, nLin+35, 1640 )					//box
oPrint:say ( nLin, 1045,"4.2.3 Monto aportado (Bs)", oFont08 )   //
oPrint:say ( nLin, 1450,Transform((nMonOtrCajas*0.1), "@E 999,999,999.99"),oFont08)	   	//campo  

nLin += 70
oPrint:Line( nLin-10, 0840, nLin-10, 1000,  , "-2")
oPrint:Line( nLin-10, 1318, nLin-10, 1670,  , "-2")
nLin +=20

oPrint:Fillrect( {nLin-3, 0871, nLin+32, 0969 }, oBrushC, "-2") // Quadro na Cor Cinza
oPrint:Box ( nLin-5, 0870, nLin+33, 0970 )					//box
oPrint:say ( nLin, 0085,"4.1 Nº total de asegurados al seguro social a corto plazo", oFont08 )   //
oPrint:say ( nLin, 0890,Transform(nCajaNac+nCaj2Nac, "@E 9,999,999"),oFont08)	   	//campo  

oPrint:Fillrect( {nLin-3, 1391, nLin+32, 1639 }, oBrushC, "-2") // Quadro na Cor Cinza
oPrint:Box ( nLin-5, 1390, nLin+33, 1640 )					//box
oPrint:say ( nLin, 1045,"4.2 Monto total aportado (Bs)", oFont08 )   //
oPrint:say ( nLin, 1450,Transform((nMonCajaNac*0.1)+(nMonCaj2Nac*0.1)+(nMonOtrCajas*0.1), "@E 999,999,999.99"),oFont08)	   	//campo  

oPrint:Line( nLin+80, 0044, nLin+80, nColMax-7,  , "-4")

nLin +=140

oPrint:say ( nLin-40, 0085,	"Seguro social a largo plazo",oFont08n)	   	//campo  

oPrint:Box ( nLin-5, 0870, nLin+33, 0970 )					//box
oPrint:say ( nLin, 0085,"4.4 Nº total de afiliados al seguro a largo plazo", oFont08 )   //
oPrint:say ( nLin, 0890,	Transform( nAFPPrevis+nAFPFutBol, "@E 9,999,999"),oFont08)	   	//campo  

oPrint:Box ( nLin-5, 1940, nLin+33, nColMax-90 )					//box
oPrint:say ( nLin, 1045,"4.5 Monto aportado (Total aporte de los trabajadores Bs)", oFont08 )   //
oPrint:say ( nLin, 2050,Transform(nMonAFPPrev+nMonFutBol, "@E 999,999,999.99"),oFont08)	   	//campo  

nLin += 70

nLin1 := nLin

oPrint:Line( nLin  , 0044, nLin, nColMax-7,  , "-4")
oPrint:say ( nLin+5 , 0075, "5. COMPOSICIÓN SALARIAL", oFont08n )   //
oPrint:Line( nLin+40, 0044, nLin+40, nColMax-7,  , "-4")
nLin+=80

oPrint:say ( nLin, 0410, "Concepto", oFont08n)
oPrint:say ( nLin, 0905, "Monto (Bs)", oFont08n)
oPrint:Line( nLin+35, 0075, nLin+35, 1044,  , "-2")	// linha cabec

nLin+=40
oPrint:say ( nLin, 0080, "5.1 "+"Haber básico", oFont08)
oPrint:say ( nLin, 0880, Transform(nTotA, "@E 999,999,999.99"), oFont08)	//campo haber basico (A)
oPrint:Line( nLin+35, 0075, nLin+35, 1044,  , "-2")
nLin+=40
oPrint:say ( nLin, 0080, "5.2 "+"Bono de antigüedad"	, oFont08)
oPrint:say ( nLin, 0880, Transform(nTotB, "@E 999,999,999.99"), oFont08)	//campo bono de antiguedad (B)
oPrint:Line( nLin+35, 0075, nLin+35, 1044,  , "-2")
nLin+=40
oPrint:say ( nLin, 0080, "5.3 "+"Bono de producción"	, oFont08)
oPrint:say ( nLin, 0880, Transform(nTotD, "@E 999,999,999.99"), oFont08 )	//campo bono de antiguedad (B)
oPrint:Line( nLin+35, 0075, nLin+35, 1044,  , "-2")
nLin+=40
oPrint:say ( nLin, 0080, "5.4 "+"Subsidio de frontera", oFont08 )
oPrint:say ( nLin, 0880, Transform(nTotO, "@E 999,999,999.99"), oFont08 )	//campo bono de antiguedad (B)
oPrint:Line( nLin+35, 0075, nLin+35, 1044,  , "-2")
nLin+=40
oPrint:say ( nLin, 0080, "5.5 "+"Trabajo extraordinario y nocturno", oFont08)
oPrint:say ( nLin, 0880, Transform(nTotC, "@E 999,999,999.99"), oFont08 )  //campo pago por horas extraordinarias (C)
oPrint:Line( nLin+35, 0075, nLin+35, 1044,  , "-2")
nLin+=40
oPrint:say ( nLin, 0080, "5.6 "+"Pago dominical y domingo trabajado", oFont08)
oPrint:say ( nLin, 0880, Transform(nTotE, "@E 999,999,999.99"), oFont08 )	//campo bono de antiguedad (B)
oPrint:Line( nLin+35, 0075, nLin+35, 1044,  , "-2")
nLin+=40
oPrint:say ( nLin, 0080, "5.7 "+"Otros bonos"	, oFont08)

oPrint:say( nLin, 0880, Transform(nTotF, "@E 999,999,999.99"), oFont08 )	//campo otros bonos (D+E+F)
oPrint:Line( nLin+35, 0075, nLin+35, 1044,  , "-2")
nLin+=40
oPrint:Fillrect( {nLin, 0076, nLin+33, 0869 }, oBrushC, "-2") // Quadro na Cor Cinza
oPrint:Fillrect( {nLin, 0873, nLin+33, 1043 }, oBrushC, "-2") // Quadro na Cor Cinza
oPrint:say ( nLin, 0080, "5.8 "+"Total ganado", oFont08)
oPrint:say ( nLin, 0880, Transform(nTotG, "@E 999,999,999.99"), oFont08)	//campo total ganado (G)
oPrint:Line( nLin+35, 0075, nLin+35, 1044,  , "-2")
nLin+=40
oPrint:say ( nLin, 0080, "5.9 "+"Aporte a las AFPs", oFont08)
oPrint:Line( nLin+35, 0075, nLin+35, 1044,  , "-2")
oPrint:say ( nLin, 0880, Transform(nTotH, "@E 999,999,999.99"), oFont08)	//campo A.F.P (H)
nLin+=40
oPrint:say ( nLin, 0080, "5.10 "+"RC-IVA", oFont08)
oPrint:Line( nLin+35, 0075, nLin+35, 1044,  , "-2")
oPrint:say ( nLin, 0880, Transform(nTotI, "@E 999,999,999.99"), oFont08)	//campo R.C. - I.V.A(I)
nLin+=40
oPrint:say ( nLin, 0080, "5.11 "+"Otros descuentos", oFont08)
oPrint:Line( nLin+35, 0075, nLin+35, 1044,  , "-2")
oPrint:say ( nLin, 0880, Transform(nTotJ, "@E 999,999,999.99"), oFont08)
nLin+=40
oPrint:Fillrect( {nLin, 0076, nLin+33, 0869 }, oBrushC, "-2") // Quadro na Cor Cinza
oPrint:Fillrect( {nLin, 0873, nLin+33, 1043 }, oBrushC, "-2") // Quadro na Cor Cinza
oPrint:say ( nLin, 0080, "5.12 "+"Total descuentos", oFont08)
oPrint:say ( nLin, 0880, Transform(nTotL, "@E 999,999,999.99"), oFont08)
oPrint:Line( nLin+35, 0075, nLin+35, 1044,  , "-2")
nLin+=40
oPrint:Fillrect( {nLin, 0076, nLin+33, 0869 }, oBrushC, "-2") // Quadro na Cor Cinza
oPrint:Fillrect( {nLin, 0873, nLin+33, 1043 }, oBrushC, "-2") // Quadro na Cor Cinza
oPrint:say ( nLin, 0080, "5.13 "+"Líquido pagable", oFont08)
oPrint:say ( nLin, 0880, Transform(nTotG-nTotL, "@E 999,999,999.99"), oFont08)

oPrint:Box ( nLin1+80, 0075, nLin+35, 1045 )				// Monta o box 5.
oPrint:Line( nLin1+80, 0870, nLin+35, 0870,  , "-2")		// Monta a linha vertical do box 5.

nLin+=80

nLinP	:= nLin

oPrint:Line( nLin1, 1250, nLinP, 1250,  , "-2")	// linha vert entre os quadros 5 e 6

nLin	:= nLin1	// regressa a nLin para os quadros 6 e 7

oPrint:say ( nLin+5 , 1330, "6. TRABAJADORES", oFont08n )   //
nLin+=80

oPrint:say ( nLin, 1945, "Varones", oFont08)
oPrint:say ( nLin, 2075, "Mujeres", oFont08)
oPrint:say ( nLin, 2210, " Total", oFont08)
oPrint:Line( nLin+35, 1330, nLin+35, 2320,  , "-2")	// linha cabec

nLin+=40
oPrint:say ( nLin, 1340, "6.1 "+"Total trabajadores", oFont08)
oPrint:say ( nLin, 1960, Transform(nAtivosM, "@E 999,999"), oFont08)	//campo
oPrint:say ( nLin, 2100, Transform(nAtivosF, "@E 999,999"), oFont08)	//campo
oPrint:Fillrect( {nLin, 2181, nLin+33, 2319 }, oBrushC, "-2") // Quadro na Cor Cinza
oPrint:say ( nLin, 2230, Transform(nAtivosM+nAtivosF, "@E 999,999"), oFont08)	//campo
oPrint:Line( nLin+35, 1330, nLin+35, 2320,  , "-2")
nLin+=40
oPrint:say ( nLin, 1340, "6.2 "+"Personas jubiladas", oFont08)
oPrint:say ( nLin, 1960, Transform(nJubilaM, "@E 999,999"), oFont08)	//campo
oPrint:say ( nLin, 2100, Transform(nJubilaF, "@E 999,999"), oFont08)	//campo
oPrint:Fillrect( {nLin, 2181, nLin+33, 2319 }, oBrushC, "-2") // Quadro na Cor Cinza
oPrint:say ( nLin, 2230, Transform(nJubilaM+nJubilaF, "@E 999,999"), oFont08)	//campo
oPrint:Line( nLin+35, 1330, nLin+35, 2320,  , "-2")
nLin+=40
oPrint:say ( nLin, 1340, "6.3 "+"Personas extranjeras", oFont08)
oPrint:say ( nLin, 1960, Transform(nExtraM, "@E 999,999"), oFont08)	//campo
oPrint:say ( nLin, 2100, Transform(nExtraF, "@E 999,999"), oFont08)	//campo
oPrint:Fillrect( {nLin, 2181, nLin+33, 2319 }, oBrushC, "-2") // Quadro na Cor Cinza
oPrint:say ( nLin, 2230, Transform(nExtraM+nExtraF, "@E 999,999"), oFont08)	//campo
oPrint:Line( nLin+35, 1330, nLin+35, 2320,  , "-2")
nLin+=40
oPrint:say ( nLin, 1340, "6.4 "+"Personas con discapacidad", oFont08)
oPrint:say ( nLin, 1960, Transform(nDiscapaM, "@E 999,999"), oFont08)	//campo
oPrint:say ( nLin, 2100, Transform(nDiscapaF, "@E 999,999"), oFont08)	//campo
oPrint:Fillrect( {nLin, 2181, nLin+33, 2319 }, oBrushC, "-2") // Quadro na Cor Cinza
oPrint:say ( nLin, 2230, Transform(nDiscapaM+nDiscapaF, "@E 999,999"), oFont08)	//campo

oPrint:Box ( nLin1+80, 1330, nLin+35, 2320 )				// Monta o box 6.
oPrint:Line( nLin1+80, 1920, nLin+35, 1920,  , "-2")		// Monta as 3 linhas verticais do box 6.
oPrint:Line( nLin1+80, 2050, nLin+35, 2050,  , "-2")
oPrint:Line( nLin1+80, 2180, nLin+35, 2180,  , "-2")

nLin:=nLinP  // regresa linha original

oPrint:Line( nLin  , 0044, nLin, nColMax-7,  , "-4")
oPrint:say ( nLin+5 , 0075, "7. COMPROBANTE DE DEPÓSITO", oFont08n )   //
oPrint:Line( nLin+40, 0044, nLin+40, nColMax-7,  , "-4")
nLin+=80

oPrint:say ( nLin, 0085, "7.1 Nº de comprobante de depósito", oFont08 )   //
oPrint:Box ( nLin-5, 0570, nLin+33, 0950 )					//box
oPrint:say ( nLin, 0590,	cComprDep,oFont08)	   		//campo  

oPrint:say ( nLin, 1045, "7.2 Fecha de depósito", oFont08 )   //
oPrint:Box ( nLin-5, 1380, nLin+33, 1580 )					//box
oPrint:say ( nLin, 1420,	DToC(dFechaDep),oFont08)	   		//campo  

oPrint:say ( nLin, 1700, "7.3 Monto de depósito (Bs)", oFont08 )   //
oPrint:Box ( nLin-5, 2090, nLin+33, nColMax-30 )			//box
oPrint:say ( nLin, 2110, Transform(nMontoDep, "@E 999,999,999.99"), oFont08)
nLin+=060

oPrint:Line( nLin  , 0044, nLin, nColMax-7,  , "-4")
nLin+=40

oPrint:say ( nLin, 0075, "8. OBSERVACIONES", oFont08n )   //
oPrint:Box ( nLin-5, 0400, nLin+73, nColMax-30 )			//box

oPrint:say ( nLin+10	, 0420,cObservac,oFont08)	   		//campo  
nLin+=105

oPrint:Line( nLin  , 0044, nLin, nColMax-7,  , "-4")
nLin+=25
oPrint:say ( nLin		, 0085, "IMPORTANTE: Los derechos laborales de las trabajadoras y los trabajadores son irrenunciables y son nulas las convenciones contrarias o que tiendan a burlar sus efectos, por lo tanto", oFont08 )   //
oPrint:say ( nLin+35	, 0085, "los datos contenidos en el presente formulario y los documentos parte de éste trâmite, no causan estado ni revisten el sello de cosa juzgada.", oFont08 )   //
oPrint:Line( nLin+95 , 0044, nLin+95 , nColMax-7,  , "-4")

nLin+=195

oPrint:say ( nLin-3, 0100, cEmpregNome, oFont08)     //campo nombre del empleador y/o representante legal
oPrint:say ( nLin	  , 0080, Replicate("_",58), oFont09)
oPrint:say ( nLin   , 1300, Replicate("_",58), oFont09)
oPrint:say ( nLin+33, 0120, "NOMBRE DEL EMPLEADOR O REPRESENTANTE LEGAL", oFont08)		//
oPrint:say ( nLin+33, 1400, "FIRMA DEL EMPLEADOR O REPRESENTANTE LEGAL", oFont08)		//

nLin+=130
oPrint:say ( nLin  , 0085, "Nº de Documento de identidad", oFont08)		//
oPrint:Box ( nLin-8, 0570, nLin+38, 1070 )			//box
oPrint:say ( nLin  , 0590, cEmpregCIC, oFont08)		//campo nº de docuento de identidad

nLin+=60
oPrint:say ( nLin  , 0085, "Lugar de presentación", oFont08)		//
oPrint:Box ( nLin-8, 0570, nLin+38, 1070 )			//box
oPrint:say ( nLin  , 0590, aInfo[5], oFont08)		//campo

oPrint:say ( nLin  , 1730, "Fecha de presentación", oFont08)		//
oPrint:Box ( nLin-8, 2040, nLin+38, 2230 )			//box
oPrint:say ( nLin  , 2070, DToC(dFechaPres), oFont08)		//campo

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ AjustaHlpº Autor ³Ricardo Berti       º Data ³  03/12/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Helps de Perguntas 			                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPER692BOL                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function AjustaHlp()

Local cPerg 	:= "GPR692BOL"
Local aRegs 	:= {}
Local aHelpPor	:= {}
Local aHelpSpa	:= {}
Local aHelpEng	:= {}
Local aHelp		:= {}
Local aHelpE	:= {}
Local aHelpI	:= {}

Local lUpDate 	:= .T.

// Help .GPR692BOL03.
aHelpPor := {"Informe o mês e ano (período fechado) " ,;
			 "para a geração do relatório, no ",;
			 "formato MMAAAA."}
aHelpEng := {"Enter the month and year for generating",;
			 " the report, using the format MMYYYY."}
aHelpSpa := {"Informe el mes y el año (periodo ",;
			 "cerrado) para generar el informe ",;
			 "en el formato MMAAAA."}
PutSX1Help("P."+cPerg+"03.",aHelpPor,aHelpEng,aHelpSpa,lUpDate)

aHelpPor := {'Informe se deseja imprimir por',;
			 'filial ou por empresa.'}
aHelpSpa := {'Informe se desea el documento',;
			 'por sucursal o empresa.'}			 
aHelpEng := {'Inform is want to print per' ,;
			 'branch or per company.'}
PutSX1Help("P."+cPerg+"12.",aHelpPor,aHelpEng,aHelpSpa,lUpDate)

aHelpPor := {'Informe o código da matriz.'}
aHelpSpa := {'Informe el codigo de la casa matriz.'}
aHelpEng := {'Inform the code matrix.'}
PutSX1Help("P."+cPerg+"13.",aHelpPor,aHelpEng,aHelpSpa,lUpDate)

aHelpPor	:=	{}
aHelpSpa	:=	{}
aHelpEng	:=	{}

aAdd(aHelpPor, 'Tabela S007, não está preenchida.' )
aAdd(aHelpEng, 'Table S007 is not filled out.' )
aAdd(aHelpSpa, 'Tabla S007 no esta completada.' )
PutSX1Help( "P"+'GPR690S007', aHelpPor, aHelpEng, aHelpSpa,lUpDate)	 

aHelpPor	:=	{}
aHelpSpa	:=	{}
aHelpEng	:=	{}

aAdd(aHelpPor, 'Preencha a tabela S007.' )
aAdd(aHelpEng, 'Preencha a tabela S007.' )
aAdd(aHelpSpa, 'Complete la tabla S007.' )
PutSX1Help( "S"+'GPR690S007', aHelpPor, aHelpEng, aHelpSpa,lUpDate)	 

aHelp := { "Informe o tipo da Declaração: ",;
     	       "Original ou Retificatória."}
aHelpE:= { "Informe el tipo de la Declaración: ",;
		   "Original o Rectificatoria." } 
aHelpI:= aHelpE
PutSX1Help("P."+cPerg+"15.",aHelp,aHelpI,aHelpE,lUpDate)

aHelp := { "Registrar o numero de comprovante de ",;
     	       "depósito efetuado ao Banco União."}
aHelpE:= { "Registrar el numero de comprobante de ",;
		   "depósito efectuado al Banco Unión." } 
aHelpI:= aHelpE
PutSX1Help("P."+cPerg+"16.",aHelp,aHelpI,aHelpE,lUpDate)

aHelp := { "Registrar a data em que se efetuou",;
     	       " o depósito."}
aHelpE:= { "Registrar la fecha en la que se ",;
		   "efectuó el depósito." } 
aHelpI:= aHelpE
PutSX1Help("P."+cPerg+"17.",aHelp,aHelpI,aHelpE,lUpDate)

aHelp := { "Registrar o valor de depósito em Bs." }
aHelpE:= { "Registrar el monto de depósito en Bs."} 
aHelpI:= aHelpE
PutSX1Help("P."+cPerg+"18.",aHelp,aHelpI,aHelpE,lUpDate)

aHelp := { "Registrar qualquer observação que ",;
     	       "considere pertinente."}
aHelpE:= { "Registrar cualquier observación que ",;
		   "considere pertinente." } 
aHelpI:= aHelpE
PutSX1Help("P."+cPerg+"19.",aHelp,aHelpI,aHelpE,lUpDate)

aHelp := { "Data de apresentação do formulário."}
aHelpE:= { "Fecha de presentación del formulario." } 
aHelpI:= aHelpE
PutSX1Help("P."+cPerg+"20.",aHelp,aHelpI,aHelpE,lUpDate)

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³             Grupo   Ordem    Perg.Port.                            Perg.Esp.                               Perg.Ingles                      Variavel    Tipo     Tamanho  Decimal Presel   GSC    Valid         Var01        Def01  DefSPA1    DefEng1    Cnt01    Var02    Def02        DefSpa2  DefEng2	 Cnt02     Var03    Def03        DefSpa3   DefEng3    Cnt03    Var04    Def04    DefSpa4    DefEng4     Cnt04 	    Var05     Def05     DefSpa5     DefEng5     Cnt05  	  XF3      GrgSxg     cPyme    aHelpPor    aHelpEng	   aHelpSpa      cHelp      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd( aRegs,{ cPerg ,  '01'  , "Filial De?"                       , "¿De Sucursal?"                       , "From Brench?"                   ,  "mv_ch1" ,  "C" ,    FWGETTAMFILIAL    ,   0   ,   0   , "G" , ""          , "MV_PAR01" ,  ""    ,    ""   ,    ""   ,  ""   ,  " "  ,   ""          ,   ""   ,  ""   ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "XM0",     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHFILDE."} )
Aadd( aRegs,{ cPerg ,  '02'  , "Filial Até?"                      , "¿A Sucursal?"                      , "To Brench?"                     ,  "mv_ch2" ,  "C" ,    FWGETTAMFILIAL    ,   0   ,   0   , "G" , "naovazio"  , "MV_PAR02" ,  ""    ,    ""   ,    ""   ,  ""   ,  " "  ,   ""          ,   ""   ,  ""   ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "XM0",     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHFILAT."} )
Aadd( aRegs,{ cPerg ,  '03'  , "Mes/Ano Competência?" 	   			, "¿Mes/Ano Competencia?"      			 , "Accrual Month/Year?"				 ,  "mv_ch3" ,  "C" ,    6    ,   0   ,   0   , "G" , "FCHKCOMP()", "MV_PAR03" ,  ""    ,    ""   ,    ""   ,  ""   ,  " "  ,   ""          ,   ""   ,  ""   ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  ""  ,     " "   ,   "S"   ,,,,".GPR692BOL03."  } )  
Aadd( aRegs,{ cPerg ,  '04'  , "Matrícula De?"                    , "¿De Matricula?"                      , "From Registration?"             ,  "mv_ch4" ,  "C" ,    6    ,   0   ,   0   , "G" , ""          , "MV_PAR04" ,  ""    ,    ""   ,    ""   ,  ""   ,  " "  ,   ""          ,   ""   ,  ""   ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "SRA",     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHMATD." } )
Aadd( aRegs,{ cPerg ,  '05'  , "Matrícula Até?"                   , "¿A Matricula?"                     , "To Registration?"               ,  "mv_ch5" ,  "C" ,    6    ,   0   ,   0   , "G" , "naovazio"  , "MV_PAR05" ,  ""    ,    ""   ,    ""   ,  ""   ,  " "  ,   ""          ,   ""   ,  ""   ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "SRA",     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHMATA." } )
Aadd( aRegs,{ cPerg ,  '06'  , "Centro de Custo De?"              , "¿De Centro de Costo?"                , "From Cost Center?"              ,  "mv_ch6" ,  "C" ,    9    ,   0   ,   0   , "G" , ""          , "MV_PAR06" ,  ""    ,    ""   ,    ""   ,  ""   ,  " "  ,   ""          ,   ""   ,  ""   ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "CTT",     "004" ,   "S"   ,  ""       ,   ""       , ""         ,".RHCCDE." } )
Aadd( aRegs,{ cPerg ,  '07'  , "Centro de Custo Até?"             , "¿A Centro de Costo?"               , "To Cost Center?"                ,  "mv_ch7" ,  "C" ,    9    ,   0   ,   0   , "G" , "naovazio"  , "MV_PAR07" ,  ""    ,    ""   ,    ""   ,  ""   ,  " "  ,   ""          ,   ""   ,  ""   ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "CTT",     "004" ,   "S"   ,  ""       ,   ""       , ""         ,".RHCCAT." } )
Aadd( aRegs,{ cPerg ,  '08'  , "Nome De?"                         , "¿De Nombre?"                         , "From Name?"                     ,  "mv_ch8" ,  "C" ,    30   ,   0   ,   0   , "G" , ""          , "MV_PAR08" ,  ""    ,    ""   ,    ""   ,  ""   ,  " "  ,   ""          ,   ""   ,  ""   ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "   ",     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHNOMED."} )
Aadd( aRegs,{ cPerg ,  '09'  , "Nome Até?"                        , "¿A Nombre?"                        , "To Name?"                       ,  "mv_ch9" ,  "C" ,    30   ,   0   ,   0   , "G" , "naovazio"  , "MV_PAR09" ,  ""    ,    ""   ,    ""   ,  ""   ,  " "  ,   ""          ,   ""   ,  ""   ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "   ",     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHNOMEA."} )
Aadd( aRegs,{ cPerg ,  '10'  , "Situações a Imp.?"                , "¿Situaciones p/ Imp.?"               , "Status to Print?"               ,  "mv_chA" ,  "C" ,    5    ,   0   ,   0   , "G" , "fSituacao" , "MV_PAR10" ,  ""    ,    ""   ,    ""   ,  ""   ,  " "  ,   ""          ,   ""   ,  ""   ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  ""  ,     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHSITUA."} )
Aadd( aRegs,{ cPerg ,  '11'  , "Categorias a Imp.?"               , "¿Categorias p/ Imp.?"                , "Categories to Print?"           ,  "mv_chB" ,  "C" ,    15   ,   0   ,   0   , "G" , "fCategoria", "MV_PAR11" ,  ""    ,    ""   ,    ""   ,  ""   ,  " "  ,   ""          ,   ""   ,  ""   ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  ""  ,     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHCATEG."} )
Aadd( aRegs,{ cPerg ,  '12'  , "Totaliza Por?"        			   , "¿Totaliza Por?"           		   , "Total By?"                 	  ,  "mv_chC" ,  "N" ,    1    ,   0   ,   1   , "C" , ""  	        , "MV_PAR12" ,"Filial","Sucursal","Branch",  ""   ,  " "  ,   "Empresa"   ,"Empresa","Company", " "  ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  ""  ,     " "   ,  	"S"   ,,,,".GPR692BOL12."  } ) 
Aadd( aRegs,{ cPerg ,  '13'  , "Matriz?"        			   	   , "¿Matriz?"           		   		   , "Matrix?"                 	  	  ,  "mv_chD" ,  "C" ,FWGETTAMFILIAL,0 ,   0   , "G" , "naovazio"  , "MV_PAR13" ,""	  ,""		,"" 	  ,  SRA->RA_FILIAL ,  " "  ,   ""   	   ,""		,""		, " "  	  ,  " "  ,  " " ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  "XM0",     " "   ,  "S"   ,,,,".GPR692BOL13."  } ) 
Aadd(aRegs,{cPerg, "14","Processos ?"   , "¿Procesos?"      , "Processes ?"	,  "mv_chE","C",90,0,0, "G" , "fListProc() .and. NaoVazio()", "MV_PAR14" ,  ""			     ,	  ""		     ,    ""		     ,  ""   ,  " "  ,   ""					  ,   ""				  ,  ""					  ,   " "   ,  " "  ,  " "          ,  " "   			 ,   " "             ,   " "    ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , ""   ,     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHPRO."} ) 
//Aadd(aRegs,{cPerg, "15","Roteiro ?"     , "¿Procedimiento ?", "Advance ? " ,  "mv_chF","C",30,0,0, "G" , "fRoteiro() .and. NaoVazio()"	 , "MV_PAR15" ,  ""			     ,	  ""		     ,    ""		     ,  ""   ,  " "  ,   ""					  ,   ""				  ,  ""					  ,   " "   ,  " "  ,  " "          ,  " "   			 ,   " "             ,   " "    ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , ""   ,     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHROT."} ) 
Aadd(aRegs,{cPerg,'15',"Tipo de Declaração?"     			   , "¿Tipo de Declaración ?"         		   , "Type form?"                 	  ,  "mv_chF" ,  "N" ,    1    ,   0   ,   1   , "C" , ""  	        , "MV_PAR15" ,"Original","Original","Original",  ""   ,  " "  ,   "Retificatoria","Rectificatoria","Rectifying", " "  ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  ""  ,     " "   ,  	"S"   ,,,,".GPR692BOL15."  } ) 
Aadd(aRegs,{cPerg,"16","Num.Comprov.Dep.?" ,"¿Num.Comprob.Dep.?","Num.Comprov.Dep.:"  ,"mv_chg","C",20,0,0,"G",""          ,"MV_PAR16","","","","","","","","","","","","","","","","","","","","","","","","","","","S",,,,".GPR692BOL16."})
Aadd(aRegs,{cPerg,"17","Data de depósito?","¿Fecha de depósito ?","Date of deposit?","mv_chh","D",8,0,0,"G","","MV_PAR17","","","","","","","","","","","","","","","","","","","","","","","","","","","S","","","",".GPR692BOL17."})
Aadd(aRegs,{cPerg,"18","Valor de dep.?" ,"¿Monto de dep.?","Value of deposit?"  ,"mv_chi","N",14,2,0,"G",""          ,"MV_PAR18","","","","","","","","","","","","","","","","","","","","","","","","","","","S",,,,".GPR692BOL18.","@E 999,999,999.99"})
Aadd(aRegs,{cPerg,"19","Observações?" ,"¿Observaciones?","Notes?"  ,"mv_chj","C",99,0,0,"G",""          ,"MV_PAR19","","","","","","","","","","","","","","","","","","","","","","","","","","","S",,,,".GPR692BOL19."})
Aadd(aRegs,{cPerg,"20","Data apresentação?","¿Fecha presentación?","Date of deposit?","mv_chk","D",8,0,0,"G","","MV_PAR20","","","","","","","","","","","","","","","","","","","","","","","","","","","S","","","",".GPR692BOL20."})

ValidPerg(aRegs,cPerg,.F.)			//-- Inclui Pergunta    

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PerCompAGUºAutor  ³Microsiga		     º Data ³  03/12/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna Periodos abertos e fechados para Aguinaldo, 		  º±±                                                            º±±
±±º          ³ref.data de competencia					                  º±± 
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPER690                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function PerCompAGU(cFilAux, aPerAberto, aPerFechado, aPerTodos, cMes, cAno)

Local nAux                                                                
Local aPerAb  := {}
Local aPerFech:= {}                                                      

aPerAberto  := {}
aPerFechado := {}
aPerTodos   := {}

	fRetPerComp( cMes , cAno , cFilAux, , , @aPerAb , @aPerFech , @aPerTodos )  
	
	//guarda o conteudo de aPerAb e aPerFech, pois a cada chamada a funcao fRetPerComp zera os arrays   
	If !len(aPerAb)<1
		For nAux:=1 to len(aPerAb)
			If( Empty(aPerAb[nAux,8]) .Or. aPerAb[nAux,8] $ "AGU|FOL|FIN" )
				aAdd(aPerAberto, aPerAb[nAux])
				Exit
			EndIf
		Next nAux
	Endif
	
	If !len(aPerFech)<1
		For nAux:= 1 to len(aPerFech)
			If( Empty(aPerFech[nAux,8]) .Or. aPerFech[nAux,8] $ "AGU|FOL|FIN" )
				aAdd(aPerFechado, aPerFech[nAux])
				Exit
			EndIf
		Next nAux
	Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ConvQry   ºAutor  ³Microsiga           º Data ³  27/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descri‡„o ³ Convertir a expreción sql un campo informado con un listbox³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ConvQry(cExp1,cExp2)    									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp1: Cadena de caracteres que retorna el listbox		  ³±±
±±³          ³ cExp2: Campo del diccionario de datos					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER690  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ConvQry(cLista,cCampo)
Local cTxt		:=''
Local nTamReg	:= TamSX3(cCampo)[1]
Local nCont		:=0
/*	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Genera texto para usar  para usar despues en Query             ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cLista:=AllTrim(cLista)

For nCont := 1 To Len( cLista ) Step nTamReg
	cTxt+="'"+SubStr( cLista , nCont , nTamReg )+"',"
Next
cTxt:=substr(cTxt,1,len(cTxt)-1)
Return ( cTxt )
