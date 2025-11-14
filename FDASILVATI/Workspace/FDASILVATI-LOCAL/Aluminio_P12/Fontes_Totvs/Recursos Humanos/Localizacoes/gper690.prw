#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPER690.CH" 
#DEFINE   nColMax	2350
#DEFINE   nLinMax	2960
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPER690   ºAutor  ³Erika Kanamori         º Data ³  01/31/08          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Geracao do Formulario Trimestral de Planillas de Sueldos y            º±±
±±º          ³Salarios y Accidentes de Trabajo.                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                                   º±±
±±ÇÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¶±±
±±º         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                       º±±
±±ÇÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¶±±
±±ºProgramador ³ Data   ³ BOPS ³  Motivo da Alteracao                               º±±
±±ÇÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¶±±
±±º            ajuste para versao 10                                                º±±
±±ÇÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¶±±
±±ºClaudinei S.³16/02/12³00000002663/2012³Ajuste na IMPBOL para que os Eventuales e º±±
±±º      	   ³        ³          TELMJY³Permanentes sejam definidos no RA_TPCONTR.º±±
±±ºR.Berti     ³07/03/12³TEPKFE          ³Nao emite caso nao hajam periodos ab/fech.º±±
±±º      	   ³        ³                ³Ajuste no acesso RCH em amb.c/Gestao Corp.º±±
±±ºR.Berti     ³11/05/12³TEYYPN          ³Logos Minist.Trabalho e incluido campo RUCº±±
±±ºLeandro Dr. ³05/06/12³TFDEFJ          ³Ajuste para totalizar por empresa.        º±±
±±ºLeandro Dr. ³06/06/12³TFDMJ4          ³Ajuste na totalizacao de funcionarios.    º±±
±±ºM. Silveira ³20/08/12³TFMBKS          ³Ajuste p/ imprimir no box3 somente valoresº±±
±±º      	   ³        ³                ³do ultimo mes do trimestre.               º±±
±±ºM. Silveira ³06/05/12³TFQHN5          ³Ajuste p/demonstrar separados os descontosº±±
±±º      	   ³        ³                ³I, J e K.                                 º±± 
±±ºClaudinei S.³13/11/12³00000026290/2012³Inclusao de help quando a S007 nao estiverº±±
±±º      	   ³        ³TFXBHE          ³preenchida.                               º±± 
±±ºM. Silveira ³07/01/14³TIEBXB          ³Diversos ajustes realizados:              º±±
±±º      	   ³        ³                ³-Dados de Ausencias conforme a SR8 e RCM  º±±
±±º      	   ³        ³                ³-Retirada linha Fundo Solidario do item 3 º±±
±±º      	   ³        ³                ³-Corrigida a verificacao da tabela S006.  º±±
±±º      	   ³        ³                ³-Uso da Tab.S007 p/ definir o responsavel.º±±
±±º      	   ³        ³                ³-Checa atualizacoes obrigatorias.         º±±
±±ºR.Berti     ³28/07/12³TILTNZ          ³Ajustes e continuacao da MIT de TIEBXB:   º±±
±±º      	   ³        ³                ³-Inclusao perguntas: Processos e Roteiros,º±±
±±º      	   ³        ³                ³-Ajustes:RCM,SR8 e nova cons.padrao S06BOLº±±
±±ºR.Berti     ³19/10/15³TSFUPI          ³Ajustes no layout ref. 'Gestion 2014'  '  º±±
±±ºGabriel A.  ³19/09/16³TVRJKF          ³Ajuste no processamento para considerar   º±±
±±º            ³        ³                ³corretamente os processos com menos de 4  º±±
±±º            ³        ³                ³dígitos.                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 

Function GPER690()
                             
Local cMes
Local cAno
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Define Variaveis Locais (Basicas)                            ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Local cDesc1 		:= STR0001		//"Formulario Trimestral de Planillas de Sueldos y Salarios y Accidentes de Trabajo"
Local cDesc2 		:= STR0002		//"Se imprimira de acuerdo con los parametros solicitados por el usuario."
Local cDesc3 		:= STR0003		//"Obs.: Debe imprimirse un Formulario Trimestral para cada Filial."
Local cString		:= "SRA"        // alias do arquivo principal (Base)
Local cMsgDic		:= ""			//Mensagem para validacao de dicionario de dados

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Define Variaveis Private(Basicas)                            ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private nomeprog	:= "GPER690"
Private aReturn 	:={ , 1,, 2, 2, 1,"",1 }
Private nLastKey 	:= 0
Private cPerg   	:= "GPR690"

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis Utilizadas na funcao IMPR                          ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private Titulo	    := STR0004		//Formulário Trimestral de Planillas de Sueldos y Salarios y Accidentes de Trabajo - Declaración Jurada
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
Private cProcedi	:= ""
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

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funcao checa alguma atualizacao obrigatoria que impede a   ³
//³geracao do relatorio Trimestral.                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
fChkUpd( @cMsgDic )
If !Empty(cMsgDic)
	MsgAlert( cMsgDic ) 
	Return()
EndIf

AjustaHlp()

pergunte("GPR690",.F.)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Envia controle para a funcao SETPRINT                        ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
wnrel:="GPER690"            //Nome Default do relatorio em Disco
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
³ mv_par15        //  Roteiro ?                          	   ³
³ mv_par16        //  Tipo Declaracao: 1-Original 2-Rectificatoria³
³ mv_par17        //  Num.comprovante deposito             	   ³
³ mv_par18        //  Data deposito    			         	   ³
³ mv_par19        //  Valor deposito    			         	   ³
³ mv_par20        //  Observacoes	    			         	   ³
³ mv_par21        //  Data apresentacao 			         	   ³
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
cProcedi	:= If( Empty(mv_par15),"'FOL'", ConvQry(AllTrim(mv_par15),"RD_ROTEIR"))
nTipoForm	:= mv_par16
cComprDep	:= mv_par17
dFechaDep	:= mv_par18
nMontoDep	:= mv_par19
cObservac	:= mv_par20
dFechaPres	:= mv_par21

dDataRef 	:= cToD( "01/" + cMes + "/" + cAno)

cEmpregNome	:= fTabela("S007",1,10 )
cEmpregCIC	:= fTabela("S007",1,11 )

	//-- Objeto para impressao grafica
	oPrint 	:= TMSPrinter():New( STR0004 ) //"Formulário Único de Prestación Trimestral de Planillas de Sueldos y 
											//Salarios y Accidentes de Trabajo - Declaración Jurada" 	                                 
	oPrint:SetPortrait()               


Titulo := STR0004//Formulário Trimestral de Planillas de Sueldos y Salarios y Accidentes de Trabajo - Declaración Jurada


RptStatus({|lEnd| IMPBOL(@lEnd,wnRel,cString,.F., cMes, cAno )},Capital(Titulo))   

	oPrint:Preview()  							// Visualiza impressao grafica antes de imprimir
                                                                       
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IMPBOL    ºAutor  ³Erika Kanamori      º Data ³  01/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
 
Static Function IMPBOL(lEnd,wnRel,cString,lGeraLanc, cMes, cAno ) 

Local cAcessaSRA	:= &( " { || " + ChkRH( "GPER690" , "SRA", "2" ) + " } " )       
Local cFim := cFilAnt:= ""           
Local cCajaNac := ""
Local cCaj2Nac := ""
Local cFilAux
Local nA := nB := nC := nD := nE := 0
Local nF := nH := nI := nJ := nK := nO := nFS	:= 0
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
Local cSexo
//Vaviaveis private para impressao  
Private aInfo:= {}
Private cNSegSocial
Private cNEmpMTrab
Private cNNit
Private cNRuc
Private cActividad
Private cCorrElectr
Private nAdmitiM	:= nAdmitiF	:= nDemitiM	:= nDemitiF := 0
Private nTotA		:= nTotB		:= nTotC		:= 0
Private nTotD		:= nTotE		:= nTotF		:= 0   
Private nTotH		:= nTotI		:= nTotJ		:= nTotO := 0
Private nTotK		:=	nTotFS		:= 0
Private nTotTnoTrab	:= nTemporal	:= nPermParc	:= 0
Private nPermTotal	:= nMuerteM := nMuerteF	:= nEnferM := nEnferF := 0   
Private nCajaNac 	:= nOtrasCajas	:= nAccidM := nAccidF := nExtraM := nExtraF := 0
Private nAFPPrevis	:= nAFPFutBol	:= nMonCajaNac  := 0
Private nMonOtrCajas:= nMonAFPPrev  := nMonFutBol 	:= 0  
Private nEventuales	:= nPermanentes := 0            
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
  	cQuery += " RA_TNOTRAB, RA_CATFUNC, RA_TPAFP, RA_CAJSAL, RA_SITFOLH, RA_TPCONTR, RA_DEFIFIS, RA_SEXO" 		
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
					GeraImpBol(cMes, cAno, cFilAnt)   
				Endif
				
				//zera variaveis
				nAdmitiM	:= nAdmitiF	:= nDemitiM	:= nDemitiF := 0
				nMonAFPPrev := nMonFutBol := 0     
				nTotA		:= nTotB		:= nTotC	   := nTotD		  := nTotE :=	nTotL	:= 0
				nTotF		:= nTotH		:= nTotI	   := nTotJ		  := nTotK := nTotO := 0   
				nAtivosM := nAtivosF  := nEventuales	:= nPermanentes:= nTotTnoTrab := 0   
				nTemporal   := nPermParc  	:= nPermTotal  := nMuerteF := nMuerteM := 0
				nCajaNac    := nEnferM := nEnferF := nOtrasCajas := nAccidM := nAccidH := 0 
				nAFPPrevis  := nAFPFutBol 	:= nMonCajaNac := nMonOtrCajas:= 0 
				aTnoTrab:= {}
				nCaj2Nac := nExtraM := nExtraF := nJubilaM := nJubilaF := nDiscapaM := nDiscapaF :=0
				nMonCaj2Nac:=0
			EndIf
			 
			//Carrega os periodos abertos e fechados do trimestre               
			cFilAux:= (cQrySRA)->RA_FILIAL 
			PerCompTri(cFilAux, @aPerAberto, @aPerFechado, @aPerTodos, cMes, cAno )
			If len(aPerFechado) < 1 .And. FWModeAccess('RCH') == 'C' 
				cFilAux:= xFilial('RCH')
				PerCompTri(cFilAux, @aPerAberto, @aPerFechado, @aPerTodos, cMes, cAno )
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
		
		 //consiste se o funcionario foi empregado depois do trimestre em questao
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
			
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Procura no SRC registros do funcionario no periodo aberto, se houver   |
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		nQtdPer := Len(aPerAberto) 
		If !(nQtdPer < 1)           
			lSomaSRD := .F. //Se pesquisar o movimento mensal nao considera valores acumulados
			If lQuery
				cAlias := "SRC"                                                         
				cQrySRC := "QSRC"   
					
			    //busca periodos para formato Query
				cPeriodos   := "(" 
				For nAux:= 1 to (nQtdPer-1)
					cPeriodos += "'" + aPerAberto[nAux][1] + "',"
					aAdd( aDtAfas, { aPerAberto[nAux][5], aPerAberto[nAux][6] } )
				Next nAux
				aAdd( aDtAfas, { aPerAberto[nQtdPer][5], aPerAberto[nQtdPer][6] } )
				cPeriodos += "'" + aPerAberto[nQtdPer][1]+"')"
		
				//montagem da query
				cQuery := "SELECT "
				cQuery += " RC_FILIAL, RC_MAT, RC_PROCES, RC_ROTEIR, RC_PERIODO,RC_SEMANA, RC_VALOR, RC_PD "
				cQuery += " FROM " + RetSqlName(cAlias)
				cQuery += " WHERE "
				cQuery += " RC_FILIAL = '" + (cQrySRA)->RA_FILIAL + "' AND "
				cQuery += " RC_MAT ='" + (cQrySRA)->RA_MAT + "' AND "
			  	cQuery += " RC_PERIODO IN " + cPeriodos + " AND "
				If !(lAllProCs)
					cQuery	+= " RC_PROCES  IN (" + cProcessos + ") AND "
				EndIf
				cQuery += " RC_ROTEIR IN ("	+ cProcedi +") AND "
				cQuery += " D_E_L_E_T_=' ' "
				cQuery += " ORDER BY RC_FILIAL, RC_MAT, RC_PERIODO, RC_SEMANA"
					
				cQuery := ChangeQuery(cQuery)      
				aStruct := (cAlias)->(dbStruct())  
								
				If  MsOpenDbf(.T.,"TOPCONN",TcGenQry(, ,cQuery),cQrySRC,.T.,.T.)
					For nAux := 1 To Len(aStruct)
						If ( aStruct[nAux][2] <> "C" )
							TcSetField(cQrySRC,aStruct[nAux][1],aStruct[nAux][2],aStruct[nAux][3],aStruct[nAux][4])
						EndIf
					Next nAux
				Endif 
			Endif 
			                              
			If !lQuery                
				dbSelectArea(cQrySRC)
				dbSetOrder(7)  // RC_FILIAL+RC_MAT+RC_PERIODO+RC_SEMAN+...
			Endif 
					
			For nAux:=1 to len(aPerAberto)    

  			 If lAllProCs .Or. AllTrim(aPerAberto[nAux][7]) $ cProcessos

				(cQrySRC)->(dbGoTop())           	
				If !lQuery
					dbSeek( (cQrySRA)->(RA_FILIAL+RA_MAT)+ aPerAberto[nAux][1]+ aPerAberto[nAux][2])
				Else 
					While (cQrySRC)->(!Eof()) .And. !((cQrySRA)->(RA_FILIAL+RA_MAT)+ aPerAberto[nAux][1]+ aPerAberto[nAux][2] == (cQrySRC)->(RC_FILIAL+RC_MAT+RC_PERIODO+RC_SEMANA))
						(cQrySRC)->(dbSkip())
					End
				Endif

				While (cQrySRC)->(!Eof()) .And. (cQrySRA)->(RA_FILIAL+RA_MAT)+ aPerAberto[nAux][1]+ aPerAberto[nAux][2] == (cQrySRC)->(RC_FILIAL+RC_MAT+RC_PERIODO+RC_SEMANA)

					If ( ( !lAllProCs .And. aPerAberto[nAux][7] <> (cQrySRC)->(RC_PROCES) ) .Or.;
						 (!(cQrySRC)->(RC_ROTEIR) $ cProcedi) )
				   		(cQrySRC)->(dbSkip())
			   			Loop			   		
					EndIf

					//**************************************************************************
					//* Somente o ultimo mes deve ser considerado para composicao dos valores  *
					//* Esta alteracao foi ratificada pela consultoria da Bolivia em 07/2012   *
					//**************************************************************************
					If aPerAberto[len(aPerAberto)][1]+aPerAberto[len(aPerAberto)][2] == (cQrySRC)->(RC_PERIODO+RC_SEMANA)
						Do Case 
							Case PosSRV((cQrySRC)->RC_PD, (cQrySRA)->RA_FILIAL,"RV_INFSAL" ) == "A"
								nA+=(cQrySRC)->RC_VALOR
					    	Case PosSRV((cQrySRC)->RC_PD, (cQrySRA)->RA_FILIAL,"RV_INFSAL" ) == "B"
					    		nB+=(cQrySRC)->RC_VALOR
					   		Case PosSRV((cQrySRC)->RC_PD, (cQrySRA)->RA_FILIAL,"RV_INFSAL" ) == "C"
					    		nC+=(cQrySRC)->RC_VALOR
					  		Case PosSRV((cQrySRC)->RC_PD, (cQrySRA)->RA_FILIAL,"RV_INFSAL" ) == "D"
					    		nD+=(cQrySRC)->RC_VALOR
					  		Case PosSRV((cQrySRC)->RC_PD, (cQrySRA)->RA_FILIAL,"RV_CODFOL" ) == "1276"
					    		nO+=(cQrySRC)->RC_VALOR
					  		Case PosSRV((cQrySRC)->RC_PD, (cQrySRA)->RA_FILIAL,"RV_INFSAL" ) == "E"
					    		nE+=(cQrySRC)->RC_VALOR
					    	Case PosSRV((cQrySRC)->RC_PD, (cQrySRA)->RA_FILIAL,"RV_INFSAL" ) == "F"
					    		nF+=(cQrySRC)->RC_VALOR
					    	Case PosSRV((cQrySRC)->RC_PD, (cQrySRA)->RA_FILIAL,"RV_INFSAL" ) == "H" 
					    		nH+=(cQrySRC)->RC_VALOR
					    	Case PosSRV((cQrySRC)->RC_PD, (cQrySRA)->RA_FILIAL,"RV_INFSAL" ) == "I"
					    		nI+=(cQrySRC)->RC_VALOR
					    	Case PosSRV((cQrySRC)->RC_PD, (cQrySRA)->RA_FILIAL,"RV_INFSAL" ) == "J"
					    		nJ+=(cQrySRC)->RC_VALOR    
							Case PosSRV((cQrySRC)->RC_PD, (cQrySRA)->RA_FILIAL,"RV_INFSAL" ) == "K"
					    		nK+=(cQrySRC)->RC_VALOR
					    	Case PosSRV((cQrySRC)->RC_PD, (cQrySRA)->RA_FILIAL,"RV_CODFOL" ) == "1247"
					    		nFS+=(cQrySRC)->RC_VALOR
					   EndCase			    	
					EndIf
					/*
					//A pesquisa pelos afastamentos e enfermidades sera feita diretamente na SR8
					Do Case
					    Case (cQrySRC)->RC_PD == aCodFol[439,1]  
					    	nTemporal  += 1 
					    	nAccidTrim += 1
					    Case (cQrySRC)->RC_PD == aCodFol[770,1]
					    	nPermParc  += 1
					    	nAccidTrim += 1
					    Case (cQrySRC)->RC_PD == aCodFol[771,1]
					    	nPermTotal += 1
					    	nAccidTrim += 1
					    Case (cQrySRC)->RC_PD == aCodFol[772,1]
					    	nMuerte    += 1
					    	nAccidTrim += 1
					    Case (cQrySRC)->RC_PD == aCodFol[041,1]
					    	nEnfermedad+= 1
					EndCase
					*/
			   		(cQrySRC)->(dbSkip())
				End
			 EndIf	
			Next nAux
			(cQrySRC)->(dbCloseArea())
		Endif


		//procura registros do funcionario no SRD
		nQtdPer := Len(aPerFechado) 
		If !( nQtdPer < 1) 	
			lSomaSRD := .T.
			If lQuery
				cAlias := "SRD"                                                         
				cQrySRD := "QSRD"   
					
				//busca periodos para formato Query
				cPeriodos   := "(" 
				For nAux:= 1 to (nQtdPer-1)
					cPeriodos += "'" + aPerFechado[nAux][1] + "',"
					aAdd( aDtAfas, { aPerFechado[nAux][5], aPerFechado[nAux][6] } )
				Next nAux
				aAdd( aDtAfas, { aPerFechado[nQtdPer][5], aPerFechado[nQtdPer][6] } )
				cPeriodos += "'" + aPerFechado[nQtdPer][1]+"')"
						
				//montagem da query
				cQuery := "SELECT "
				cQuery += " RD_FILIAL, RD_MAT, RD_PROCES, RD_ROTEIR, RD_PERIODO, RD_SEMANA, RD_VALOR, RD_PD "
				cQuery += " FROM " + RetSqlName(cAlias)
				cQuery += " WHERE "
				cQuery += " RD_FILIAL = '" + (cQrySRA)->RA_FILIAL + "' AND "
				cQuery += " RD_MAT ='" + (cQrySRA)->RA_MAT + "' AND "
				cQuery += " RD_PERIODO IN " + cPeriodos + " AND "
				If !(lAllProCs)
					cQuery	+= " RD_PROCES  IN (" + cProcessos + ") AND "
				EndIf
				cQuery += " RD_ROTEIR IN ("	+ cProcedi  +") AND "
				cQuery += " D_E_L_E_T_=' ' "
				cQuery += " ORDER BY RD_FILIAL, RD_MAT, RD_PERIODO, RD_SEMANA"
					
				cQuery := ChangeQuery(cQuery)      
				aStruct := (cAlias)->(dbStruct())  
				If  MsOpenDbf(.T.,"TOPCONN",TcGenQry(, ,cQuery),cQrySRD,.T.,.T.)
					For nAux := 1 To Len(aStruct)
						If ( aStruct[nAux][2] <> "C" )
							TcSetField(cQrySRD,aStruct[nAux][1],aStruct[nAux][2],aStruct[nAux][3],aStruct[nAux][4])
						EndIf
					Next nAux
				Endif  	
			Endif
				
			If !lQuery  
				dbSelectArea(cQrySRD)
				dbSetOrder(3)  // RD_FILIAL+RD_MAT+RD_PERIODO+...
			Endif 
						                                                                                   
			For nAux:=1 to Len(aPerFechado)                

  			 If lAllProCs .Or. AllTrim(aPerFechado[nAux][7]) $ cProcessos

				(cQrySRD)->(dbGoTop())                    
				If !lQuery
					dbSeek((cQrySRA)->(RA_FILIAL+RA_MAT)+ aPerFechado[nAux][1])
				Else
					While (cQrySRD)->(!Eof()) .And. !((cQrySRA)->(RA_FILIAL+RA_MAT)+aPerFechado[nAux][1]+aPerFechado[nAux][2]== (cQrySRD)->(RD_FILIAL+RD_MAT+RD_PERIODO+RD_SEMANA))
						(cQrySRD)->(dbSkip())
					End
				Endif
				
				While (cQrySRD)->(!Eof()) .And. (cQrySRA)->(RA_FILIAL+RA_MAT)+aPerFechado[nAux][1]+If(lQuery,aPerFechado[nAux][2],"") == (cQrySRD)->(RD_FILIAL+RD_MAT+RD_PERIODO+If(lQuery,RD_SEMANA,""))

					If ( ( !lAllProCs .And. aPerFechado[nAux][7] <> (cQrySRD)->(RD_PROCES) ) .Or.;
						 (!(cQrySRD)->(RD_ROTEIR) $ cProcedi ) .Or.; 
						 (lQuery .And. aPerFechado[nAux][2] <> (cQrySRD)->(RD_SEMANA)) )
				   		(cQrySRD)->(dbSkip())
			   			Loop			   		
					EndIf

					//**************************************************************************
					//* Somente o ultimo mes deve ser considerado para composicao dos valores  *
					//* Esta alteracao foi ratificada pela consultoria da Bolivia em 07/2012   *
					//**************************************************************************
					If lSomaSRD .And. aPerFechado[len(aPerFechado)][1]+aPerFechado[len(aPerFechado)][2] == (cQrySRD)->(RD_PERIODO+RD_SEMANA)
			 			Do Case 
							Case PosSRV((cQrySRD)->RD_PD, (cQrySRA)->RA_FILIAL,"RV_INFSAL" ) == "A"
								nA+=(cQrySRD)->RD_VALOR
							Case PosSRV((cQrySRD)->RD_PD, (cQrySRA)->RA_FILIAL,"RV_INFSAL" ) == "B"
								nB+=(cQrySRD)->RD_VALOR
							Case PosSRV((cQrySRD)->RD_PD, (cQrySRA)->RA_FILIAL,"RV_INFSAL" ) == "C"
								nC+=(cQrySRD)->RD_VALOR
							Case PosSRV((cQrySRD)->RD_PD, (cQrySRA)->RA_FILIAL,"RV_INFSAL" ) == "D"
								nD+=(cQrySRD)->RD_VALOR
							Case PosSRV((cQrySRD)->RD_PD, (cQrySRA)->RA_FILIAL,"RV_CODFOL" ) == "1276"
								nO+=(cQrySRD)->RD_VALOR
							Case PosSRV((cQrySRD)->RD_PD, (cQrySRA)->RA_FILIAL,"RV_INFSAL" ) == "E"
								nE+=(cQrySRD)->RD_VALOR
							Case PosSRV((cQrySRD)->RD_PD, (cQrySRA)->RA_FILIAL,"RV_INFSAL" ) == "F"
								nF+=(cQrySRD)->RD_VALOR
							Case PosSRV((cQrySRD)->RD_PD, (cQrySRA)->RA_FILIAL,"RV_INFSAL" ) == "H"
								nH+=(cQrySRD)->RD_VALOR
							Case PosSRV((cQrySRD)->RD_PD, (cQrySRA)->RA_FILIAL,"RV_INFSAL" ) == "I"
								nI+=(cQrySRD)->RD_VALOR
							Case PosSRV((cQrySRD)->RD_PD, (cQrySRA)->RA_FILIAL,"RV_INFSAL" ) == "J"
								nJ+=(cQrySRD)->RD_VALOR     
							Case PosSRV((cQrySRD)->RD_PD, (cQrySRA)->RA_FILIAL,"RV_INFSAL" ) == "K"
								nK+=(cQrySRD)->RD_VALOR
						End	Case
					EndIf
					/*
					//A pesquisa pelos afastamentos e enfermidades sera feita diretamente na SR8
					Do Case
						Case (cQrySRD)->RD_PD == aCodFol[439,1]
							nTemporal  += 1            
							nAccidTrim += 1
						Case (cQrySRD)->RD_PD == aCodFol[770,1]
							nPermParc  += 1
							nAccidTrim += 1
						Case (cQrySRD)->RD_PD == aCodFol[771,1]
							nPermTotal += 1
							nAccidTrim += 1
						Case (cQrySRD)->RD_PD == aCodFol[772,1]
							nMuerte    += 1
							nAccidTrim += 1
						Case (cQrySRD)->RD_PD == aCodFol[041,1]
							nEnfermedad+= 1  	
					 EndCase		
					 */
		           	 (cQrySRD)->(dbSkip()) 
		      	End  
			 EndIf
		    Next nAux    
		    (cQrySRD)->(dbCloseArea())
		Endif
		
		
		//Obtem os dados referentes a acidentes e enfermidades
		If !Empty( aDtAfas )
			dDtAus1 := DTOS( aDtAfas[1,1] )
			dDtAus2 := DTOS( aDtAfas[Len(aDtAfas),2] )
	
			cQrySR8 := GetNextAlias()
			
			BeginSql alias cQrySR8			
			
				SELECT SR8.R8_FILIAL, SR8.R8_MAT, SR8.R8_PD, SR8.R8_RESINC, RCM.RCM_TPIMSS
				FROM %table:SR8% SR8
				INNER JOIN %table:RCM% RCM
				ON SR8.R8_TIPOAFA = RCM.RCM_TIPO
				WHERE	R8_FILIAL = %exp:(cQrySRA)->(RA_FILIAL)% AND 
						R8_MAT = %exp:(cQrySRA)->(RA_MAT)% AND
						R8_DTBLEG BETWEEN %exp:dDtAus1% AND %exp:dDtAus2%
			EndSql

			Do While (cQrySR8)->(!Eof())
	
				Do Case
					Case (cQrySR8)->RCM_TPIMSS == "A"
						If cSexo=='M'
							nAccidM++
						Else
							nAccidF++
						EndIf
					Case (cQrySR8)->RCM_TPIMSS == "P"
						If cSexo=='M'
							nEnferM++
						Else
							nEnferF++
						EndIf
						
				 EndCase
			
				Do Case
					Case (cQrySR8)->R8_RESINC == "1"
						nTemporal += 1
					Case (cQrySR8)->R8_RESINC == "2"
						nPermParc += 1
					Case (cQrySR8)->R8_RESINC == "3"
						nPermTotal += 1
					Case (cQrySR8)->R8_RESINC == "4"
						If cSexo=='M'
							nMuerteM++
						Else
							nMuerteF++
						EndIf
				 EndCase

				(cQrySR8)->(dbSkip())
				 
			Enddo
			
			(cQrySR8)->(dbCloseArea())
			
		EndIf
		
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
		nTotFS+=nFS
		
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
		
		//consiste data de admissao e demissao  
		If !(len(aPerAberto) < 1 )
			If (cQrySRA)->RA_ADMISSA >= aPerAberto[1][5] .And. (cQrySRA)->RA_ADMISSA <= aPerAberto[len(aPerAberto)][6] 
				If cSexo=='M'
					nAdmitiM++
				Else
					nAdmitiF++
				EndIf
			Endif
			If (cQrySRA)->RA_SITFOLH == "D"
				If (cQrySRA)->RA_DEMISSA >= aPerAberto[1][5] .And. (cQrySRA)->RA_DEMISSA <= aPerAberto[len(aPerAberto)][6] 
					If cSexo=='M'
						nDemitiM++
					Else
						nDemitiF++
					EndIf
				Endif
			Endif

		ElseIf !(len(aPerFechado) < 1) 	
 
			If (cQrySRA)->RA_ADMISSA >= aPerFechado[1][5] .And. (cQrySRA)->RA_ADMISSA <= aPerFechado[len(aPerFechado)][6] 
				If cSexo=='M'
					nAdmitiM++
				Else
					nAdmitiF++
				EndIf
			 Endif
			 If (cQrySRA)->RA_SITFOLH == "D"
				If (cQrySRA)->RA_DEMISSA >= aPerFechado[1][5] .And. (cQrySRA)->RA_DEMISSA <= aPerFechado[len(aPerFechado)][6] 
					If cSexo=='M'
						nDemitiM++
					Else
						nDemitiF++
					EndIf
				Endif
		     Endif
		Endif
		
/*		If (cQrySRA)->RA_SITFOLH $ cSit
	   		nAtivos+= 1	
	   		If (cQrySRA)->RA_TPCONTR == '2'
		   		nEventuales+=1
		   	Else 
		   		nPermanentes+=1
		   	Endif	
	   	Endif          
 */          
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
		
		(cQrySRA)->(dbSkip())				
	End	
	                 
	If nTotTnoTrab <> 0
		//imprime relatorio
		oPrint:Endpage()
		GeraImpBol(cMes, cAno, cFilAnt )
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
±±ºPrograma  ³GERAIMPBOLºAutor  ³Erika Kanamori      º Data ³  12/20/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GeraImpBol(cMes, cAno, cFilAnt)

Local cDireccion  := " "    
Local cNum        := " "
Local cFileLogo1  := ""
Local cFileLogo2  := ""
Local cStartPath  := GetSrvProfString("Startpath","")
Local cDescTrim   := ""
Local nCont       
Local nTotG
Local nTotL
Local oBrushC	    := TBrush():New( ,  RGB(228, 228, 228)  ) //cinza normal
//Local oBrushI	    := TBrush():New( ,  RGB(242, 242, 242)  ) // cinza claro
	        	
//totaliza campos "CONCEPTOS" restantes
nTotG := nTotA+nTotB+nTotC+nTotD+nTotE+nTotF+nTotO
nTotL := nTotH+nTotI+nTotJ+nTotFS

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

//calcula o ultimo mes do trimestre para impressao da data
For nCont:= 1 to 2   
	If cMes == "12"
		cAno:= Right(StrZero((Val(cAno)+1)),4)
		cMes := "0"
	Endif
	cMes:= Right(StrZero((Val(cMes)+1)),2)   
Next nCont

// Descrição do Trimestre
Do Case
Case cMes <= '03'
	cDescTrim := "(Primero"
Case cMes <= '06'
	cDescTrim := "(Segundo"
Case cMes <= '09'
	cDescTrim := "(Tercero"
Case cMes <= '12'
	cDescTrim := "(Cuarto"
EndCase
cDescTrim := cDescTrim+" trimestre)"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³FORMULARIO UNICO DE PRESENTACION TRIMESTRAL DE PLANILLA DE SUELDOS Y        |
//|Y SALARIOS Y ACCIDENTES DE TRABAJO - DECLARACION JURADA                     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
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

oPrint:say ( 0075, 2040, STR0084, oFont08 )   //"OVTDJ-T01 Ver. 01"
oPrint:Box ( 0070, 2020, 0115, nColMax-75 )	// box

oPrint:say ( 0075, 0780, "FORMULARIO ÚNICO DE PRESENTACIÓN TRIMESTRAL DE PLANILLAS", oFont08n )   //STR0005 "FORMULARIO ÚNICO DE PRESENTACIÓN TRIMESTRAL DE PLANILLAS" 
oPrint:say ( 0115, 0870, "DE SUELDOS Y SALARIOS Y ACCIDENTES DE TRABAJO", oFont08n )   //STR0006 "DE SUELDOS Y SALARIOS Y ACCIDENTES DE TRABAJO"
oPrint:say ( 0155, 1030, "DECLARACIÓN JURADA", oFont08n )   //STR0032 "DECLARACIÓN JURADA"

oPrint:say ( 0250, 0410,'1. '+	STR0085, oFont08n )   //"DATOS DEL FORMULARIO"

oPrint:say ( 0250, 0970,'1.1 '+	STR0086, oFont08 )   //"Nº de orden"
oPrint:Box ( 0245, 1250, 0280, 1900 )					// box
oPrint:Fillrect( {0247, 1251, 0279, 1899 }, oBrushC, "-2") // Quadro na Cor Cinza
oPrint:say ( 0248, 1470, 		STR0087, oFont08 )   //"Presentación física"

oPrint:say ( 0287, 0970,'1.2 '+	STR0088, oFont08 )   //"Original"
oPrint:say ( 0287, 1420, 		STR0089, oFont08 )   //"Rectificatoria"
oPrint:Box ( 0280, 1250, 0320, 1300 )

If nTipoForm == 1
	oPrint:say ( 0287, 1270, 		"X", oFont08 )   //"Original"
Else
	oPrint:say ( 0287, 1850, 		"X", oFont08 )   //"Rectificatoria"
EndIf
oPrint:Box ( 0280, 1820, 0320, 1900 )

oPrint:say ( 0325, 0970,'1.3 '+	STR0090, oFont08 )   //"Nº de orden que rectifica"
oPrint:Box ( 0320, 1640, 0360, 1900 )
oPrint:Fillrect( {0322, 1641, 0359, 1899 }, oBrushC, "-2") // Quadro na Cor Cinza

oPrint:say ( 0420, 0075,'2. '+	STR0095, oFont08n )	//"DATOS DE LA PRESENTACIÓN"
oPrint:Box ( 0379, 0044, 0380, nColMax-7 )

oPrint:say ( 0420, 0620,"2.1 "+	STR0091, oFont08 )   //"Total nacional"
oPrint:Box ( 0415, 0970, 0455, 1050 )

oPrint:say ( 0420, 1250,"2.2 "+	STR0092, oFont08 )   //"Oficina central o nº de sucursal"
If !lTotFil
	oPrint:say ( 0420, 1000, 		"X", oFont08 )   //"Total Nacional"
	oPrint:say ( 0420, 1850, "Oficina central", oFont08 )   //"Filial"
Else
	oPrint:say ( 0420, 1850, 		cFilAnt, oFont08 )   //"Filial"
EndIf
oPrint:Box ( 0415, 1800, 0455, nColMax-30 )			//box

oPrint:Fillrect( {0456, 1801, 0494, nColMax-31 }, oBrushC, "-2") // Quadro na Cor Cinza
oPrint:say ( 0460, 1250,"2.3 "+	STR0093, oFont08 )   //"Mes de presentación"
oPrint:say ( 0460, 1850,	AllTrim(MesExtenso(cMes))+" "+cAno+" "+cDescTrim, oFont08 )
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

oPrint:say ( 0760, 0085,"3.6 "+	STR0098, oFont08 )   //"Departamento"  
oPrint:Box ( 0755, 0600, 0798, 0980 )					//box
oPrint:say ( 0760, 0620,			aInfo[5],oFont08)	   		//campo  

oPrint:say ( 0760, 1050,"3.7 "+	"Ciudad o localidad", oFont08 )   //"Ciudad o localidad"
oPrint:Box ( 0755, 1390, 0798, 1850 ) 					//box
oPrint:say ( 0760, 1410,			aInfo[5],oFont08)	   		//campo  

oPrint:say ( 0760, 1950,"3.8 "+	"Zona", oFont08 )		//"Zona"
oPrint:Box ( 0755, 2090, 0798, nColMax-30 )			//box
oPrint:say ( 0760, 2110,			aInfo[13], oFont07)		//campo

oPrint:say ( 0820, 0085,"3.9 "+	"Dirección", oFont08 )   //"Dirección"  
oPrint:Box ( 0815, 0600, 0858, 1850 )					//box
oPrint:say ( 0820, 0620,			cDireccion,oFont08)	   		//campo  

oPrint:say ( 0820, 1950,"3.10 "+STR0019, oFont08 )		//"Nº"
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
oPrint:say ( 0985, 0075, "4. "+STR0094, oFont08n )   //"PROTECCIÓN SOCIAL A CORTO Y LARGO PLAZO"
oPrint:Line( 1020, 0044, 1020, nColMax-7,  , "-4")

nLin :=1100

oPrint:say ( nLin-40, 0085,	"Seguro social a corto plazo",oFont08n)	   	//campo  

oPrint:Box ( nLin-3, 0870, nLin+33, 0970 )					//box
oPrint:say ( nLin, 0085,"4.1.1 Nº de asegurados al ente gestor 1", oFont08 )   //
oPrint:say ( nLin, 0890,	Transform( nCajaNac + nCaj2Nac + nOtrasCajas , "@E 9,999,999"),oFont08)	   	//campo  

oPrint:Box ( nLin-3, 1390, nLin+33, 1640 )					//box
oPrint:say ( nLin, 1045,"4.2.1 Monto aportado 1(Bs)", oFont08 )   //
oPrint:say ( nLin, 1450,Transform((nMonCajaNac*0.1)+(nMonCaj2Nac*0.1)+(nMonOtrCajas*0.1), "@E 999,999,999.99"),oFont08)	   	//campo  

oPrint:Box ( nLin-5, 1940, nLin+33, nColMax-30 )					//box
oPrint:say ( nLin, 1700,"4.3.1 Ente gestor 1", oFont08 )   //
If nCajaNac > 0
	oPrint:say ( nLin, 1955,cCajaNom,oFont07)	   	//campo  
EndIf

nLin += 50
oPrint:Box ( nLin-5, 0870, nLin+33, 0970 )					//box
oPrint:say ( nLin, 0085,"4.1.2 Nº de asegurados al ente gestor 2", oFont08 )   //
oPrint:say ( nLin, 0890,	Transform((0), "@E 9,999,999"),oFont08)	   	//campo  

oPrint:Box ( nLin-5, 1390, nLin+33, 1640 )					//box
oPrint:say ( nLin, 1045,"4.2.2 Monto aportado 2(Bs)", oFont08 )   //
oPrint:say ( nLin, 1450,Transform(0, "@E 999,999,999.99"),oFont08)	   	//campo  

oPrint:Box ( nLin-5, 1940, nLin+33, nColMax-30 )					//box
oPrint:say ( nLin, 1700,"4.3.2 Ente gestor 2", oFont08 )   //
If nCaj2Nac > 0
	oPrint:say ( nLin, 1955,cCaj2Nom,oFont07)	   	//campo
EndIf  

nLin += 50
oPrint:Box ( nLin-5, 0870, nLin+35, 0970 )					//box
oPrint:say ( nLin, 0085,"4.1.3 Nº de asegurados a otros entes gestores", oFont08 )   //
oPrint:say ( nLin, 0890,	Transform(0, "@E 9,999,999"),oFont08)	   	//campo  

oPrint:Box ( nLin-5, 1390, nLin+35, 1640 )					//box
oPrint:say ( nLin, 1045,"4.2.3 Monto aportado (Bs)", oFont08 )   //
oPrint:say ( nLin, 1450,Transform(0, "@E 999,999,999.99"),oFont08)	   	//campo  

nLin += 70
oPrint:Line( nLin-10, 0840, nLin-10, 1000,  , "-2")
oPrint:Line( nLin-10, 1318, nLin-10, 1670,  , "-2")
nLin +=20

oPrint:Fillrect( {nLin-3, 0871, nLin+32, 0969 }, oBrushC, "-2") // Quadro na Cor Cinza
oPrint:Box ( nLin-5, 0870, nLin+33, 0970 )					//box
oPrint:say ( nLin, 0085,"4.1 Nº total de asegurados al seguro social a corto plazo", oFont08 )   //
oPrint:say ( nLin, 0890,Transform( nCajaNac + nCaj2Nac + nOtrasCajas , "@E 9,999,999"),oFont08)	   	//campo  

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
oPrint:say ( nLin, 2050,Transform(nMonAFPPrev+nMonFutBol+nTotFS, "@E 999,999,999.99"),oFont08)	   	//campo  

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
oPrint:say ( nLin, 0080, "5.2 "+"Bono de antiguedad"	, oFont08)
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
oPrint:say ( nLin, 0880, Transform(nTotH+nTotFS, "@E 999,999,999.99"), oFont08)	//campo A.F.P (H)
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

nLin+=90

oPrint:Line( nLin  , 1250, nLin, nColMax-7,  , "-4")
oPrint:say ( nLin+5 , 1330, "7. INFORMACIÓN TRIMESTRAL, ACCIDENTES Y ENFERMEDADES DE TRABAJO", oFont08n )   //
oPrint:Line( nLin+40, 1250, nLin+40, nColMax-7,  , "-4")
nLin+=090
nLin2	:= nLin

oPrint:say ( nLin, 1945, "Varones", oFont08)
oPrint:say ( nLin, 2075, "Mujeres", oFont08)
oPrint:say ( nLin, 2210, " Total", oFont08)
oPrint:Line( nLin+35, 1330, nLin+35, 2320,  , "-2")	// linha cabec

nLin+=40
oPrint:say ( nLin, 1340, "7.1 "+"Personas contratadas en el trimestre", oFont08)
oPrint:say ( nLin, 1960, Transform(nAdmitiM, "@E 999,999"), oFont08)	//campo
oPrint:say ( nLin, 2100, Transform(nAdmitiF, "@E 999,999"), oFont08)	//campo
oPrint:Fillrect( {nLin, 2181, nLin+33, 2319 }, oBrushC, "-2") // Quadro na Cor Cinza
oPrint:say ( nLin, 2230, Transform(nAdmitiM+nAdmitiF, "@E 999,999"), oFont08)	//campo
oPrint:Line( nLin+35, 1330, nLin+35, 2320,  , "-2")
nLin+=40
oPrint:say ( nLin, 1340, "7.2 "+"Personas retiradas en el trimestre", oFont08)
oPrint:say ( nLin, 1960, Transform(nDemitiM, "@E 999,999"), oFont08)	//campo
oPrint:say ( nLin, 2100, Transform(nDemitiF, "@E 999,999"), oFont08)	//campo
oPrint:Fillrect( {nLin, 2181, nLin+33, 2319 }, oBrushC, "-2") // Quadro na Cor Cinza
oPrint:say ( nLin, 2230, Transform(nDemitiM+nDemitiF, "@E 999,999"), oFont08)	//campo
oPrint:Line( nLin+35, 1330, nLin+35, 2320,  , "-2")
nLin+=40
oPrint:say ( nLin, 1340, "7.3 "+"Nº total de accidentes en el trimestre", oFont08)
oPrint:say ( nLin, 1960, Transform(nAccidM, "@E 999,999"), oFont08)	//campo
oPrint:say ( nLin, 2100, Transform(nAccidF, "@E 999,999"), oFont08)	//campo
oPrint:Fillrect( {nLin, 2181, nLin+33, 2319 }, oBrushC, "-2") // Quadro na Cor Cinza
oPrint:say ( nLin, 2230, Transform(nAccidM+nAccidF, "@E 999,999"), oFont08)	//campo
oPrint:Line( nLin+35, 1330, nLin+35, 2320,  , "-2")
nLin+=40
oPrint:say ( nLin, 1340, "7.4 "+"Nº de accidentes en el trimestre con muerte", oFont08)
oPrint:say ( nLin, 1960, Transform(nMuerteM, "@E 999,999"), oFont08)	//campo
oPrint:say ( nLin, 2100, Transform(nMuerteF, "@E 999,999"), oFont08)	//campo
oPrint:Fillrect( {nLin, 2181, nLin+33, 2319 }, oBrushC, "-2") // Quadro na Cor Cinza
oPrint:say ( nLin, 2230, Transform(nMuerteM+nMuerteF, "@E 999,999"), oFont08)	//campo
oPrint:Line( nLin+35, 1330, nLin+35, 2320,  , "-2")
nLin+=40
oPrint:say ( nLin, 1340, "7.5 "+"Nº de enfermedades de trabajo en el trimestre", oFont08)
oPrint:say ( nLin, 1960, Transform(nEnferM, "@E 999,999"), oFont08)	//campo
oPrint:say ( nLin, 2100, Transform(nEnferF, "@E 999,999"), oFont08)	//campo
oPrint:Fillrect( {nLin, 2181, nLin+33, 2319 }, oBrushC, "-2") // Quadro na Cor Cinza
oPrint:say ( nLin, 2230, Transform(nEnferM+nEnferF, "@E 999,999"), oFont08)	//campo

oPrint:Box ( nLin2, 1330, nLin+35, 2320 )					// Monta o box 7.
oPrint:Line( nLin2, 1920, nLin+35, 1920,  , "-2")		// Monta as 3 linhas verticais do box 7.
oPrint:Line( nLin2, 2050, nLin+35, 2050,  , "-2")
oPrint:Line( nLin2, 2180, nLin+35, 2180,  , "-2")

nLin:=nLinP  // regresa linha original

oPrint:Line( nLin  , 0044, nLin, nColMax-7,  , "-4")
oPrint:say ( nLin+5 , 0075, "8. COMPROBANTE DE DEPÓSITO", oFont08n )   //
oPrint:Line( nLin+40, 0044, nLin+40, nColMax-7,  , "-4")
nLin+=80

oPrint:say ( nLin, 0085, "8.1 Nº de comprobante de depósito", oFont08 )   //
oPrint:Box ( nLin-5, 0570, nLin+33, 0950 )					//box
oPrint:say ( nLin, 0590,	cComprDep,oFont08)	   		//campo  

oPrint:say ( nLin, 1045, "8.2 Fecha de depósito", oFont08 )   //
oPrint:Box ( nLin-5, 1380, nLin+33, 1580 )					//box
oPrint:say ( nLin, 1420,	DToC(dFechaDep),oFont08)	   		//campo  

oPrint:say ( nLin, 1700, "8.3 Monto de depósito (Bs)", oFont08 )   //
oPrint:Box ( nLin-5, 2090, nLin+33, nColMax-30 )			//box
oPrint:say ( nLin, 2110, Transform(nMontoDep, "@E 999,999,999.99"), oFont08)
nLin+=060

oPrint:Line( nLin  , 0044, nLin, nColMax-7,  , "-4")
nLin+=40

oPrint:say ( nLin, 0075, "9. OBSERVACIONES", oFont08n )   //
oPrint:Box ( nLin-5, 0400, nLin+73, nColMax-30 )			//box

oPrint:say ( nLin+10	, 0420,cObservac,oFont08)	   		//campo  
nLin+=105

oPrint:Line( nLin  , 0044, nLin, nColMax-7,  , "-4")
nLin+=25
oPrint:say ( nLin		, 0085, "IMPORTANTE: Los derechos laborales de las trabajadoras y los trabajadores son irrenunciables y son nulas las convenciones contrarias o que tiendadn a burlar sus efectos, por lo tanto", oFont08 )   //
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
oPrint:Box ( nLin-8, 2040, nLin+38, 2210 )			//box
oPrint:say ( nLin  , 2070, DToC(dFechaPres), oFont08)		//campo

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ AjustaHlpº Autor ³Ricardo Berti       º Data ³  07/03/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Helps de Perguntas 			                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPER690                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function AjustaHlp()

Local cPerg 	:= "GPR690"
Local cHelp	:= ''
Local aRegs 	:= {}
Local aHelpPor	:= {}
Local aHelpSpa	:= {}
Local aHelpEng	:= {}
Local aHelp		:= {}
Local aHelpE		:= {}
Local aHelpI		:= {}

Local lUpDate 	:= .T.

// Deleta a partir da pergunta 14
dbSelectArea("SX1")
SX1->(dbSetOrder(RetOrder( "X1_GRUPO+X1_ORDEM" )))			
If SX1->( dbSeek(PADR(cPerg, LEN(SX1->X1_GRUPO))+"14") )
	If ! "PROCESSOS" $ UPPER(SX1->X1_PERGUNT)
		Do While AllTrim(SX1->X1_GRUPO) $ cPerg
			SX1->( RecLock( "SX1" , .F. , .T. ) )
			SX1->( dbDelete()) 
			SX1->( MsUnLock())     
			SX1->( dbSkip())
			lAtualiza := .T.
		EndDo		
	EndIf
EndIf 

// Help .GPR69003.
aHelpPor := {"Informe o mês e ano do início do "	 ,;
			 "trimestre para a geração do relatório,",;
			 "no formato MMAAAA."}
aHelpEng := {"Enter the month and year of the start ",;
			 "of the trimester for generating the "  ,;
			 "report, using the format MMYYYY."}
aHelpSpa := {"Informe el mes y el año de inicio del ",;
			 "trimestre para generar el informe en " ,;
			 "el formato MMAAAA."}
PutSX1Help("P."+cPerg+"03.",aHelpPor,aHelpEng,aHelpSpa,lUpDate)

// Help .GPR69012.
// Help .GPR69013.
// Help .GPR69014.

aHelpPor := {'Informe se deseja imprimir por',;
			 'filial ou por empresa'}
aHelpSpa := {'Informe se desea el documento',;
			 'por sucursal o empresa'}			 
aHelpEng := {'Inform is want to print per' ,;
			 'branch or per company'}
			 
PutSX1Help("P."+cPerg+"12.",aHelpPor,aHelpEng,aHelpSpa,lUpDate)

// Help .GPR69015.			 
aHelpPor := {'Informe o código da matriz'}
aHelpSpa := {'Informe el codigo de la casa matriz'}
aHelpEng := {'Inform the code matrix'}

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

cHelp	:=  ".GPR69016."   
aHelp := { "Informe o tipo da Declaração: ",;
     	       "Original ou Retificatória."}
aHelpE:= { "Informe el tipo de la Declaración: ",;
		   "Original o Rectificatoria." } 
aHelpI:= aHelpE
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)

cHelp	:=  ".GPR69017."   
aHelp := { "Registrar o numero de comprovante de ",;
     	       "depósito efetuado ao Banco União."}
aHelpE:= { "Registrar el numero de comprobante de ",;
		   "depósito efectuado al Banco Unión." } 
aHelpI:= aHelpE
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)

cHelp	:=  ".GPR69018."   
aHelp := { "Registrar a data em que se efetuou",;
     	       " o depósito."}
aHelpE:= { "Registrar la fecha en la que se ",;
		   "efectuó el depósito." } 
aHelpI:= aHelpE
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)

cHelp	:=  ".GPR69019."   
aHelp := { "Registrar o valor de depósito em Bs." }
aHelpE:= { "Registrar el monto de depósito en Bs."} 
aHelpI:= aHelpE
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)

cHelp	:=  ".GPR69020."   
aHelp := { "Registrar qualquer observação que ",;
     	       "considere pertinente."}
aHelpE:= { "Registrar cualquier observación que ",;
		   "considere pertinente." } 
aHelpI:= aHelpE
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)

cHelp	:=  ".GPR69021."   
aHelp := { "Data de apresentação do formulário."}
aHelpE:= { "Fecha de presentación del formulario." } 
aHelpI:= aHelpE
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo	Ordem 	P. Portugues	P. Espanhol	      P. Ingles	      Variavel 	Tipo TamDecPreselGSCValid		            Var01      	Def01 				DefSPA1 			DefEng1 			Cnt01	Var02	Def02 				DefSpa2 			DefEng2  			Cnt02 	Var03 	Def03 				DefSpa3 			DefEng3 			Cnt03	Var04	Def04	DefSpa4	DefEng4	Cnt04	Var05	Def05	DefSpa5	DefEng5	Cnt05 	XF3	GrgSxg	cPyme	aHelpP	aHelpE	aHelpS	cHelp   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd( aRegs,{ cPerg ,  '12'  , "Totaliza Por?"        			   , "¿Totaliza Por?"           		   , "Total By?"                 	  ,  "mv_chC" ,  "N" ,    1    ,   0   ,   1   , "C" , ""  	        , "MV_PAR12" ,"Filial","Sucursal","Branch",  ""   ,  " "  ,   "Empresa"   ,"Empresa","Company", " "  ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  ""  ,     " "   ,  	"S"   ,,,,".GPR69012."  } ) 
Aadd( aRegs,{ cPerg ,  '13'  , "Matriz?"        			   	   , "¿Matriz?"           		   		   , "Matrix?"                 	  	  ,  "mv_chD" ,  "C" ,FWGETTAMFILIAL,0 ,   0   , "G" , "naovazio"  , "MV_PAR13" ,""	  ,""		,"" 	  ,  SRA->RA_FILIAL ,  " "  ,   ""   	   ,""		,""		, " "  	  ,  " "  ,  " " ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  "XM0",     " "   ,  "S"   ,,,,".GPR69013."  } ) 
Aadd(aRegs,{cPerg, "14","Processos ?"   , "¿Procesos?"      , "Processes ?"	,  "mv_chE","C",90,0,0, "G" , "fListProc() .and. NaoVazio()", "MV_PAR14" ,  ""			     ,	  ""		     ,    ""		     ,  ""   ,  " "  ,   ""					  ,   ""				  ,  ""					  ,   " "   ,  " "  ,  " "          ,  " "   			 ,   " "             ,   " "    ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , ""   ,     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHPRO."} ) 
Aadd(aRegs,{cPerg, "15","Roteiro ?"     , "¿Procedimiento ?", "Advance ? " ,  "mv_chF","C",30,0,0, "G" , "fRoteiro() .and. NaoVazio()"	 , "MV_PAR15" ,  ""			     ,	  ""		     ,    ""		     ,  ""   ,  " "  ,   ""					  ,   ""				  ,  ""					  ,   " "   ,  " "  ,  " "          ,  " "   			 ,   " "             ,   " "    ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , ""   ,     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHROT."} ) 
Aadd(aRegs,{cPerg,'16',"Tipo de Declaração?"     			   , "¿Tipo de Declaración ?"         		   , "Type form?"                 	  ,  "mv_chG" ,  "N" ,    1    ,   0   ,   1   , "C" , ""  	        , "MV_PAR16" ,"Original","Original","Original",  ""   ,  " "  ,   "Retificatoria","Rectificatoria","Rectifying", " "  ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  ""  ,     " "   ,  	"S"   ,,,,".GPR69016."  } ) 
Aadd(aRegs,{cPerg,"17","Num.Comprov.Dep.?" ,"¿Num.Comprob.Dep.?","Num.Comprov.Dep.:"  ,"mv_chh","C",20,0,0,"G",""          ,"MV_PAR17","","","","","","","","","","","","","","","","","","","","","","","","","","","S",,,,".GPR69017."})
Aadd(aRegs,{cPerg,"18","Data de depósito?","¿Fecha de depósito ?","Date of deposit?","mv_chi","D",8,0,0,"G","","MV_PAR18","","","","","","","","","","","","","","","","","","","","","","","","","","","S","","","",".GPR69018."})
Aadd(aRegs,{cPerg,"19","Valor de dep.?" ,"¿Monto de dep.?","Value of deposit?"  ,"mv_chj","N",14,2,0,"G",""          ,"MV_PAR19","","","","","","","","","","","","","","","","","","","","","","","","","","","S",,,,".GPR69019.","@E 999,999,999.99"})
Aadd(aRegs,{cPerg,"20","Observações?" ,"¿Observaciones?","Notes?"  ,"mv_chk","C",99,0,0,"G",""          ,"MV_PAR20","","","","","","","","","","","","","","","","","","","","","","","","","","","S",,,,".GPR69020."})
Aadd(aRegs,{cPerg,"21","Data apresentação?","¿Fecha presentación?","Date of deposit?","mv_chl","D",8,0,0,"G","","MV_PAR21","","","","","","","","","","","","","","","","","","","","","","","","","","","S","","","",".GPR69021."})

ValidPerg(aRegs,cPerg,.F.)			//-- Inclui Pergunta    

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PerCompTriºAutor  ³Erika Kanamori      º Data ³  01/31/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna Periodos abertos e fechados do trimestre, contando  º±±                                                            º±±
±±º          ³a partir da data de competencia inicial.                    º±± 
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPER690                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function PerCompTri(cFilAux, aPerAberto, aPerFechado, aPerTodos, cMes, cAno)

Local nCont 
Local nAux                                                                
Local aPerAb  := {}
Local aPerFech:= {}                                                      

aPerAberto  := {}
aPerFechado := {}
aPerTodos   := {}

For nCont := 1 to 3 
	fRetPerComp( cMes , cAno , cFilAux, , , @aPerAb , @aPerFech , @aPerTodos )  
	
	//guarda o conteudo de aPerAb e aPerFech, pois a cada chamada a funcao fRetPerComp zera os arrays   
	If !len(aPerAb)<1
		For nAux:=1 to len(aPerAb)
			If( Empty(aPerAb[nAux,8]) .Or. aPerAb[nAux,8] == "FOL" )
				aAdd(aPerAberto, aPerAb[nAux])
				Exit
			EndIf
		Next nAux
	Endif
	
	If !len(aPerFech)<1
		For nAux:= 1 to len(aPerFech)
			If( Empty(aPerFech[nAux,8]) .Or. aPerFech[nAux,8] == "FOL" )
				aAdd(aPerFechado, aPerFech[nAux])
				Exit
			EndIf
		Next nAux
	Endif
	 
	If cMes == "12"
		cAno:= Right(StrZero((Val(cAno)+1)),4)
		cMes := "0"
	Endif
	cMes:= Right(StrZero((Val(cMes)+1)),2)
Next nCont

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fChkUpd   ³ Autor ³ Marcelo Silveira	    ³ Data ³ 07/01/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Checa se atualizacoes foram processadas no ambiente        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Impedir a execucao da rotina caso falte alguma atualizacao. ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function fChkUpd( cMsg )

DEFAULT cMsg := ""

	If !CpoUsado( "RCM_TPIMSS" ) .Or. !CpoUsado( "R8_RESINC" )
		cMsg := fRhUpdMsg( 229 )
	EndIf

Return(cMsg)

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
