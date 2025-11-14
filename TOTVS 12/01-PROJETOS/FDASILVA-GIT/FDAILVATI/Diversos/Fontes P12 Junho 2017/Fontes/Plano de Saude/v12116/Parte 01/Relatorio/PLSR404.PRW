#INCLUDE "PLSR404.CH"
#INCLUDE "PROTHEUS.CH"         

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³FUNCAO    ³ PLSR404  ³ Autor ³ TOTVS                 ³ Data ³ 11/09/2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Registros de Eventos pagos							        ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPLS                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
FUNCTION PLSR404()

Local oReport

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport := ReportDef()
	oReport:PrintDialog()
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄ-ÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄ--ÄÄÄÄÄ¿±±±
±±³Funcao    ³ReportDef ³ Autor ³TOTVS                ³ Data ³ 11/09/2012 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ-ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄ--ÄÄÄ´±±±
±±³Descricao ³ Livro II ANS - Registros de Eventos e sua Movimentação     ³±±± 
±±³          ³ Financeira                                                 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSR404()                                                  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ SIGAPLS                                                    ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function ReportDef()

Local oReport
Local oLIVRO2, oNatureza, oEncerramento,oOcorrencias,oRedePropria,oTerceiros,oTotalGeral
Local oTotal1,oTotal2,oTotal3,oTotal4
Local oBreak, oBreak2

oReport := TReport():New("PLSR404",FunDesc(),"PLR404",{|oReport| ReportPrint(oReport,oLivro2,oTotal1,oTotal2,oTotal3)},STR0002) //"Eventos de PEGS e RDAS"
oReport:SetLandscape()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria novo SX1...						                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()
Pergunte("PLR404",.F.)  
  
oLivro2 := TRSection():New(oReport,STR0002,{"TRB"},{STR0005},/*Campos do SX3*/,/*Campos do SIX*/) 
oLivro2:SetTotalInLine(.F.)

TRCell():New(oLivro2,"PRESTADOR" ,"BD6",STR0049,			     			 ,30	  ,,)//Prestador do servico
TRCell():New(oLivro2,"TIPOTITULO","BD6",STR0045,			     			 ,4	      ,,)//Tipo de documento
TRCell():New(oLivro2,"NUMFAT"	  ,"BD6",STR0046,			     			 ,13	  ,,)//Numero do documento
TRCell():New(oLivro2,"NUMEVEN"   ,"BD6",STR0005,"@R XXXXXXXXXXXXXXXXXXXXXX" ,26	  ,,)
TRCell():New(oLivro2,"CONTRATO"  ,"BD6",STR0006,"@R XXXXXXXXXXXXXXXXXXXXXX" ,23      ,,) //"Zona Franca"
TRCell():New(oLivro2,"DTEMISSAO" ,"BD6",STR0048,			     			 ,8	      ,,)//Data de emissao
TRCell():New(oLivro2,"VENCCONTR" ,"BD6",STR0015,/*Picture*/				 ,10	  ,,)
TRCell():New(oLivro2,"NATUREZA"  ,"BD6",STR0007,/*Picture*/				 ,1       ,,)
TRCell():New(oLivro2,"COB" 		  ,"BD6",STR0008,/*Picture*/	             ,3       ,,)
TRCell():New(oLivro2,"NOMEPR"    ,"BD6",STR0011,/*Picture*/				 ,35	  ,,)
TRCell():New(oLivro2,"CNPJPR"    ,"BD6",STR0012,/*Picture*/				 ,20	  ,,)
TRCell():New(oLivro2,"USUEVEN"   ,"BD6",STR0013,/*Picture*/				 ,35      ,,)
TRCell():New(oLivro2,"EVENTO"    ,"BD6",STR0014,/*Picture*/				 ,10	  ,,)
TRCell():New(oLivro2,"CONHEC"    ,"BD6",STR0009,/*Picture*/				 ,10	  ,,)
TRCell():New(oLivro2,"DTPROV"    ,"BD6",STR0047,			     			 ,8	      ,,)//Data da contabilizacao
TRCell():New(oLivro2,"PAGAMEN"   ,"BD7",STR0010,/*Picture*/				 ,10	  ,,)
TRCell():New(oLivro2,"VALOR"     ,"BD6",STR0016,"@E 999,999,999.99"		 ,14 	  ,,) //"Serie"
TRCell():New(oLivro2,"GLOSA"     ,"BD6",STR0050,		 					 ,14 	  ,,) //valor da glosa
TRCell():New(oLivro2,"PAGO"      ,"BD6",STR0051,							 ,14 	  ,,) //valor pago
oReport:Section(1):Cell("VALOR"):SetHeaderAlign("RIGHT") 

oRedePropria := TRSection():New(oReport,STR0002,{"TRB"},{STR0005},/*Campos do SX3*/,/*Campos do SIX*/) 
oRedePropria:SetTotalInLine(.F.)
TRCell():New(oRedePropria,"TIPOTITULO",,"",			     	     	 ,4	  	  ,,)//Tipo de documento
TRCell():New(oRedePropria,"NUMFAT"	  ,,"",			     	 			 ,13	  ,,)//Numero do documento
TRCell():New(oRedePropria,"NUMEVEN"  ,,"","@R XXXXXXXXXXXXXXXXXXXXXX"   ,23	  ,,)
TRCell():New(oRedePropria,"CONTRATO" ,,"","@R XXXXXXXXXXXXXXXXXXXXXX"   ,23      ,,)//"Zona Franca"
TRCell():New(oRedePropria,"VENCCONTR",,"",/*Picture*/				     ,10	  ,,)
TRCell():New(oRedePropria,"NATUREZA" ,,"",/*Picture*/		             ,1       ,,)
TRCell():New(oRedePropria,"COB" 	  ,,"",/*Picture*/	                 ,3       ,,)
TRCell():New(oRedePropria,"NOMEPR"   ,,"",/*Picture*/				     ,35	  ,,) //"Documento"
TRCell():New(oRedePropria,"CNPJPR"   ,,"",/*Picture*/				     ,20	  ,,)
TRCell():New(oRedePropria,"USUEVEN"  ,,"",/*Picture*/				     ,32      ,,)
TRCell():New(oRedePropria,"EVENTO"   ,,"",/*Picture*/				     ,10	  ,,)
TRCell():New(oRedePropria,"CONHEC"   ,,"",/*Picture*/				     ,10	  ,,)
TRCell():New(oRedePropria,"DTPROV"   ,,"",			     	 			 ,8	      ,,)
TRCell():New(oRedePropria,"PAGAMEN"  ,,"",/*Picture*/				     ,10	  ,,)
TRCell():New(oRedePropria,"VALOR"     ,"BD6",STR0016,"@E 999,999,999.99"	,14   ,,) //"Serie"

oTerceiros := TRSection():New(oReport,STR0002,{"TRB"},{STR0005},/*Campos do SX3*/,/*Campos do SIX*/) 
oTerceiros:SetTotalInLine(.F.)
TRCell():New(oTerceiros,"NUMEVEN"   ,,"     ","@R XXXXXXXXXXXXXXXXXXXXXX"  ,23	  ,,)
TRCell():New(oTerceiros,"CONTRATO"  ,,"     ","@R XXXXXXXXXXXXXXXXXXXXXX"  ,23   ,,)//"Zona Franca"
TRCell():New(oTerceiros,"VENCCONTR" ,,"     ",/*Picture*/				    ,10	  ,,)
TRCell():New(oTerceiros,"NATUREZA"  ,,"     ",/*Picture*/				    ,1    ,,)
TRCell():New(oTerceiros,"COB"       ,,"     ",/*Picture*/	                ,3    ,,)
TRCell():New(oTerceiros,"NOMEPR"    ,,"     ",/*Picture*/				    ,35	  ,,)
TRCell():New(oTerceiros,"CNPJPR"    ,,"     ",/*Picture*/				    ,20	  ,,)
TRCell():New(oTerceiros,"USUEVEN"   ,,"     ",/*Picture*/				    ,35   ,,)
TRCell():New(oTerceiros,"EVENTO"    ,,"     ",/*Picture*/				    ,10	  ,,)
TRCell():New(oTerceiros,"CONHEC"    ,,"     ",/*Picture*/				    ,10	  ,,)
TRCell():New(oTerceiros,"PAGAMEN"   ,,"     ",/*Picture*/				    ,10	  ,,)
TRCell():New(oTerceiros,"TERCEIRO"  ,"BD6"   , "    ","@E 999,999,999.99"	,14   ,,)


oTotalGeral := TRSection():New(oReport,STR0002,{"TRB"},{STR0005},/*Campos do SX3*/,/*Campos do SIX*/) 
TRCell():New(oTotalGeral,"NUMEVEN"  ,," ","@R XXXXXXXXXXXXXXXXXXXXXX"   ,23	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotalGeral,"CONTRATO" ,," ","@R XXXXXXXXXXXXXXXXXXXXXX"   ,23      ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Zona Franca"
TRCell():New(oTotalGeral,"VENCCONTR",," ",/*Picture*/				     ,10	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotalGeral,"NATUREZA" ,," ",/*Picture*/				     ,1       ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotalGeral,"COB" 	 ,," ",/*Picture*/	                     ,3       ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotalGeral,"NOMEPR"   ,," ",/*Picture*/				     ,35	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oTotalGeral,"CNPJPR"   ,," ",/*Picture*/				     ,20	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oTotalGeral,"USUEVEN"  ,," ",/*Picture*/				     ,39      ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oTotalGeral,"EVENTO"   ,," ",/*Picture*/				     ,10	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotalGeral,"CONHEC"   ,," ",/*Picture*/				     ,10	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotalGeral,"PAGAMEN"  ,," ",/*Picture*/				     ,10	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotalGeral,"VALORTOT" ,"BD6","","@E 999,999,999.99"		 ,14 	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Serie"

oEncerramento := TRSection():New(oReport,,{"TRB"},,/*Campos do SX3*/,/*Campos do SIX*/)   
TRCell():New(oEncerramento,"CONREG" ,"TRB"," ", ,500 ,/*lPixel*/,/*{|| code-block de impressao }*/)                                                  

oOcorrencias:= TRSection():New(oReport,,{"TRB"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
TRCell():New(oOcorrencias,"DESC" ,"TRB"	,STR0040,/*Picture*/,500,/*lPixel*/,/*{||  }*/)

Return(oReport)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄ--ÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³TOTVS                ³ Data ³11/09/2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄ--ÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,oLivro2,oTotal1,oTotal2,oTotal3,oTotal4)

Local oBreak, oBreak1,oBreak2, oBreak3
Local oRedePropria	:= oReport:Section(2)
Local oTerceiros	:= oReport:Section(3)
Local oTotalGeral   := oReport:Section(4)
Local oEncerramento	:= oReport:Section(5)
Local oOcorrencias	:= oReport:Section(6)  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do relatorio...                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nSeq        := 1
Local dTerCon      		//Termino do Contrato
Local cNumEve      		//Numero do evento
Local dDatCon      		//data do conhecimento do evento
Local dDatEve      		//data da ocorrencia do evento
Local cUsuEve     	 	//nome do usuario do evento
Local dDatPag      		//data do pagamento do evento
Local cNumCon     		//Numero do contrato
Local cUsrPri           //nome do usuario principal
Local cCPF              //cnpj do usuario principal
Local cNaturez          //natureza
Local cCobert           //cobertura
Local dDTProv     		//data da provisao
Local dDTEmissao  		//data de emissao
Local cTipoTitulo := "" //tipo de titulo
Local cNumFat     := "" //numero da fatura
Local cPrestador  := "" //prestador
Local cChave      := ""
Local cCodCli     := ""
Local cLoja       := ""
Local cTipFat     := ""
Local cGlosa	  := ""
Local cPago 	  := ""
Local nValor      := 0  //valor do evento
Local nTotProEmit := 0
Local nTotCreEmit := 0
Local nTotTotEmit := 0 
Local nTmp 		  := 0       
Local cNroLvr     :='0002'
Local cTexto 

Private cDesc1    := STR0001
Private cSigaadv  := Upper(AllTrim(GetPvProfString( GetEnvServer(), "StartPath", "", GetADV97() ))) 

Do Case
   Case mv_par06 == 1 // Imprime somente Livro
        lLivro := .T.
        lLog   := .F.
   Case mv_par06 == 2 // Imprime somente log de ocorrencias
        lLivro := .F.
        lLog   := .T.
   Case mv_par06 == 3 // Imprime ambos
        lLivro := .T.
        lLog   := .T.
EndCase        


cTitulo := alltrim(Upper(STR0001)) + " - Periodo: " + dtoc(mv_par01) + " a " + dtoc(mv_par02)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa vetor com log de ocorrencias                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aLog := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona indices                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA3->(DBSetOrder(1)) // Familia/Usuario
BD1->(DBSetOrder(1)) // Locais de Atendimento
BA1->(DBSetOrder(2)) // Usuarios
BAU->(DBSetOrder(1)) // RDA
BI3->(DBSetOrder(1)) // Produto Saude
BQC->(DBSetOrder(1)) // Sub-Contrato
BT5->(DBSetOrder(1)) // Contrato
BG9->(DBSetOrder(1)) // Grupo/Empresa
SA1->(DBSetOrder(1)) // Cliente
BQU->(DbSetOrder(1)) // Bloqueio Sub-Contrato
BG1->(DbSetOrder(1)) // Bloqueio Familia
BG3->(DbSetOrder(1)) // Bloqueio Usuario
BA0->(DbSetOrder(1)) // Operadora
BQB->(DbSetOrder(1)) // Versoes dos Contratos

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona Operadora...					                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA0->(DbSeek(xFilial("BA0")+mv_par03))
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Transforma parametros Range em expressao SQL   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MakeSqlExpr(oReport:uParam)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Query do relatório da secao 1                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:Section(1):BeginQuery()	

cAliasBD6 := GetNextAlias() 
	cOrder := "%BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO%" 	

BeginSql Alias cAliasBD6

	SELECT BD6_CODPEG, BD6_NUMERO, BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG,  
		BD6_DTDIGI, BD6_CODPRO,BD6_VLRPAG, BD6_CODLOC, BD6_CODLDP,BD6_NOMUSR, BD6_DATPRO,
		BD6_CODOPE, BD6_CODRDA,BD7_VLRPAG, BD7_DTGRCP, BD6_TIPTIT,BD6_NUMFAT, BD6_DTPRO, 
		BD6_DTDIGI, BD6_OPEFAT, BD6_VLRGLO, BD6_VLRPAG

	FROM %table:BD6% BD6 ,%table:BD7% BD7           
	
	WHERE BD6_FILIAL = %xFilial:BD6% 
		AND BD6_CODOPE =  %Exp:mv_par03% 
	   	AND BD6_OPERDA >= %Exp:mv_par03%
	  	AND BD6_CODEMP >= %Exp:mv_par04%
	  	AND BD6_CODEMP <= %Exp:mv_par05%  
	  	AND BD7_DTGRCP >= %Exp:dtos(mv_par01)% 
	  	AND BD7_DTGRCP <= %Exp:dtos(mv_par02)% 
	  	AND BD7_VLRPAG > 0   
	  	AND BD6_FASE IN ('3','4') 
		AND BD6_FILIAL = BD7_FILIAL 
		AND BD6_CODOPE = BD7_CODOPE 
		AND BD6_CODLDP = BD7_CODLDP 
		AND BD6_CODPEG = BD7_CODPEG
		AND BD6_NUMERO = BD7_NUMERO 
		AND BD6_SEQUEN = BD7_SEQUEN 
		AND BD6.%NotDel% 		  
		AND BD7.%NotDel%  
				  
	UNION	  
	SELECT BD6_CODPEG, BD6_NUMERO, BD6_OPEUSR, BD6_CODEMP,BD6_MATRIC, BD6_TIPREG, 
		BD6_DTDIGI, BD6_CODPRO,BD6_VLRPAG, BD6_CODLOC, BD6_CODLDP,	BD6_NOMUSR, BD6_DATPRO, 
		BD6_CODOPE, BD6_CODRDA ,0 ," " ,BD6_TIPTIT,BD6_NUMFAT, BD6_DTPRO,BD6_DTDIGI, BD6_OPEFAT,
		BD6_VLRGLO, BD6_VLRPAG
	FROM %table:BD6% BD6 
	
	WHERE BD6_FILIAL = %xFilial:BD6% 
 	  AND BD6_CODOPE =  %Exp:mv_par03% 
 	  AND BD6_OPERDA >= %Exp:mv_par03%
	  AND BD6_CODEMP >= %Exp:mv_par04%
   	  AND BD6_CODEMP <= %Exp:mv_par05%
	  AND BD6_DTDIGI >= %Exp:Dtos(mv_par01)%
	  AND BD6_DTDIGI <= %Exp:Dtos(mv_par02)%
	  AND BD6_FASE IN ('3','4') 
	  AND BD6_SITUAC = '1'
	  AND BD6.%NotDel%   
  
   ORDER BY %Exp:cOrder%

EndSql  

cDebug := GetLastQuery()[2]		//Para debugar a query

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Metodo EndQuery ( Classe TRSection )                                    ³
//³                                                                        ³
//³Prepara o relatório para executar o Embedded SQL.                       ³
//³                                                                        ³
//³ExpA1 : Array com os parametros do tipo Range                           ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)

If lLivro 
	If oReport:Page() =1
		oReport:SetTitle(STR0024 + cNroLvr)  
	EndIf
EndIf   

oReport:OnPageBreak({|| oReport:SetTitle(STR0001),.T.} )	   		
oLivro2:Cell("PRESTADOR") :SetBlock({|| Padr(Posicione("BA0",1, xFilial("BA0")+cPrestador,"BA0_NOMINT"),30) })
oLivro2:Cell("TIPOTITULO"):SetBlock({|| cTipoTitulo })
oLivro2:Cell("NUMFAT")    :SetBlock({|| cNumFat })
oLivro2:Cell("NUMEVEN")   :SetBlock({|| cNumEve })
oLivro2:Cell("CONTRATO")  :SetBlock({|| cNumCon })
oLivro2:Cell("DTEMISSAO") :SetBlock({|| dDTEmissao })
oLivro2:Cell("VENCCONTR") :SetBlock({|| dTerCon })
oLivro2:Cell("NATUREZA")  :SetBlock({|| cNaturez })
oLivro2:Cell("COB")       :SetBlock({|| cCobert })
oLivro2:Cell("NOMEPR")    :SetBlock({|| cUsrPri })
oLivro2:Cell("CNPJPR")    :SetBlock({|| cCPF })
oLivro2:Cell("USUEVEN")   :SetBlock({|| cUsuEve })
oLivro2:Cell("EVENTO")    :SetBlock({|| dDatEve })
oLivro2:Cell("CONHEC")    :SetBlock({|| dDatCon })
oLivro2:Cell("DTPROV")    :SetBlock({|| dDTProv })
oLivro2:Cell("PAGAMEN")   :SetBlock({|| dDatPag})
oLivro2:Cell("VALOR")     :SetBlock({|| nValor })
oLivro2:Cell("GLOSA")     :SetBlock({|| cGlosa})
oLivro2:Cell("PAGO")      :SetBlock({|| cPago})


oRedePropria:Cell("TIPOTITULO") :SetBlock({|| cTipoTitulo })
oRedePropria:Cell("NUMFAT")     :SetBlock({|| cNumFat })
oRedePropria:Cell("NUMEVEN")  	:SetBlock({|| cNumEve })
oRedePropria:Cell("CONTRATO")	:SetBlock({|| cNumCon })
oRedePropria:Cell("VENCCONTR")  :SetBlock({|| dTerCon })
oRedePropria:Cell("NATUREZA")	:SetBlock({|| cNaturez })
oRedePropria:Cell("COB")     	:SetBlock({|| cCobert })
oRedePropria:Cell("NOMEPR")  	:SetBlock({|| cUsrPri })
oRedePropria:Cell("CNPJPR")  	:SetBlock({|| cCPF })
oRedePropria:Cell("USUEVEN") 	:SetBlock({|| cUsuEve })
oRedePropria:Cell("EVENTO")     :SetBlock({|| dDatEve })
oRedePropria:Cell("CONHEC")  	:SetBlock({|| dDatCon })
oRedePropria:Cell("DTPROV")     :SetBlock({|| dDTProv })
oRedePropria:Cell("PAGAMEN") 	:SetBlock({|| dDatPag })
oRedePropria:Cell("VALOR")      :SetBlock({|| nValor })


oTerceiros:Cell("NUMEVEN")  :SetBlock({|| cNumEve })
oTerceiros:Cell("CONTRATO"):SetBlock({|| cNumCon })
oTerceiros:Cell("VENCCONTR")  :SetBlock({|| dTerCon })
oTerceiros:Cell("NATUREZA"):SetBlock({|| cNaturez })  
oTerceiros:Cell("COB")     :SetBlock({|| cCobert })
oTerceiros:Cell("NOMEPR")  :SetBlock({|| cUsrPri })
oTerceiros:Cell("CNPJPR")  :SetBlock({|| cCPF })
oTerceiros:Cell("USUEVEN") :SetBlock({|| cUsuEve })
oTerceiros:Cell("EVENTO")  :SetBlock({|| dDatEve })
oTerceiros:Cell("CONHEC")  :SetBlock({|| dDatCon })
oTerceiros:Cell("PAGAMEN") :SetBlock({|| dDatPag})
oTerceiros:Cell("TERCEIRO"):SetBlock({|| nTotCreEmit })


oTotalGeral:Cell("NUMEVEN")  :SetBlock({|| cNumEve })
oTotalGeral:Cell("CONTRATO"):SetBlock({|| cNumCon })
oTotalGeral:Cell("VENCCONTR")  :SetBlock({|| dTerCon })
oTotalGeral:Cell("NATUREZA"):SetBlock({|| cNaturez })
oTotalGeral:Cell("COB")     :SetBlock({|| cCobert })
oTotalGeral:Cell("NOMEPR")  :SetBlock({|| cUsrPri })
oTotalGeral:Cell("CNPJPR")  :SetBlock({|| cCPF })
oTotalGeral:Cell("USUEVEN") :SetBlock({|| cUsuEve })
oTotalGeral:Cell("EVENTO")  :SetBlock({|| dDatEve })
oTotalGeral:Cell("CONHEC")  :SetBlock({|| dDatCon })
oTotalGeral:Cell("PAGAMEN") :SetBlock({|| dDatPag })
oTotalGeral:Cell("VALORTOT")   :SetBlock({|| nTotProEmit+ nTotCreEmit })

oEncerramento:Cell("CONREG"):SetBlock({||cTexto })  
oOcorrencias:Cell("DESC")   :SetBlock({||cLog }) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicio da impressao do fluxo do relatório                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oReport:SetMeter((cAliasBD6)->(LastRec()))
dbSelectArea(cAliasBD6) 
oReport:Section(1):Init()
oReport:PrintText("")       
oReport:SkipLine() 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime termo de abertura...		                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! (cAliasBD6)->(Eof())
	If lLivro
		If !File("AbrLvr.ini")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Mensagem quando nao encontra o arquivo                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cMsg := "Arquivo AbrLvr.ini nao foi encontrado favor cria-lo " + chr(13)
			cMsg += "no diretorio  " + cSigaadv + chr(13)								
			cMsg += "de acordo com o padrao da ANS " + chr(13)
			cMsg += "Obs.: Nao sera impresso o termo de abertura e encerramento do Livro " + chr(13)		
			msgalert(cMsg,"AbrLvr.ini nao encontrado")
			lLivro := .F.
		Else
			Abertura(oReport)
		Endif
	Endif


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa BD6-Eventos de Contas Medicas                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !oReport:Cancel() .And. !(cAliasBD6)->(Eof())
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Verifica se foi cancelada a impressao                                 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If oReport:Cancel() 
			Exit
		EndIf 
	   
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa BA1-Usuario                                                    ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ! BA1->(DBSeek(xFilial("BA1")+(cAliasBD6)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))
	       cMsg := "Usuario (BA1) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + (cAliasBD6)->BD6_CODLDP + " / " + (cAliasBD6)->BD6_CODPEG + " / " + (cAliasBD6)->BD6_NUMERO + space(3)
	       cMsg += "Usuario: " + (cAliasBD6)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)
	       aadd(aLog,cMsg)
	       (cAliasBD6)->(DBSkip())
	       Loop
	   Endif
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa BA3-Familia                                                 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If  ! BA3->(DBSeek(xFilial("BA3")+(cAliasBD6)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC)))
	       cMsg := "Familia/Usuario (BA3) nao cadastrado    " + space(3)
	       cMsg += "Local/Peg/Numero: " + (cAliasBD6)->BD6_CODLDP + " / " + (cAliasBD6)->BD6_CODPEG + " / " + (cAliasBD6)->BD6_NUMERO + space(3)
	       cMsg += "Usuario: " + (cAliasBD6)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC)
	       aadd(aLog,cMsg)
	       (cAliasBD6)->(DBSkip())
	       Loop
	   Endif
	
	   If BA3->BA3_TIPOUS <> "1"
	   
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Acessa Sub-Contrato...			                                     ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If ! BQC->(DbSeek(xFilial("BQC")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
		       cMsg := "Sub-Contrato (BQC) nao cadastrado            " + space(3)
		       cMsg += "Local/Peg/Numero: " + (cAliasBD6)->BD6_CODLDP + " / " + (cAliasBD6)->BD6_CODPEG + " / " + (cAliasBD6)->BD6_NUMERO + space(3)
		       cMsg += "Sub-Contrato: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)
		       aadd(aLog,cMsg)
		       (cAliasBD6)->(DBSkip())
		       Loop
		   Endif    
		
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Acessa Contrato...			                                         ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If ! BT5->(DbSeek(xFilial("BT5")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
		       cMsg := "Contrato (BT5) nao cadastrado            " + space(3)
		       cMsg += "Local/Peg/Numero: " + (cAliasBD6)->BD6_CODLDP + " / " + (cAliasBD6)->BD6_CODPEG + " / " + (cAliasBD6)->BD6_NUMERO + space(3)
		       cMsg += "Contrato: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)
		       aadd(aLog,cMsg)
		       (cAliasBD6)->(DBSkip())
		       Loop
		   Endif    
		   
	   Endif	
	   
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa Grupo/Empresa...			                                     ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ! BG9->(DbSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)))
	       cMsg := "Grupo/Empresa (BG9) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + (cAliasBD6)->BD6_CODLDP + " / " + (cAliasBD6)->BD6_CODPEG + " / " + (cAliasBD6)->BD6_NUMERO + space(3)
	       cMsg += "Grupo/Empresa: " + BA1->(BA1_CODINT+BA1_CODEMP)
	       aadd(aLog,cMsg)
	       (cAliasBD6)->(DBSkip())
	       Loop
	   Endif    
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa BD1-Local de atendimento									  ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If  ! BD1->(DBSeek(xFilial("BD1")+(cAliasBD6)->BD6_CODOPE+(cAliasBD6)->BD6_CODLOC))
	       cMsg := "Local de Atendimento nao cadastrado     " + space(3)
	       cMsg += "Local/Peg/Numero: " + (cAliasBD6)->BD6_CODLDP + " / " + (cAliasBD6)->BD6_CODPEG + " / " + (cAliasBD6)->BD6_NUMERO + space(3)
	       cMsg += "Local: " + (cAliasBD6)->BD6_CODLOC
	       aadd(aLog,cMsg)
	       (cAliasBD6)->(DBSkip())
	       Loop
	   Endif
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa BI3-Produto Saude                                              ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If BI3->(DbSeek(xFilial("BI3")+BA1->(BA1_CODINT+BA1_CODPLA)))
	       cNaturez := BI3->BI3_TIPCON
	       cCobert  := BI3->BI3_CODSEG
	   Else		  
		   If BI3->(DbSeek(xFilial("BI3")+BA3->(BA3_CODINT+BA3_CODPLA)))
		       cNaturez := BI3->BI3_TIPCON
		       cCobert  := BI3->BI3_CODSEG
		   Else    
		       cMsg := "Produto (BI3) nao cadastrado            " + space(3)
		       cMsg += "Local/Peg/Numero: " + (cAliasBD6)->BD6_CODLDP + " / " + (cAliasBD6)->BD6_CODPEG + " / " + (cAliasBD6)->BD6_NUMERO + space(3)
		       cMsg += "Produto: " + BA3->(BA3_CODINT+BA3_CODPLA)
		       aadd(aLog,cMsg)
		       (cAliasBD6)->(DBSkip())
		       Loop
		   Endif    
	   Endif
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Inicializa variaveis                                               ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   cNumEve := (cAliasBD6)->BD6_CODLDP + "." + (cAliasBD6)->BD6_CODPEG + "." + (cAliasBD6)->BD6_NUMERO
	   dDatCon := (cAliasBD6)->BD6_DTDIGI
	   dDatEve := (cAliasBD6)->BD6_DATPRO
	   cUsuEve := substr((cAliasBD6)->BD6_NOMUSR,1,38)
	   nValor  := 0
	   cTipoTitulo := (cAliasBD6)->BD6_TIPTIT 
	   cNumFat     := (cAliasBD6)->BD6_NUMFAT
       dDTProv     := (cAliasBD6)->BD6_DTPRO
       cGlosa      := (cAliasBD6)->BD6_VLRGLO
       cValor      := (cAliasBD6)->BD6_VLRPAG
         
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Identifica tipo de usuario...			                             ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If BG9->BG9_TIPO == "1" // PF
	       cTipFat := "F"
	   Else
	   	   If val(BT5->BT5_TIPOIN) <> val(GetNewPar("MV_PLSCDIE","1"))
	       	   cTipFat := "R" // Repasse
	   	   Else
	       	   If val(BT5->BT5_TIPOIN) <> 0
		   	   	   cTipFat := "E" // Eventual
		       Else
		       	   cTipFat := "J" // PJ
		       Endif
	   	   Endif
	   Endif
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Pocisiona 0peradora...  					                             ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If cTipFat $ "E#R"
		   If ! BA0->(DBSeek(xFilial("BA0")+BA1->BA1_OPEORI))
		       cMsg := "Operadora Origem nao cadastrada    " + space(3)
		       cMsg += "Local/Peg/Numero: " + (cAliasBD6)->BD6_CODLDP + " / " + (cAliasBD6)->BD6_CODPEG + " / " + (cAliasBD6)->BD6_NUMERO + space(3)
		       cMsg += "Usuario: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
		       aadd(aLog,cMsg)
	       	   (cAliasBD6)->(DbSkip())
	       	   Loop
		   Endif    
	   Endif
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Posiciona Versao do Contrato...						                 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If cTipFat <> "F"
		   If ! BQB->(DBSeek(xFilial("BQB")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
		       cMsg := "Versao do Contrato (BQB) nao cadastrado    " + space(3)
		       cMsg += "Local/Peg/Numero: " + (cAliasBD6)->BD6_CODLDP + " / " + (cAliasBD6)->BD6_CODPEG + " / " + (cAliasBD6)->BD6_NUMERO + space(3)
		       cMsg += "Usuario: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
		       aadd(aLog,cMsg)
	       	   (cAliasBD6)->(DbSkip())
	       	   Loop
		   Endif
	   Endif
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Posiciona Cliente...													 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   Do Case
	   	   Case BA3->BA3_COBNIV == "1"
		       cCodCli := BA3->BA3_CODCLI
		       cLoja   := BA3->BA3_LOJA
	   	   Case BQC->BQC_COBNIV == "1" .and. BA3->BA3_TIPOUS <> "1"
		       cCodCli := BQC->BQC_CODCLI
		       cLoja   := BQC->BQC_LOJA
	   	   Case BT5->BT5_COBNIV == "1" .and. BA3->BA3_TIPOUS <> "1"
		       cCodCli := BT5->BT5_CODCLI
		       cLoja   := BT5->BT5_LOJA
		   Otherwise    
		       cCodCli := BG9->BG9_CODCLI
		       cLoja   := BG9->BG9_LOJA
	   EndCase
	       
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Pocisiona SA1...      					                             ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ! SA1->(DbSeek(xFilial("SA1")+cCodCli+cLoja))
	       cMsg := "Cliente (SA1) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + (cAliasBD6)->BD6_CODLDP + " / " + (cAliasBD6)->BD6_CODPEG + " / " + (cAliasBD6)->BD6_NUMERO + space(3)
	       cMsg += "Usuario: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
	       aadd(aLog,cMsg)
	       (cAliasBD6)->(DBSkip())
	       Loop
	   Endif    
	   
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Alimenta dados do usuario principal...                                ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   Do Case
	       Case cTipFat == "F"
	       	   cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_MATRIC + Space(16)
			   cUsrPri := substr(BA1->BA1_NOMUSR,1,38)
			   cCPF    := BA1->BA1_CPFUSR
	       Case cTipFat == "J"	   
	       	   cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP + "." + BA1->BA1_SUBCON
			   cUsrPri := substr(BG9->BG9_DESCRI,1,38)
			   cCPF    := SA1->A1_CGC
	       Otherwise
	           cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP + Space(10)
			   cUsrPri := substr(BA0->BA0_NOMINT,1,38)
			   cCPF    := BA0->BA0_CGC
	   EndCase
	
	   If cTipFat == "F" .and. BA1->BA1_TIPREG <> GETMV("MV_PLCDTGP")
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Posiciona no Usuario Titular							                 ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If ! BA1->(DBSeek(xFilial("BA1")+(cAliasBD6)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+GETMV("MV_PLCDTGP"))))
		       cMsg := "Usuario (BA1) nao cadastrado            " + space(3)
		       cMsg += "Local/Peg/Numero: " + (cAliasBD6)->BD6_CODLDP + " / " + (cAliasBD6)->BD6_CODPEG + " / " + (cAliasBD6)->BD6_NUMERO + space(3)
		       cMsg += "Usuario: " + (cAliasBD6)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+GETMV("MV_PLCDTGP"))
		       aadd(aLog,cMsg)
		       (cAliasBD6)->(DBSkip())
		       Loop
		   Endif
		   
		   cUsrPri := substr(BA1->BA1_NOMUSR,1,38)
	       cCPF    := BA1->BA1_CPFUSR
	       
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Reposiciona o Usuario...	 							                 ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   BA1->(DBSeek(xFilial("BA1")+(cAliasBD6)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))
		   
	   Endif
	   
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Verifica termino do contrato...                                       ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If cTipFat $ "F#J"
		   dTerCon := VerifBloq(BA1->(BA1_CODINT + BA1_CODEMP + BA1_MATRIC),GETMV("MV_PLCDTGP"),mv_par02)
	   Else
		   dTerCon := BQB->BQB_DATFIN
	   Endif
	   
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acumula valores da Guia...                                            ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   cChave := (cAliasBD6)->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
	
	   While ((cAliasBD6)->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO))==cChave .and. ! (cAliasBD6)->(Eof())
	
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Se nao encontrar a RDA, nao imprime o evento                       ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If  ! BAU->(DBSeek(xFilial("BAU")+(cAliasBD6)->BD6_CODRDA))
		       cMsg := "RDA nao cadastrada                      " + space(3)
		       cMsg += "Local/Peg/Numero: " + (cAliasBD6)->BD6_CODLDP + " / " + (cAliasBD6)->BD6_CODPEG + " / " + (cAliasBD6)->BD6_NUMERO + space(3)
		       cMsg += "RDA: " + (cAliasBD6)->BD6_CODRDA
		       aadd(aLog,cMsg)
		       (cAliasBD6)->(DBSkip())
		       Loop
		   Endif
		  
	       If  BAU->BAU_RECPRO == "1" //Rede Propria
	           nTotProEmit := nTotProEmit + (cAliasBD6)->BD6_VLRPAG +(cAliasBD6)->BD7_VLRPAG
	       Else
	           nTotCreEmit := nTotCreEmit + (cAliasBD6)->BD6_VLRPAG +(cAliasBD6)->BD7_VLRPAG
	       Endif	   
	       
	       dDatPag := (cAliasBD6)->BD7_DTGRCP
		   nValor += (cAliasBD6)->BD6_VLRPAG + (cAliasBD6)->BD7_VLRPAG
			   
	       (cAliasBD6)->(DBSkip())
	   Enddo
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Verifica se imprime livro                                             ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   		oLivro2:Init()     
			oReport:IncMeter()
			oLivro2:PrintLine()
	    	nSeq++
	       	nTotTotEmit := nTotTotEmit + nValor
	Enddo 
	

		oReport:Section(1):Finish()
		oReport:SkipLine()
		
		oRedePropria:Init()  
		oRedePropria:Cell("NUMEVEN"):Hide()
		oRedePropria:Cell("CONTRATO"):Hide()
		oRedePropria:Cell("NATUREZA"):Hide()
		oRedePropria:Cell("COB"):Hide()
		oRedePropria:Cell("CONHEC"):Hide()
		oRedePropria:Cell("PAGAMEN"):Hide()
		oRedePropria:Cell("NOMEPR"):Hide()
		oRedePropria:Cell("CNPJPR"):Hide() 
		oRedePropria:Cell("USUEVEN"):Hide()
		oRedePropria:Cell("EVENTO"):Hide()
		oRedePropria:Cell("VENCCONTR"):Hide()
		oRedePropria:PrintLine()
		oRedePropria:Finish()

		
		oTerceiros:Init()  
		oTerceiros:Cell("NUMEVEN"):Hide()
		oTerceiros:Cell("CONTRATO"):Hide()
		oTerceiros:Cell("NATUREZA"):Hide()
		oTerceiros:Cell("COB"):Hide()
		oTerceiros:Cell("CONHEC"):Hide()
		oTerceiros:Cell("PAGAMEN"):Hide()
		oTerceiros:Cell("NOMEPR"):Hide()
		oTerceiros:Cell("CNPJPR"):Hide() 
		oTerceiros:Cell("USUEVEN"):Hide()
		oTerceiros:Cell("EVENTO"):Hide()
		oTerceiros:Cell("VENCCONTR"):Hide()
		oTerceiros:PrintLine()
		oTerceiros:Finish()
		
		oTotalGeral:Init()  
		oTotalGeral:Cell("NUMEVEN"):Hide()
		oTotalGeral:Cell("CONTRATO"):Hide()
		oTotalGeral:Cell("NATUREZA"):Hide()
		oTotalGeral:Cell("COB"):Hide()
		oTotalGeral:Cell("CONHEC"):Hide()
		oTotalGeral:Cell("PAGAMEN"):Hide()
		oTotalGeral:Cell("NOMEPR"):Hide()
		oTotalGeral:Cell("CNPJPR"):Hide() 
		oTotalGeral:Cell("USUEVEN"):Hide()
		oTotalGeral:Cell("EVENTO"):Hide()
		oTotalGeral:Cell("VENCCONTR"):Hide()
		oTotalGeral:PrintLine()
		oTotalGeral:Finish()
		oReport:ThinLine()
		         
 		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime Legenda...					                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  
		oReport:PrintText(" ")
		oReport:PrintText(STR0029)       
		oReport:PrintText(STR0030) 
		oReport:PrintText(STR0031)       
		oReport:PrintText(STR0032) 
		oReport:PrintText(STR0033)       
		oReport:PrintText(STR0034) 
		oReport:PrintText(STR0035)       
		oReport:PrintText(STR0036) 
		oReport:PrintText(STR0037)       
		oReport:PrintText(STR0038)  
		oReport:PrintText(STR0039)       
		oReport:PrintText("                                                  ")    
		oReport:PrintText("                                                  ")    
	
		oReport:EndPage()
	
	If  lLivro
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime termo de encerramento...	                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !File("EncLvr.ini")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Mensagem quando nao encontra o arquivo                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cMsg := "Arquivo EncLvr.ini nao foi encontrado favor cria-lo " + chr(13)
			cMsg += "no diretorio  " + cSigaadv + chr(13)										
			cMsg += "de acordo com o padrao da ANS " + chr(13)
			cMsg += "Obs.: Nao sera impresso o termo de encerramento do Livro " + chr(13)		
			msgalert(cMsg,"EncLvr.ini nao encontrado")
			lLivro := .F.
		Else
		 	nPagina := oReport:Page() +1   
	 		
			oReport:SetTitle(STR0024 +cNroLvr) 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Criar arquivo trabalho...                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aStru := {}
			aAdd(aStru,{"TipReg" ,"C",003,0})
			aAdd(aStru,{"ConReg" ,"C",500,0})
			cTrb := CriaTrab(aStru,.T.)
			dbUseArea(.T.,,cTrb,"cTrb",.T.,.F.)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualizar arquivo trabalho                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("cTrb")
			Append From EncLvr.ini SDF
			
			cTrb->(dbGoTop())
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta vetor                                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aFicha  := {}  
			oEncerramento:PageBreak (.T.)
		 	
			While ! cTrb->(eof())
				If cTrb->TipReg <> "999"
					aadd(aFicha ,cTrb->ConReg)
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Acessa proximo registro                                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cTrb->(dbSkip())
			End
			cTrb->(dbCloseArea())
			
			oEncerramento:Init()
			For nTmp:=5 to len(aFicha)
				cTipo =	'01'		
				cTmp := aFicha[nTmp]
				cTexto := &cTmp     
				oEncerramento:PrintLine()
			Next        
	    Endif
	Else
		oEncerramento:Hide()
	Endif
	oEncerramento:Init()
	oEncerramento:PrintLine()
	oEncerramento:Finish() 
	 
	oReport:EndPage()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime log de erros...                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  lLog .and. len(aLog) > 0  
	
		aStru := {}
		aAdd(aStru,{"TipReg" ,"C",003,0})
		aAdd(aStru,{"DESC" ,"C",500,0})
		cTrb := CriaTrab(aStru,.T.)
		dbUseArea(.T.,__LocalDriver,cTrb,"TRB")
		
		For nTmp:=1 to len(aLog)
			RECLOCK("TRB",.T.)
		   		TRB->DESC	:=	aLog[nTmp]
			TRB->(MsUnlock())
		Next 
		
		oOcorrencias:SetMeter(("TRB")->(LastRec()))
		dbSelectArea("TRB") 
		
		TRB->(dbGoTop())
		
		oOcorrencias:PageBreak (.T.)
		 	
		While ! TRB->(eof())
		 	cLog :=  TRB->DESC
			oOcorrencias:Init()
			oOcorrencias:PrintLine()
			
			TRB->(dbSkip())
		End
		
		TRB->(dbCloseArea())
		
		oOcorrencias:Finish()  
	Else
		oOcorrencias:Hide()
	EndIf
	
Endif	
Return 
  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Abertura  ºAutor  ³TOTVS               º Data ³ 11/09/2012  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       |PLSR404                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Abertura(oReport)
Local nTmp

	aStru := {}
	aAdd(aStru,{"TipReg" ,"C",003,0})
	aAdd(aStru,{"ConReg" ,"C",500,0})
	cTrb := CriaTrab(aStru,.T.)
	dbUseArea(.T.,,cTrb,"cTrb",.T.,.F.)  
	nPagina := oReport:Page()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizar arquivo trabalho                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("cTrb")
	Append From AbrLvr.ini SDF
	
	cTrb->(dbGoTop())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta vetor                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aFicha  := {}
	
	While ! cTrb->(eof())
		If cTrb->TipReg <> "999"
			aadd(aFicha ,cTrb->ConReg)
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Acessa proximo registro                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTrb->(dbSkip())
	End
	
	cTrb->(dbCloseArea())
	
	For nTmp:=4 to len(aFicha)
		cTmp := aFicha[nTmp]  
		oReport:PrintText("" + &cTmp + "")
	Next
	oReport:PrintText(" ")
	oReport:PrintText(" ")
	oReport:PrintText(" ")  

Return()
              
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³TOTVS               º Data ³  11/09/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta grupo de perguntas                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       |PLSR404                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSX1()    

Local aHelpP  := {}
Local aHelpE  := {}
Local aHelpS  := {}   
Local cPerg	  := "PLR404"

// mv_par01
Aadd( aHelpP, "Informe a data inicial para o         " )
Aadd( aHelpP, "processamento.                        " )
Aadd( aHelpP, "                                        " )
Aadd( aHelpE, "Informe a data inicial para o         " )
Aadd( aHelpE, "processamento.                        " )
Aadd( aHelpE, "                                        " )
Aadd( aHelpS, "Informe a data inicial para o         " )
Aadd( aHelpS, "processamento.                        " )
Aadd( aHelpS, "                                        " )
PutSX1(cPerg,"01","Data De ?","Data De ?","Data De ?","mv_ch1","D",8,0,0,"G"," "," "," "," ","mv_par01"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 

aHelpP  := {}
aHelpE  := {}
aHelpS  := {}  

// mv_par02
Aadd( aHelpP, "Informe a data final para o         " )
Aadd( aHelpP, "processamento.                        " )
Aadd( aHelpP, "                                        " )
Aadd( aHelpE, "Informe a data final para o         " )
Aadd( aHelpE, "processamento.                        " )
Aadd( aHelpE, "                                        " )
Aadd( aHelpS, "Informe a data final para o         " )
Aadd( aHelpS, "processamento.                        " )
Aadd( aHelpS, "                                        " )
PutSX1(cPerg,"02","Data Ate ?","Data Ate ?","Data Ate ?","mv_ch2","D",8,0,0,"G"," "," "," "," ","mv_par02"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 

aHelpP  := {}
aHelpE  := {}
aHelpS  := {}  

// mv_par03
Aadd( aHelpP, "Informe a Operadora para o         " )
Aadd( aHelpP, "processamento.                   " )
Aadd( aHelpP, "                                   " )
Aadd( aHelpE, "Informe a Operadora para o         " )
Aadd( aHelpE, "processamento.                   " )
Aadd( aHelpE, "                                   " )
Aadd( aHelpS, "Informe a Operadora para o         " )
Aadd( aHelpS, "processamento.                   " )
Aadd( aHelpS, "                                   " )
PutSX1(cPerg,"03","Operadora ?","Operadora ?","Operadora ?","mv_ch3","C",4,0,0,"G"," "," "," "," ","mv_par03"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 


aHelpP  := {}
aHelpE  := {}
aHelpS  := {}  

// mv_par04
Aadd( aHelpP, "Informe o Grupo Empr. inicial para o   " )
Aadd( aHelpP, "processamento.                       " )
Aadd( aHelpP, "                                       " )
Aadd( aHelpE, "Informe o Grupo Empr. inicial para o   " )
Aadd( aHelpE, "processamento.                       " )
Aadd( aHelpE, "                                       " )
Aadd( aHelpS, "Informe o Grupo Empr. inicial para o   " )
Aadd( aHelpS, "processamento.                       " )
Aadd( aHelpS, "                                       " )
PutSX1(cPerg,"04","Grupo Empr. De ?","Grupo Empr. De ?","Grupo Empr. De ?","mv_ch4","C",4,0,0,"G"," "," "," "," ","mv_par04"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 

aHelpP  := {}
aHelpE  := {}
aHelpS  := {}  

// mv_par05
Aadd( aHelpP, "Informe o Grupo Empr. final para o   " )
Aadd( aHelpP, "processamento.                       " )
Aadd( aHelpP, "                                       " )
Aadd( aHelpE, "Informe o Grupo Empr. final para o   " )
Aadd( aHelpE, "processamento.                       " )
Aadd( aHelpE, "                                       " )
Aadd( aHelpS, "Informe o Grupo Empr. final para o     " )
Aadd( aHelpS, "processamento.                       " )
Aadd( aHelpS, "                                       " )
PutSX1(cPerg,"05","Grupo Empr. Ate ?","Grupo Empr. Ate ?","Grupo Empr. Ate ?","mv_ch5","C",4,0,0,"G"," "," "," "," ","mv_par05"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 


aHelpP  := {}
aHelpE  := {}
aHelpS  := {}  

// mv_par06
Aadd( aHelpP, "Informe o tipo de Informacao que " )
Aadd( aHelpP, "sera processada.                " )
Aadd( aHelpP, "                                 " ) 
Aadd( aHelpE, "Informe o tipo de Informacao que " )
Aadd( aHelpE, "sera processada       .          " )
Aadd( aHelpE, "                                 " )
Aadd( aHelpS, "Informe o tipo de Informacao que " )
Aadd( aHelpS, "sera processada       .          " )
Aadd( aHelpS, "                                 " )
PutSX1(cPerg,"06","Imprime ?","Imprime ?","Imprime ?","mv_ch6","N",1,0,3,"C"," "," "," "," ","mv_par06","Livro","Livro","Livro","Ocorrencias","Ocorrencias","Ocorrencias","Ambos","Ambos","Ambos"," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 

Return()

