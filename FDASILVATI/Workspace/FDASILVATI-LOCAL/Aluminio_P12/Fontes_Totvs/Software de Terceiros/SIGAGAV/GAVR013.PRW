#INCLUDE "Protheus.ch"
#INCLUDE "GAVR013.CH"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GAVR013 ³ Autor ³Joeudo Santana Ferreira ³ Data ³10/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatório de etapas de pre-fatura		                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/   

Function GAVR013()
Local oReport
Private cPerg := "GVR13A"       
If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef()
	oReport:PrintDialog()
Else
	GAVR013R3()
EndIf
Return  
                                                                                                       
/*     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ReportDef³Autor  ³Joeudo Santana Ferreira³Data  ³10/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatório de faturas emitidas no período                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp01: nReg = Registro posicionado do SC3 apartir Browse  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ oExpO1: Objeto do relatorio                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                         
Static Function ReportDef()
Local oReport 
Local oSection1
Local oSection 
Local oCell
Local cTitle := OemToAnsi(STR0003) //"Relatório de Etapas de Pré-Faturas"
Local cPFatAnt	:= ""
Local cNomDes	:= ""
Local cNomExe	:= ""

Pergunte(cPerg,.F.)    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport := TReport():New("GAVR013",cTitle,"GVR13A",{|oReport| ReportPrint(oReport)},STR0003) //"Relatório de Etapas de Pré-Faturas"
oReport:SetLandscape()  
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da celulas da secao do relatorio                                ³
//³                                                                        ³
//³TRCell():New                                                            ³
//³ExpO1 : Objeto TSection que a secao pertence                            ³
//³ExpC2 : Nome da celula do relatório. O SX3 será consultado              ³
//³ExpC3 : Nome da tabela de referencia da celula                          ³
//³ExpC4 : Titulo da celula                                                ³
//³        Default : X3Titulo()                                            ³
//³ExpC5 : Picture                                                         ³
//³        Default : X3_PICTURE                                            ³
//³ExpC6 : Tamanho                                                         ³
//³        Default : X3_TAMANHO                                            ³
//³ExpL7 : Informe se o tamanho esta em pixel                              ³
//³        Default : False                                                 ³
//³ExpB8 : Bloco de código para impressao.                                 ³
//³        Default : ExpC2                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oSection:= TRSection():New(oReport,STR0003,{"FSU"},/*aOrdem*/)  //'ANALISE DE CARGA X PEDIDO'
oSection:SetHeaderPage()  
oSection:SetHeaderSection()  
oSection:SetLinesBefore(1)

TRCell():New(oSection,"FSP_NUMPFA","FSP",STR0020 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  // "Pré-Fatura"
TRCell():New(oSection,"ENTIDADE","",STR0021 /*Titulo*/,/*Picture*/,18,/*lPixel*/,/*{|| code-block de impressao }*/)   //"Entidade"
TRCell():New(oSection,"FSP_CODENT","FSP",STR0022 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "CÓd. Entidade"
TRCell():New(oSection,"CLIENTE","FSP",STR0023 /*Titulo*/,/*Picture*/,10/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  // "Cliente"
TRCell():New(oSection,"A1_NOME","SA1",STR0024 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  // "Nome do Cliente"

oBreak:= TRBreak():New(oSection, oSection:Cell(1), STR0003)       //Pré-Fatura

oSection1:= TRSection():New(oSection,STR0003,{"FSU"},/*aOrdem*/)  //'ANALISE DE CARGA X PEDIDO'
oSection1:SetHeaderPage()  
oSection1:SetHeaderSection()   
                                                                                                                                                   
TRCell():New(oSection1,"FSU_SEQETA","FSU",STR0025 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)    // "Seq."
TRCell():New(oSection1,"FSU_CODETA","FSU",STR0026 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)    	// "Etapa"
TRCell():New(oSection1,"FSS_DESCRI","FSS",STR0027 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Descr. Etapa"
TRCell():New(oSection1,"FSU_TIPENT","FSU",STR0021 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  // "Entidade"
TRCell():New(oSection1,"FSU_CODENT","FSU",STR0022 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)     // "Cód. Entid"
TRCell():New(oSection1,"FSU_DESTIN","FSU",STR0028 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)   // "Destin."
TRCell():New(oSection1,"FSU_CODDES","FSU",STR0029 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)     // "Cd. Des."
TRCell():New(oSection1,"NOMEDES",,STR0030 /*Titulo*/,/*Picture*/,15,/*lPixel*/,/*{|| code-block de impressao }*/) // "Nome Destinat."
TRCell():New(oSection1,"FSU_DTINET","FSU",STR0031 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)   // "Dt. Início"
TRCell():New(oSection1,"FSU_DTPREN","FSU",STR0032 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)   // "Dt. Prev."
TRCell():New(oSection1,"FSU_DTENCE","FSU",STR0033 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)   // "Dt. Encer."
TRCell():New(oSection1,"SITUACAO",,STR0034 /*Titulo*/,/*Picture*/,10,/*lPixel*/,/*{|| code-block de impressao }*/)  // "Situação"
TRCell():New(oSection1,"FSU_USUEXE","FSU",STR0035 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  // "Exec."
TRCell():New(oSection1,"NOMEEXE",,STR0036 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  // "Nome do Executor"

Return(oReport)

                    
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³Joeudo Santana Ferreira º Data ³ 10/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Query de impressao do relatorio                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
 
Static Function ReportPrint(oReport)
Local oSection := oReport:Section(1)     
Local oSection1  := oReport:Section(1):Section(1)
Local cOpcao:=""  
local cNomDes:=""  
Local cNomExe := ""       
Local cPFatAnt:= ""
Local aEntidade := { STR0008,; // "JUNCAO DE CONTRATO"
							STR0009,; // "CONTRATO"
							STR0010,; // "JUNCAO DE ASSUNTO"
							STR0011,; // "ASSUNTO"
							STR0012 } // "JUNCAO VIRTUAL"

Local aSituacao := { STR0013,STR0014,STR0015,STR0016 } // "EM ABERTO"###"INICIADA"###"ENCERRADA"###"SALTADA"
Local aDestin	:= {STR0017,STR0018 } // "GRUPO"###"USUARIO"
Local cFilter := "%%"
If !Empty(AllTrim(oReport:Section(1):GetSqlExp("FSU")))
	cFilter := "%AND " + oReport:Section(1):GetSqlExp("FSU")+"%"
Endif
         
If mv_par05 != 3 		// Não traz todas as etapas
	If mv_par05 == 1	// Em aberto
		cOpcao := "FSU.FSU_STATUS IN ('1','2') AND " 
	Else 				// 2 - Encerradas
		cOpcao := "FSU.FSU_STATUS IN ('3','4') AND " 
	EndIf
EndIf                

cOpcao := "%"+cOpcao+"%"
    
oSection:BeginQuery()
BeginSql Alias 'QRYFSP'                    

Select FSU.*,
	FSP.FSP_NUMPFA, FSP.FSP_ENTIDA, FSP.FSP_CODENT, FSP.FSP_CODCLI, FSP.FSP_LOJA,
   SA1.A1_NOME, FSS.FSS_DESCRI 	
From %table:FSP% FSP,%table:SA1% SA1, %table:FSU% FSU, %table:FSS% FSS 
Where FSP.FSP_FILIAL = %xfilial:FSP% 
	And FSP.FSP_NUMPFA Between %exp:mv_par01% And %exp:mv_par02% 
	And FSP.%NotDel% 
	And SA1.A1_FILIAL = %xfilial:SA1%
	And SA1.A1_COD = FSP.FSP_CODCLI 
	And SA1.A1_LOJA = FSP.FSP_LOJA 
	And SA1.%NotDel% 
	And FSU.FSU_FILIAL = %xfilial:FSU% 
	And FSU.FSU_PREFAT = FSP.FSP_NUMPFA 
	And FSU.FSU_CODETA Between %exp:mv_par03% And %exp:mv_par04%   
	And %Exp:cOpcao%    
	FSU.%NotDel% %exp:cFilter%
	And FSS.FSS_FILIAL = %xfilial:FSS% 
	And FSS.FSS_CODIGO = FSU.FSU_CODETA 
	And FSS.%NotDel% 
Order By FSP.FSP_NUMPFA, FSU.FSU_SEQETA
EndSql
		
oSection:EndQuery() 
     
oSection1:SetParentQuery()       

oSection:init()  
oSection1:init() 
oReport:SetMeter(('QRYFSP')->(RecCount()))

While  !oReport:Cancel() .And.('QRYFSP')->(!Eof())
    
                               
	If ('QRYFSP')->FSP_NUMPFA != cPFatAnt

		oSection:Cell("FSP_NUMPFA"):SetValue(('QRYFSP')->FSP_NUMPFA)
		oSection:Cell("ENTIDADE"):SetValue( aEntidade[Val(('QRYFSP')->FSP_ENTIDA)])		
		oSection:Cell("FSP_CODENT"):SetValue(('QRYFSP')->FSP_CODENT)
		oSection:Cell("CLIENTE"):SetValue(('QRYFSP')->FSP_CODCLI + " " + ('QRYFSP')->FSP_LOJA )
		oSection:Cell("A1_NOME"):SetValue(('QRYFSP')->A1_NOME)

		cPFatAnt := ('QRYFSP')->FSP_NUMPFA 
		oSection:PrintLine() 
	EndIf             

   cNomDes := ""
	If !Empty(('QRYFSP')->FSU_CODDES)
	  	PswOrder(1) // Seta ordem por codigo de usuario/grupo
	 	If(PswSeek(('QRYFSP')->FSU_CODDES,('QRYFSP')->FSU_DESTIN=="2"))  
			cNomDes := PswRet()[1][2]
		EndIf	                         		
	EndIf	
		
	cNomExe := ""
	
 	If !Empty(('QRYFSP')->FSU_USUEXE)
		If (PswSeek(('QRYFSP')->FSU_USUEXE,.T.))
   			cNomExe := PswRet()[1][2]
   		EndIf
 	EndIf
 
                  
   oSection1:Cell("FSU_SEQETA"):SetValue(('QRYFSP')->FSU_SEQETA)
   oSection1:Cell("FSU_CODETA"):SetValue(('QRYFSP')->FSU_CODETA)   
   oSection1:Cell("FSS_DESCRI"):SetValue(fTAcento(('QRYFSP')->FSS_DESCRI))  	
 	oSection1:Cell("FSU_TIPENT"):SetValue(aEntidade[Val(('QRYFSP')->FSU_TIPENT)])     		                             
   oSection1:Cell("FSU_CODENT"):SetValue(('QRYFSP')->FSU_CODENT) 
	oSection1:Cell("FSU_DESTIN"):SetValue(aDestin[Val(('QRYFSP')->FSU_DESTIN)])  
   oSection1:Cell("FSU_CODDES"):SetValue(('QRYFSP')->FSU_CODDES)    	
  	oSection1:Cell("NOMEDES"):SetValue(cNomDes) 	  	   		
   oSection1:Cell("FSU_DTINET"):SetValue(DtoC(('QRYFSP')->FSU_DTINET))   		                                          
   oSection1:Cell("FSU_DTPREN"):SetValue(DtoC(('QRYFSP')->FSU_DTPREN))     		
   oSection1:Cell("FSU_DTENCE"):SetValue(DtoC(('QRYFSP')->FSU_DTENCE)) 
   oSection1:Cell("SITUACAO"):SetValue(aSituacao[Val(('QRYFSP')->FSU_STATUS)])   		               
 	oSection1:Cell("NOMEEXE"):SetValue(cNomExe)  		
   		                         
	oSection1:PrintLine() 
	('QRYFSP')->(dbSkip())
	oReport:IncMeter()

EndDo    
oSection:Finish() 
oSection1:Finish() 	    

Return( NIL )
                

                



//---------------------------------- RELEASE 3 ---------------------------------------------

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVR013   º Autor ³ Alexandre B. Silva º Data ³  30/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatório de etapas de pre-fatura                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GAVR013R3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1	:= STR0001 // "Este programa tem como objetivo imprimir relatorio "
Local cDesc2	:= STR0002 // "de acordo com os parametros informados pelo usuario."
Local cDesc3	:= STR0003 //"Relatório de Etapas de Pré-Faturas"
Local cPict		:= ""
Local titulo	:= STR0003 // "Relatório de Etapas de Pré-Faturas"
Local nLin		:= 80

Local Cabec1	:= STR0004 // "PRE-FATURA  ENTIDADE            COD.ENTIDADE  CLIENTE    NOME DO CLIENTE"
Local Cabec2	:=	STR0005 // "    SEQ.  ETAPA   DESCR. ETAPA          ENTIDADE            COD.ENTID.   DESTIN.  CD.DES. NOME DESTINAT.   DT.INICIO   DT.PREV.    DT. ENCER.  SITUACAO    EXEC.   NOME DO EXECUTOR"
Local Imprime	:= .T.
Local aOrd 		:= {}
Local cPerg		:= "GVR13A"

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 220
Private tamanho      := "G"
Private nomeprog     := "GAVR013" 
Private nTipo        := 15
Private aReturn      := { STR0006, 1, STR0007, 1, 2, 1, "", 1 }//"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cbcont     	:= 00
Private CONTFL     	:= 01
Private m_pag      	:= 01
Private wnrel      	:= "GAVR013" 

Private cString := "FSU"

// Criação das variáveis de parametrização
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.T.)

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

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ Alexandre B. Silva º Data ³  30/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVR013                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local cQuery	:= ""
Local nCont		:= 0
Local aArea		:= GetArea()

Local cLinhaPre := "  ######    ##################  ###########   #########  ############################################################"
Local aLinhaPre := Array(5)
Local cLinha	:= "      ##  ######  ####################  ##################  ###########  #######  ######  ###############  ##########  ##########  ##########  ##########  ######  ###############"
Local aLinha	:= Array(14)

Local aEntidade := { STR0008,; // "JUNCAO DE CONTRATO"
							STR0009,; // "CONTRATO"
							STR0010,; // "JUNCAO DE ASSUNTO"
							STR0011,; // "ASSUNTO"
							STR0012 } // "JUNCAO VIRTUAL"

Local aSituacao := { STR0013,STR0014,STR0015,STR0016 }//"EM ABERTO"##"INICIADA"##"ENCERRADA"##"SALTADA"
Local aDestin	:= {STR0017,STR0018 } // "GRUPO"###"USUARIO"

Local cPFatAnt	:= ""
Local cNomDes	:= ""
Local cNomExe	:= ""

Local bCabec	:= { ||	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo), ;
      						nLin := 9 }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criação da área temporaria (query) com os registros selecionados    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Select("RPTFSP") > 0

	RPTFSP->(DbCloseArea())
	
EndIf

cQuery := "Select FSU.*, FSP.FSP_NUMPFA, FSP.FSP_ENTIDA, FSP.FSP_CODENT, FSP.FSP_CODCLI, FSP.FSP_LOJA, "
cQuery += "       SA1.A1_NOME, FSS.FSS_DESCRI "
cQuery += "  From " + RetSqlName("FSP") + " FSP, "
cQuery += RetSqlName("SA1") + " SA1, "
cQuery += RetSqlName("FSU") + " FSU, "
cQuery += RetSqlName("FSS") + " FSS "
cQuery += " Where FSP.FSP_FILIAL = '" + xFilial("FSP") + "' "
cQuery += "   And FSP.FSP_NUMPFA Between '" + mv_par01 + "' And '" + mv_par02 + "' "
cQuery += "   And FSP.D_E_L_E_T_ = ' ' "
cQuery += "   And SA1.A1_FILIAL = '" + xFilial("SA1") + "' "
cQuery += "   And SA1.A1_COD = FSP.FSP_CODCLI "
cQuery += "   And SA1.A1_LOJA = FSP.FSP_LOJA "
cQuery += "   And SA1.D_E_L_E_T_ = ' ' "
cQuery += "   And FSU.FSU_FILIAL = '" + xFilial("FSU") + "' "
cQuery += "   And FSU.FSU_PREFAT = FSP.FSP_NUMPFA "
cQuery += "   And FSU.FSU_CODETA Between '" + mv_par03 + "' And '" + mv_par04 + "' "
If mv_par05 != 3 // Não traz todas as etapas

	If mv_par05 == 1 // Em aberto
	
		cQuery += "  And FSU.FSU_STATUS IN ('1','2') "
		
	Else // 2 - Encerradas
	
		cQuery += "  And FSU.FSU_STATUS IN ('3','4') "
		
	EndIf
	
EndIf
cQuery += "   And FSU.D_E_L_E_T_ = ' ' "
cQuery += "   And FSS.FSS_FILIAL = '" + xFilial("FSS") + "' "
cQuery += "   And FSS.FSS_CODIGO = FSU.FSU_CODETA "
cQuery += "   And FSS.D_E_L_E_T_ = ' ' "
cQuery += " Order By FSP.FSP_NUMPFA, FSU.FSU_SEQETA"

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFSP', .F., .T.)

TcSetField("RPTFSP","FSU_DTINET","D",8,0)
TcSetField("RPTFSP","FSU_DTPREN","D",8,0)
TcSetField("RPTFSP","FSU_DTENCE","D",8,0)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

COUNT TO nCont
SetRegua(nCont)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento e impressão                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RPTFSP->(DbGoTop())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se há dados a imprimir, e havendo, roda o cabecalho na primeira pagina³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If RPTFSP->( !EOF() )
	nLin := 8
	Cabec( Titulo , Cabec1 , Cabec2 , NomeProg , Tamanho , nTipo)
EndIf

While !RPTFSP->(EOF())

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica o cancelamento pelo usuario...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If lAbortPrint     
   
      @nLin,00 PSAY STR0019 // "*** CANCELADO PELO OPERADOR ***"
      Exit
      
   Endif
   
	If !Empty(aReturn[7]) .And. !RPTFSP->(&(aReturn[7]))
	
		RPTFSP->(DbSkip())
		Loop
		
	EndIf

	If RPTFSP->FSP_NUMPFA != cPFatAnt
	
		aLinhaPre[1] := RPTFSP->FSP_NUMPFA
		aLinhaPre[2] := aEntidade[Val(RPTFSP->FSP_ENTIDA)]
		aLinhaPre[3] := RPTFSP->FSP_CODENT
		aLinhaPre[4] := RPTFSP->FSP_CODCLI + " " + RPTFSP->FSP_LOJA
		aLinhaPre[5] := RPTFSP->A1_NOME

		nLin++
		FmtLin(aLinhaPre,cLinhaPre,,,@nLin,.T.,bCabec)
		nLin++

		cPFatAnt := RPTFSP->FSP_NUMPFA

   EndIf

	If !Empty(RPTFSP->FSU_CODDES)	

		PswOrder(1) // Seta ordem por codigo de usuario/grupo
		If PswSeek(RPTFSP->FSU_CODDES,RPTFSP->FSU_DESTIN=="2")
		
			cNomDes := PswRet()[1][2]
			
		Else
		
			cNomDes := ""
			
		EndIf
		
	Else
	
		cNomDes := ""
		
	EndIf
	
	If !Empty(RPTFSP->FSU_USUEXE)
	
		If PswSeek(RPTFSP->FSU_USUEXE,.T.)
			cNomExe := PswRet()[1][2]
		Else
			cNomExe := ""
		EndIf
		
	Else
	
		cNomExe := ""
		
	EndIf

   aLinha[1]	:= RPTFSP->FSU_SEQETA
   aLinha[2]	:= RPTFSP->FSU_CODETA
   aLinha[3]	:= fTAcento(RPTFSP->FSS_DESCRI)
   aLinha[4]	:= aEntidade[Val(RPTFSP->FSU_TIPENT)]
   aLinha[5]	:= RPTFSP->FSU_CODENT
   aLinha[6]	:= aDestin[Val(RPTFSP->FSU_DESTIN)]
   aLinha[7]	:= RPTFSP->FSU_CODDES
   aLinha[8]	:= fTAcento(cNomDes)
   aLinha[9]	:= DtoC(RPTFSP->FSU_DTINET)
   aLinha[10]	:= DtoC(RPTFSP->FSU_DTPREN)
   aLinha[11]	:= DtoC(RPTFSP->FSU_DTENCE)
   aLinha[12]	:= aSituacao[Val(RPTFSP->FSU_STATUS)]
   aLinha[13]	:= RPTFSP->FSU_USUEXE
   aLinha[14]	:= fTAcento(cNomExe)
   
	FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)
	
   RPTFSP->(dbSkip()) // Avanca o ponteiro do registro no arquivo
   
	IncRegua()

EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RPTFSP->(DbCloseArea())
RestArea(aArea)

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1

   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)

Endif

MS_FLUSH()

Return