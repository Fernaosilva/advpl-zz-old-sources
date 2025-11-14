#INCLUDE "ctbr511.ch"
#Include "PROTHEUS.Ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CtbR511   ³ Autor³ PAULO AUGUSTO     	³ Data ³ 04/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Demostrativo de resultado                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CtbR511       											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB                                    				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbR511(lExterno,aPerg,cReport,cTitulo,cDesc,nomeprog,cPerg,aDescCab)                           

Private dFinalA
Private dFinal
Default aDescCab:={}
Default CPERG	:= "CTR511"                                     
Default nomeprog:="CTBR511"    
Default	cTitulo:=OemToAnsi(STR0001) //"DEMONSTRATIVO DO PTU"
Default lExterno :=.F.  
Default cDesc:=		OemToAnsi(STR0002) +; //" Este programa irá imprimir o Demonstracao"
			 	OemToAnsi(STR0003)  //"da Participacao de Utilidade dos Trabalhadores"
Default CREPORT		:= "CTBR511"	   					
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Interface de impressao                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ            
If !lExterno
	CTR511SX1()
	Pergunte( CPERG, .T. )
Else
	If Len(aPerg)>=6
		MV_PAR01:=aPerg[1]
		MV_PAR02:=aPerg[2]
		MV_PAR03:=aPerg[3]
		MV_PAR04:=aPerg[4]
		MV_PAR05:=aPerg[5] 
		MV_PAR06:=aPerg[6]
	Else
		MsgStop(STR0004) //"Array de pergunta fora do padrao do relatorio"
	EndIf
		
EndIf


If Empty(mv_par01)	
	MsgAlert(STR0005)	 //"A pergunta Exercicio Contabil nao pode ficar em branco..."
	Return .F.		
Else
	If !CTG->( DbSeek( xFilial( "CTG" ) + mv_par01 ) )
		MsgAlert( STR0009 ) // "Exercicio Contabil nao encontrado verifique o parametro..."
		Return .F.		
	EndIf
EndIf

dbSelectArea("CTN")
dbSetOrder(1)
If !MsSeek(xFilial()+mv_par02)
	Help(" ",1,"NOSETOFB")	
	Return .F.	
EndIf

oReport := ReportDef(cReport,@cTitulo,cDesc,nomeprog,cPerg,aDescCab)      
oReport :PrintDialog()      

Return                                

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Paulo Augusto    		³ Data ³ 22/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Esta funcao tem como objetivo definir as secoes, celulas,   ³±±
±±³          ³totalizadores do relatorio que poderao ser configurados     ³±±
±±³          ³pelo relatorio.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB                                    				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß    
/*/          
Static Function ReportDef(cReport,cTitulo,cDesc,nomeprog,cPerg,aDescCab)     

Local aSetOfBook	:= CTBSetOf(mv_par02)
Local aCtbMoeda	:= {}
Local cDescMoeda 	:= ""
local aArea	   	:= GetArea()   
Local aTamDesc		:= TAMSX3("CTS_DESCCG")  
Local aTamVal		:= TAMSX3("CT2_VALOR")

aCtbMoeda := CtbMoeda(mv_par03, aSetOfBook[9])
cDescMoeda 	:= AllTrim(aCtbMoeda[3])

If Empty(aCtbMoeda[1])                       
	Help(" ",1,"NOMOEDA")
    Return .F.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se usa Set Of Books + Plano Gerencial (Se usar Plano³
//³ Gerencial -> montagem especifica para impressao)				  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ct040Valid(mv_par02)
	Return
EndIf	
             
lMovPeriodo	:= .F.

CTG->(DbSeek(xFilial() + mv_par01))

	While CTG->CTG_FILIAL = xFilial("CTG") .And. CTG->CTG_CALEND = mv_par01
		dFinal	:= CTG->CTG_DTFIM
		CTG->(DbSkip())
	EndDo
	dFinalA   	:= Ctod(Left(Dtoc(dFinal), 6) + Str(Year(dFinal) - 1, 4))
	If lMovPeriodo
		dPeriodo0 	:= Ctod(Left(Dtoc(dFinal), 6) + Str(Year(dFinal) - 2, 4)) + 1
	EndIf


CTITULO		:= If(! Empty(aSetOfBook[10]), aSetOfBook[10], CTITULO)		// Titulo definido SetOfBook
If Valtype(mv_par08)=="N" .And. (mv_par08 == 1)
	cTitulo := CTBNomeVis( aSetOfBook[5] )
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport	:= TReport():New( CREPORT,CTITULO,CPERG, { |oReport| ReportPrint( oReport ) }, CDESC ) 
oReport:SetCustomText( {||		 CTBR511CAB(     ,      ,     ,      ,      ,dFinal,ctitulo,          ,     ,       ,    ,oReport,aDescCab,nomeprog) } )
oReport:ParamReadOnly()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da secao utilizada pelo relatorio                               ³
//³                                                                        ³
//³TRSection():New                                                         ³
//³ExpO1 : Objeto TReport que a secao pertence                             ³
//³ExpC2 : Descricao da seçao                                              ³
//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
//³        sera considerada como principal para a seção.                   ³
//³ExpA4 : Array com as Ordens do relatório                                ³
//³ExpL5 : Carrega campos do SX3 como celulas                              ³
//³        Default : False                                                 ³
//³ExpL6 : Carrega ordens do Sindex                                        ³
//³        Default : False                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1  := TRSection():New( oReport,"Contas/Saldos", {"cArqTmp"},, .F., .F. )        //"Contas/Saldos"

TRCell():New( oSection1, "ATIVO"    ,"",""/*Titulo*/,/*Picture*/,aTamDesc[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)	//"(Em "
TRCell():New( oSection1, "COLUNA1"	 ,"",""/*Titulo*/,/*Picture*/,aTamVal[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "COLUNA2"	 ,"",""/*Titulo*/,/*Picture*/,aTamVal[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "DC_SALATU","",""/*Titulo*/,/*Picture*/,2/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)


oSection1:Cell("COLUNA1"):SetHeaderAlign("RIGHT")
oSection1:Cell("COLUNA2"):SetHeaderAlign("RIGHT")

oSection1:SetTotalInLine(.F.) 

Return(oReport)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³ Paulo Augusto    	³ Data ³ 22/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime o relatorio definido pelo usuario de acordo com as  ³±±
±±³          ³secoes/celulas criadas na funcao ReportDef definida acima.  ³±±
±±³          ³Nesta funcao deve ser criada a query das secoes se SQL ou   ³±±
±±³          ³definido o relacionamento e filtros das tabelas em CodeBase.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportPrint(oReport)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³EXPO1: Objeto do relatório                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint( oReport )  

Local oSection1 	:= oReport:Section(1) 
Local aSetOfBook	:= CTBSetOf(mv_par02)
Local aCtbMoeda	:= {}
Local lin 			:= 3001
Local cArqTmp
Local cTpValor		:= GetMV("MV_TPVALOR")
Local cPicture
Local cDescMoeda
Local lFirstPage	:= .T.               
Local nTraco		:= 0
Local nSaldo
Local nTamLin		:= 2350
Local aPosCol		:= { 1740, 2045 }
Local nPosCol		:= 0
Local lImpTrmAux	:= .F.
Local cArqTrm		:= ""
Local lVlrZerado	:= .T.
Local lMovPeriodo
Local aTamVal		:= TAMSX3("CT2_VALOR")

aCtbMoeda := CtbMoeda(mv_par03, aSetOfBook[9])
If Empty(aCtbMoeda[1])                       
	Help(" ",1,"NOMOEDA")
    Return .F.
Endif

cDescMoeda 	:= AllTrim(aCtbMoeda[3])
nDecimais 	:= DecimalCTB(aSetOfBook,mv_par03)
cPicture 	:= aSetOfBook[4]

If ! Empty(cPicture) .And. Len(Trans(0, cPicture)) > 17
	cPicture := ""
Endif

oReport:SetPageNumber( mv_par04 )

lMovPeriodo	:= .F.

m_pag := mv_par04
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao					     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
			CTGerPlan(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
			dFinalA+1,dFinal," "," "," ",Repl("Z", Len(CT1->CT1_CONTA)),;
			"",Repl("Z", Len(CTT->CTT_CUSTO)),"",Repl("Z", Len(CTD->CTD_ITEM)),;
			"",Repl("Z", Len(CTH->CTH_CLVL)),mv_par03,;
			MV_PAR07,aSetOfBook,Space(2),Space(20),Repl("Z", 20),Space(30),,,,,;
			.F., ,,lVlrZerado,,,,,,,,,,,,,,,,,,,,,,,,,,;
			lMovPeriodo)},STR0006, "")  //"Criando Arquivo Temporario..."

dbSelectArea("cArqTmp")           
dbGoTop()

oSection1:Cell("DC_SALATU"):SetTitle("")

oSection1:Cell("ATIVO"):SetBlock( { || Iif(cArqTmp->COLUNA<2,Iif(cArqTmp->TIPOCONTA="2",cArqTmp->DESCCTA,cArqTmp->DESCCTA),"") } )		

If mv_par05 = 2

	If cArqTmp->COLUNA < 2
	oSection1:Cell("COLUNA1" ):SetBlock( { || Iif( Ctb511Imp(cArqTmp->IDENTIFI),;
															  ValorCTB(cArqTmp->MOVIMENTO,,,aTamVal[1],nDecimais,.T.,cPicture,;
														     cArqTmp->NORMAL,cArqTmp->CONTA,,,cTpValor,,,.F.),"") } )	
	Else
	oSection1:Cell("COLUNA2" ):SetBlock( { || Iif( Ctb511Imp(cArqTmp->IDENTIFI),;
															  ValorCTB(cArqTmp->MOVIMENTO,,,aTamVal[1],nDecimais,.T.,cPicture,;
														     cArqTmp->NORMAL,cArqTmp->CONTA,,,cTpValor,,,.F.),"") } )		
	EndIf													     
Else

	If cArqTmp->COLUNA < 2
		oSection1:Cell("COLUNA1" ):SetBlock( { || Iif( Ctb511Imp(cArqTmp->IDENTIFI),;
															  ValorCTB(cArqTmp->SALDOATU,,,aTamVal[1],nDecimais,.T.,cPicture,;
														     cArqTmp->NORMAL,cArqTmp->CONTA,,,cTpValor,,,.F.),"") } )	
    Else
    
    	oSection1:Cell("COLUNA2" ):SetBlock( { || Iif(Ctb511Imp(cArqTmp->IDENTIFI),;
															  ValorCTB(cArqTmp->SALDOATU,,,aTamVal[1],nDecimais,.T.,cPicture,;
														     cArqTmp->NORMAL,cArqTmp->CONTA,,,cTpValor,,,.F.),"") } )	
	EndIf														     
Endif

oSection1:Print()

DbSelectArea("cArqTmp")
Set Filter To
dbCloseArea() 
If Select("cArqTmp") == 0
	FErase(cArqTmp+GetDBExtension())
	FErase(cArqTmp+OrdBagExt())
EndIF	
                                  
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³CTBR511CAB ³ Autor ³ Paulo Augusto        ³ Data ³ 22/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Monta Cabecalho do relatorio                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³CtCGCCabTR(Titulo,oReport)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³Arg1  = Indica se imprime item							   ³±±
±±³           ³Arg2  = Indica se imprime c.custo						   ³±±
±±³           ³Arg3  = Indica se imprime classe de valor				   ³±±
±±³           ³Arg4  = Conteudo da cabec1               				   ³±±
±±³           ³Arg5  = Conteudo da cabec2               				   ³±±
±±³           ³Arg6  = Data final do relatorio          				   ³±±
±±³           ³Arg7  = Titulo                           				   ³±±
±±³           ³Arg8  = Indica se imprime analitico      				   ³±±
±±³           ³Arg9  = Tipo                             				   ³±±
±±³           ³Arg10 = Tamanho                          				   ³±±
±±³           ³Arg11 = Retorna titulos                  				   ³±±
±±³           ³Arg12 = Objeto do oReport                   				   ³±±
±±³           ³Arg13 = Nome do programa                   				   ³±±
±±³           ³Os parametros da funcao original ³CtCGCCabec³ foram mantidos³±±
±±³           ³somente para a fins de compatibilidade.     				   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CTBR511CAB(lItem,lCusto,lCLVL,Cabec1,Cabec2,dDataFim,Titulo  ,lAnalitico,cTipo,Tamanho,aCab,oReport,aDescCab,nomeprog)
		 
RptFolha := GetNewPar("MV_CTBPAG",RptFolha)

DEFAULT aCab := {} 
Default aDescCab:={}


If Len (aDescCab)>0
	aCabec:= {	"__LOGOEMP__",;
			".          " + AllTrim(SM0->M0_NOMECOM) + "       ." + RptFolha+ TRANSFORM(oReport:Page(),'999999'),;
            aDescCab[1]  ,;
			 aDescCab[2]  ,;            
            "SIGA /" + NomeProg + "/v." + cVersao + "   " + "           .",;
            RptHora + " " + time() + "     " + RptEmiss + " " + Dtoc(dDataBase) }

Else
	aCabec:= {	"__LOGOEMP__",;
			".          " + AllTrim(SM0->M0_NOMECOM) + "       ." + RptFolha+ TRANSFORM(oReport:Page(),'999999'),;
            ".          " + Titulo + "       ." ,; //"DETERMINACAO do PTU"
			".          " + STR0008 + Alltrim(Str(year(dDataFim))) + "       ." ,;             //"EXERCICIO "
            "SIGA /" + NomeProg + "/v." + cVersao + "   " + "           .",;
            RptHora + " " + time() + "     " + RptEmiss + " " + Dtoc(dDataBase) }

EndIf

SX3->(DbSetOrder(2))
SX3->(MsSeek("A1_CGC",.t.))

If SM0->(Eof())                                
	SM0->(MsSeek(cEmpAnt+cFilAnt,.T.))
Endif



Aadd(aCab,AllTrim(SM0->M0_NOMECOM))
Aadd(aCab,AllTrim(titulo))
Aadd(aCab,Transform(Alltrim(SM0->M0_CGC),alltrim(SX3->X3_PICTURE)))

Return aCabec

Static Function Ctb511Imp(cIdent)

Local lRetVl:=.T.
Default cIdent:= "1"


If  cIdent $ "356"
	lRetVl:=.F.
EndIf

Return(lRetVl)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CTR511SX1    ³Autor ³  Paulo Augusto       ³Data³ 22/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria as perguntas do relatorio                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTR511SX1()

Local aPergs 	:= {}    
Local aHelpPor	:= {} 
Local aHelpEng	:= {}	
Local aHelpSpa	:= {}
Local cPerg 	:= "CTR511"

Aadd(aPergs,{"Exercicio Contabil?"	,"Ejercicio Contable ? 	"		,"Fiscal Year ?			"	 ,"mv_ch1","C",3,0,0,"G",""						,"mv_par01",""					,""						,""					,"","","","","","","","","","","","","","","","","","","","","","CTG","   ","S","",""})
Aadd(aPergs,{"Cod. Config. Livros?"	,"Codigo Config Libros ? 	"	,"T.Recs.Conf.Code ?     	","mv_ch2","C",3,0,0,"G",""						,"mv_par02",""					,""						,""					,"","","","","","","","","","","","","","","","","","","","","","CTN","   ","S","",""})
Aadd(aPergs,{"Moeda?"				,"Moneda ?"						,"Currency ?              	","mv_ch3","C",2,0,0,"G",""						,"mv_par03",""					,""						,""					,"","","","","","","","","","","","","","","","","","","","","","CTO","   ","S","",""})
Aadd(aPergs,{"Folha Inicial?"		,"Hoja de Inicio ?"				,"Initial Payroll ?       	","mv_ch4","N",6,0,0,"G",""						,"mv_par04",""					,""						,""					,"","","","","","","","","","","","","","","","","","","","","","   ","   ","S","",""})
Aadd(aPergs,{"Considerar?"			,"Considerar ?"					,"Consider ?              	","mv_ch5","N",1,0,1,"C",""						,"mv_par05","Saldo Acumulado"	,"Saldo Acumulado"		,"Accumulated Bal"	,"","","Mov. Periodo   ","Mov. Periodo   ","Mov. Periodo   ","","","","","","","","","","","","","","","","","   ","   ","S","",""})   
Aadd(aPergs,{"Taxa PTU"				,"Tasa PTU"						,"Enter indexation value"	,"mv_ch6","N",6,4,0,"G",""						,"mv_PAR06",""					,""						,""					,"","","","","" ,"","","","","","","","","","","","","","","","","   ","   ","S","",""})
Aadd(aPergs,{"Tipo de Saldo?"		, "Tipo de Saldo?"				, "Tipo de Saldo?" 			,"mv_ch7","C",1,0,0,"G"	,"VldTpSald( MV_PAR07 )","mv_par07",""					,""						,""					,"","","","",""	,"","","","","","","","","","","","","","","","","SLD","   ","S","",""})

// Relatorios Gerenciais com nome da visao
aHelpPor :=	{	"Informe se deseja utilizar no titulo"    , "do relatorio o nome da visao."}
aHelpEsp := {	"Informe si desea utilizar en el titulo"  , "del informe el nombre de la vision."}
aHelpEng := {	"Confirm if you want to use the vision"   , "name as the report title."}
Aadd(aPergs,{"Titulo como nome da visao ?", "¿Tit como nombre de la vision?", "Title as vision name ?"     ,"mv_ch8","N",1,0,2,"C"	,""                     ,"mv_par08","Sim"   ,"Si"   ,"Yes"  ,"","","Nao","No"   ,"No"   ,"","","","","","","","","","","","","","","","","   ","","N","","",aHelpPor,aHelpEng,aHelpSpa})

AjustaSx1(cPerg,aPergs) 

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}	

aAdd(aHelpPor,"Informar o calendario referente ao  " )
aAdd(aHelpPor,"exercício contábil para impressao   " )
aAdd(aHelpPor,"do relatório."   )
aAdd(aHelpSpa,"Informe el calendario referente     " )
aAdd(aHelpSpa,"al ejercicio contable para impresion" )
aAdd(aHelpSpa,"del informe."   )
aAdd(aHelpEng,"Indicate calendar referring to      " )
aAdd(aHelpEng,"fiscal year to print the report.    " )
PutSX1Help("P."+cPerg+"01.",aHelpPor,aHelpSpa,aHelpEng,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}	

aAdd(aHelpPor,"Informar a configuração do livro que" )
aAdd(aHelpPor,"define forma como o relatório será  " )
aAdd(aHelpPor,"emitido." )
aAdd(aHelpSpa,"Informe la configuracion del libro  " )
aAdd(aHelpSpa,"que define la forma como se emitira " )
aAdd(aHelpSpa,"el informe." )
aAdd(aHelpEng,"Indicate book configuration that    " )
aAdd(aHelpEng,"defines the way the report will be  " )
aAdd(aHelpEng,"issued." )
PutSX1Help("P."+cPerg+"02.",aHelpPor,aHelpSpa,aHelpEng,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}	

aAdd(aHelpPor,"Informar a moeda em que será emitido o " )
aAdd(aHelpPor,"relatório.                             " )
aAdd(aHelpSpa,"Informe la moneda en que se emitira el " )
aAdd(aHelpSpa,"informe.                               " )
aAdd(aHelpEng,"Indicate currency in which the report  " )
aAdd(aHelpEng,"will be issued.                        " )
PutSX1Help("P."+cPerg+"03.",aHelpPor,aHelpSpa,aHelpEng,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}	

aAdd(aHelpPor,"Informar a folha inicial na impressão " )
aAdd(aHelpPor,"no relatório."                          )
aAdd(aHelpSpa,"Informar la hoja inicial en la "        )
aAdd(aHelpSpa,"impresion del informe"                  )
aAdd(aHelpEng,"Indicate initial page of report print." )
PutSX1Help("P."+cPerg+"04.",aHelpPor,aHelpSpa,aHelpEng,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}	

aAdd(aHelpPor,"Informar se considera saldo acumulado" )
aAdd(aHelpPor,"ou movimento do período.             " )
aAdd(aHelpSpa,"Informe si se considera el saldo     " )
aAdd(aHelpSpa,"acumulado o el saldo del periodo.    " )
aAdd(aHelpEng,"Indicate whether it considers        " )
aAdd(aHelpEng,"retained balance or balance of       " )
aAdd(aHelpEng,"the period.                          " )
PutSX1Help("P."+cPerg+"05.",aHelpPor,aHelpSpa,aHelpEng,.T. )

aHelpPor	:= {} 
aHelpSpa	:= {}
aHelpEng	:= {}	

Aadd(aHelpPor,"Informe a taxa de atualizacao do   " )
Aadd(aHelpPor,"demostrativo da Participacao de    " )
Aadd(aHelpPor,"Utilidade dos Trabalhadores.       " )
Aadd(aHelpSpa,"Informe la tasa de actualizacion   " )
Aadd(aHelpSpa,"del estado de demostracion de      " )
Aadd(aHelpSpa,"Participacion en las Utilidades    " )
Aadd(aHelpSpa,"de los Trabajadores.               " )
Aadd(aHelpEng,"Enter update rate of the statement " )
Aadd(aHelpEng," of Participation in the Profits   " )
Aadd(aHelpEng," of Workers.")
PutSX1Help("P."+cPerg+"06.",aHelpPor,aHelpSpa,aHelpEng,.T. )

aHelpPor	:= {} 
aHelpSpa	:= {}
aHelpEng	:= {}	

Aadd(aHelpPor,"Informar o tipo de saldo que deve  " )
Aadd(aHelpPor,"ser considerado na impressão do    " )
Aadd(aHelpPor,"relatório.                         " )
Aadd(aHelpSpa,"Informar el tipo de saldo que      " )
Aadd(aHelpSpa," debe considerarse en la impresion " )
Aadd(aHelpSpa," del informe.                      " )
Aadd(aHelpEng,"Indicate balance type that must    " )
Aadd(aHelpEng,"be considered in report print.     " )
PutSX1Help("P."+cPerg+"07.",aHelpPor,aHelpSpa,aHelpEng,.T. )

Return
