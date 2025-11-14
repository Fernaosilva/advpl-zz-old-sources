#INCLUDE "PLSR443.CH"
#INCLUDE "PROTHEUS.CH"         

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³FUNCAO    ³ PLSR443  ³ Autor ³ Sueli C. Santos       ³ Data ³ 19/09/2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Registro de Contratos e Contraprestacoes Emitidas/Recebidas  ³±±
±±³          ³	/Canceladas                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPLS                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
FUNCTION PLSR443()

Local oReport

	If FindFunction("TRepInUse") .And. TRepInUse()
		oReport := ReportDef()
		oReport:PrintDialog()  
	Else
		MsgAlert(STR0044)
	EndIf
	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄ-ÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄ--ÄÄÄÄÄ¿±±±
±±³Funcao    ³ReportDef ³ Autor ³Sueli C. Santos      ³ Data ³ 19/09/2008 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ-ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄ--ÄÄÄ´±±±
±±³Descricao ³ Livro 03 ANS - Registros de Comissoes dos Vendedores     ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSR443()                                                  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ SIGAPLS                                                    ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function ReportDef()

Local oReport
Local oLivro3, oNatureza, oEncerramento,oOcorrencias,oTotalGeral
Local oTotal1,oTotal2,oTotal3,oTotal4
Local oBreak

oReport := TReport():New("PLSR443",STR0001,"PLR443",{|oReport| ReportPrint(oReport,oLivro3,oTotal1,oTotal2,oTotal3)},STR0002) 
oReport:SetTotalInLine(.F.)
oReport:SetLandscape()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria novo SX1...						                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()
Pergunte(oReport:uParam,.F.)

oLivro3 := TRSection():New(oReport,STR0002,{"TRB"},{STR0005},/*Campos do SX3*/,/*Campos do SIX*/) 
TRCell():New(oLivro3,"SEQ"      ,     ,STR0004,"@E 9999"			         ,04					      ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivro3,"CONTRATO" ,"BA1",STR0006,"@R XXXXXXXXXXXXXXXXXXXXXX"  ,23                      ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Zona Franca"
TRCell():New(oLivro3,"EMISSAO"  ,"BXQ",STR0009,/*Picture*/				 ,10	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Emissao"
TRCell():New(oLivro3,"PAGAMENTO","BD5",STR0013,/*Picture*/				     ,10                	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Pagamento"
TRCell():New(oLivro3,"CANCELA"  ,"SE2",STR0045,/*Picture*/				     ,10                	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Cancelamento"
TRCell():New(oLivro3,"NATUREZA" ,"BI3",STR0007,/*Picture*/				     ,1                  	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivro3,"COB" 	    ,"BI3",STR0008,/*Picture*/	                 ,3                       ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivro3,"NOMEAG"   ,"BA1",STR0011,/*Picture*/				     ,35	                  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oLivro3,"CNPJCGC"  ,"BA1",STR0012,/*Picture*/				     ,20	                  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oLivro3,"VLBASE"   ,"BD5",STR0016,"@E 999,999,999.99"			 ,14 	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Serie"
TRCell():New(oLivro3,"VLCOMIS"  ,"BD5",STR0017,"@E 999,999,999.99"			 ,14 	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Serie"
oReport:Section(1):Cell("VLBASE"):SetHeaderAlign("RIGHT") 
oReport:Section(1):Cell("VLCOMIS"):SetHeaderAlign("RIGHT")     

oEmitidos := TRSection():New(oReport,STR0002,{"TRB"},{STR0005},/*Campos do SX3*/,/*Campos do SIX*/) 
TRCell():New(oEmitidos,"SEQ"      ,     ,STR0023,"@E 9999"			         ,04					      ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oEmitidos,"CONTRATO" ,"BA1"," ","@R XXXXXXXXXXXXXXXXXXXXXX"  ,23                      ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Zona Franca"
TRCell():New(oEmitidos,"EMISSAO"  ,"BXQ"," ",/*Picture*/				 ,10	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oEmitidos,"PAGAMENTO","BD5"," ",/*Picture*/				     ,10                	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oEmitidos,"CANCELA"  ,"SE2"," ",/*Picture*/				     ,10                	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Cancelamento"
TRCell():New(oEmitidos,"NATUREZA" ,"BI3"," ",/*Picture*/				     ,1                  	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oEmitidos,"COB" 	   ,"BI3" ," ",/*Picture*/	                 ,3                       ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oEmitidos,"NOMEAG"   ,"BA1"," ",/*Picture*/				     ,35	                  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oEmitidos,"CNPJCGC"  ,"BA1"," ",/*Picture*/				     ,20	                  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oEmitidos,"VLBASE"   ,"BD5"," ","@E 999,999,999.99"			 ,14 	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Serie"
TRCell():New(oEmitidos,"VLCOMIS"  ,"BD5"," ","@E 999,999,999.99"			 ,14 	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Serie"

oPagos := TRSection():New(oReport,STR0002,{"TRB"},{STR0005},/*Campos do SX3*/,/*Campos do SIX*/) 
TRCell():New(oPagos,"SEQ"      ,     ,STR0025,"@E 9999"			         ,04					      ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPagos,"CONTRATO" ,"BA1"," ","@R XXXXXXXXXXXXXXXXXXXXXX"  ,23                      ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Zona Franca"
TRCell():New(oPagos,"EMISSAO"  ,"BXQ"," ",/*Picture*/				 ,10	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPagos,"PAGAMENTO","BD5"," ",/*Picture*/				     ,10                	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oPagos,"CANCELA"  ,"SE2"," ",/*Picture*/				     ,10                	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Cancelamento"
TRCell():New(oPagos,"NATUREZA" ,"BI3"," ",/*Picture*/				     ,1                  	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPagos,"COB" 	     ,"BI3" ," ",/*Picture*/	                 ,3                       ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPagos,"NOMEAG"   ,"BA1"," ",/*Picture*/				     ,38	                  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oPagos,"CNPJCGC"  ,"BA1"," ",/*Picture*/				     ,20	                  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oPagos,"VLBASE"   ,"BD5"," ","@E 999,999,999.99"			 ,14 	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Serie"
TRCell():New(oPagos,"VLCOMIS"  ,"BD5"," ","@E 999,999,999.99"			 ,14 	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Serie"

oCancelados := TRSection():New(oReport,STR0002,{"TRB"},{STR0005},/*Campos do SX3*/,/*Campos do SIX*/) 
TRCell():New(oCancelados,"SEQ"      ,     ,STR0026,"@E 9999"			         ,04					      ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCancelados,"CONTRATO" ,"BA1"," ","@R XXXXXXXXXXXXXXXXXXXXXX"  ,23                      ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Zona Franca"
TRCell():New(oCancelados,"EMISSAO"  ,"BXQ"," ",/*Picture*/				 ,10	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCancelados,"PAGAMENTO","BD5"," ",/*Picture*/				     ,10                	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oCancelados,"CANCELA"  ,"SE2"," ",/*Picture*/				     ,10                	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Cancelamento"
TRCell():New(oCancelados,"NATUREZA" ,"BI3"," ",/*Picture*/				     ,1                  	  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCancelados,"COB" 	     ,"BI3" ," ",/*Picture*/	                 ,3                       ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCancelados,"NOMEAG"   ,"BA1"," ",/*Picture*/				     ,33	                  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oCancelados,"CNPJCGC"  ,"BA1"," ",/*Picture*/				     ,20	                  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
TRCell():New(oCancelados,"VLBASE"   ,"BD5"," ","@E 999,999,999.99"			 ,14 	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Serie"
TRCell():New(oCancelados,"VLCOMIS"  ,"BD5"," ","@E 999,999,999.99"			 ,14 	  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Serie"

oEncerramento := TRSection():New(oReport,,{"TRB"},,/*Campos do SX3*/,/*Campos do SIX*/)   
TRCell():New(oEncerramento,"CONREG" ,"TRB"," ", ,500 ,/*lPixel*/,/*{|| code-block de impressao }*/)                                                  

oOcorrencias:= TRSection():New(oReport,,{"TRB"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
TRCell():New(oOcorrencias,"DESC" ,"TRB"	,STR0040,/*Picture*/,500,/*lPixel*/,/*{||  }*/)

Return(oReport)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄ--ÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³Sueli C. Santos      ³ Data ³19/09/2008 ³±±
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
Static Function ReportPrint(oReport,oLivro3,oTotal1,oTotal2,oTotal3,oTotal4)

Local oBreak, oBreak1  
Local oEmitidos		:= oReport:Section(2)
Local oPagos		:= oReport:Section(3)
Local oCancelados	:= oReport:Section(4)
Local oEncerramento	:= oReport:Section(5)
Local oOcorrencias	:= oReport:Section(6)  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nQtdLin  := 66
Local nSeq     := 1
Local cNumCon
Local dEmissao
Local dDtaBai
Local dDtaCan
Local cUsrPri
Local cCPF
Local cNaturez
Local cCobert
Local cTipBai

Local nVlrBas  := 0
Local nVlrCom  := 0
Local cChave  := ""   
Local cCodCli := ""
Local cLoja   := ""   
Local cTipFat := ""
Local cNroLvr     	:= "0003"
Local nTmp
Local aVlrTot := array(6)
LOCAL li          
Local cTexto
Local nVlrEmitB  :=0
Local nVlrEmitC  :=0
Local nVlrPagoB  :=0
Local nVlrPagoC  :=0 
Local dDatDe	:= fCalcDat(MV_PAR01,MV_PAR02,1) 
Local dDatAte	:= fCalcDat(MV_PAR01,MV_PAR02,2)

For Li:=1 to 6
	aVlrTot[Li] := 0
Next

Li := 01


Private cDesc1          := "Registros de Comissoes de Vendedores"
Private cSigaadv 		:= Upper(AllTrim(GetPvProfString( GetEnvServer(), "StartPath", "", GetADV97() ))) 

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


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa vetor com log de ocorrencias                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aLog := {}    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona indices                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BXQ->(DbSetOrder(1)) // Valor de Comissao cfe Programacao
SE2->(DbSetOrder(1)) // Contas a Pagar
SA3->(DBSetOrder(1)) // Vendedores
BA1->(DBSetOrder(2)) // Usuario
BA3->(DBSetOrder(1)) // Familia do Usuario
BQC->(DBSetOrder(1)) // Sub-Contrato
BT5->(DBSetOrder(1)) // Contrato
BG9->(DBSetOrder(1)) // Grupo/Empresa
SA1->(DBSetOrder(1)) // Cliente
BI3->(DbSetOrder(1)) // Produto Saude
BA0->(DbSetOrder(1)) // Operadora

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

cAliasBXQ := GetNextAlias() 
	cOrder := "%BXQ_CODINT, BXQ_CODEMP, BXQ_MATRIC, BXQ_TIPREG, BXQ_CODVEN, BXQ_E2PREF, BXQ_E2NUM, BXQ_E2PARC, BXQ_E2TIPO, BXQ_E2FORN, BXQ_E2LOJA %" 	

BeginSql Alias cAliasBXQ
		
	SELECT DISTINCT BXQ_ANO, BXQ_MES, BXQ_CODVEN, BXQ_PREFIX, BXQ_NUM, BXQ_PARC, BXQ_CODINT, 
	BXQ_CODEMP, BXQ_MATRIC, BXQ_TIPREG, BXQ_DIGITO, BXQ_PAGCOM, BXQ_E2PREF, BXQ_E2NUM, BXQ_E2PARC, 
	BXQ_E2TIPO, BXQ_E2FORN, BXQ_E2LOJA 
	FROM %table:BXQ% BXQ ,%table:SE2% SE2  
	
	WHERE BXQ_FILIAL = %xFilial:BXQ% 
		AND	E2_FILIAL = %xFilial:SE2%
		AND BXQ_CODINT =  %Exp:mv_par03% 
	   	AND BXQ_CODEMP >= %Exp:mv_par04%
	  	AND BXQ_CODEMP <= %Exp:mv_par05%    
	  	AND ((BXQ_DATA >= %Exp:dtos(dDatDe)% AND BXQ_DATA <= %Exp:dtos(dDatAte)% ) 
	  	OR  (E2_BAIXA >= %Exp:dtos(dDatDe)% AND E2_BAIXA <= %Exp:dtos(dDatAte)% ))   
	  	AND (((BXQ_E2PREF = '   ' AND BXQ_E2NUM ='      ')
	  	AND (BXQ_E2PARC = ' ' AND BXQ_E2TIPO ='   ')
	  	AND (BXQ_E2FORN = '      ' AND BXQ_E2LOJA ='  '))
	  	OR  (( E2_PREFIXO = BXQ_E2PREF AND E2_NUM  = BXQ_E2NUM  )
	  	AND ( E2_PARCELA = BXQ_E2PARC AND E2_TIPO = BXQ_E2TIPO )
	  	AND ( E2_FORNECE = BXQ_E2FORN AND E2_LOJA = BXQ_E2LOJA )))
		AND BXQ.%NotDel%    
		AND SE2.%NotDel% 

   ORDER BY %Exp:cOrder%

EndSql 
cDebug := GetLastQuery()[2]		//Para debugar a query

oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)

If lLivro 
	If oReport:Page() =1
		oReport:SetTitle(STR0024 + cNroLvr)  
	EndIf
EndIf   

oReport:OnPageBreak({|| oReport:SetTitle(STR0001),.T.} )	   		

oLivro3:Cell("SEQ")     :SetBlock({|| nSeq }) 
oLivro3:Cell("CONTRATO"):SetBlock({|| cNumCon })
oLivro3:Cell("EMISSAO") :SetBlock({|| dEmissao })
oLivro3:Cell("PAGAMENTO") :SetBlock({|| dDtaBai})
oLivro3:Cell("CANCELA") :SetBlock({|| dDtaCan})
oLivro3:Cell("NATUREZA"):SetBlock({|| cNaturez })
oLivro3:Cell("COB")     :SetBlock({|| cCobert })
oLivro3:Cell("NOMEAG")  :SetBlock({|| cUsrPri })
oLivro3:Cell("CNPJCGC") :SetBlock({|| cCPF })
oLivro3:Cell("VLBASE")  :SetBlock({|| nVlrBas })
oLivro3:Cell("VLCOMIS") :SetBlock({|| nVlrCom })
 
oEmitidos:Cell("SEQ")     :SetBlock({|| nSeq }) 
oEmitidos:Cell("CONTRATO"):SetBlock({|| cNumCon })
oEmitidos:Cell("EMISSAO") :SetBlock({|| dEmissao })
oEmitidos:Cell("PAGAMENTO") :SetBlock({|| dDtaBai})
oEmitidos:Cell("CANCELA") :SetBlock({|| dDtaCan})
oEmitidos:Cell("NATUREZA"):SetBlock({|| cNaturez })
oEmitidos:Cell("COB")     :SetBlock({|| cCobert })
oEmitidos:Cell("NOMEAG")  :SetBlock({|| cUsrPri })
oEmitidos:Cell("CNPJCGC") :SetBlock({|| cCPF })
oEmitidos:Cell("VLBASE")  :SetBlock({|| aVlrTot[1] })
oEmitidos:Cell("VLCOMIS") :SetBlock({|| aVlrTot[2] })

oPagos:Cell("SEQ")     :SetBlock({|| nSeq }) 
oPagos:Cell("CONTRATO"):SetBlock({|| cNumCon })
oPagos:Cell("EMISSAO") :SetBlock({|| dEmissao })
oPagos:Cell("PAGAMENTO") :SetBlock({|| dDtaBai})
oPagos:Cell("CANCELA") :SetBlock({|| dDtaCan})
oPagos:Cell("NATUREZA"):SetBlock({|| cNaturez })
oPagos:Cell("COB")     :SetBlock({|| cCobert })
oPagos:Cell("NOMEAG")  :SetBlock({|| cUsrPri })
oPagos:Cell("CNPJCGC") :SetBlock({|| cCPF })
oPagos:Cell("VLBASE")  :SetBlock({|| aVlrTot[3]})
oPagos:Cell("VLCOMIS") :SetBlock({|| aVlrTot[4]})

oCancelados:Cell("SEQ")     :SetBlock({|| nSeq }) 
oCancelados:Cell("CONTRATO"):SetBlock({|| cNumCon })
oCancelados:Cell("EMISSAO") :SetBlock({|| dEmissao })
oCancelados:Cell("PAGAMENTO") :SetBlock({|| dDtaBai})
oCancelados:Cell("CANCELA") :SetBlock({|| dDtaCan})
oCancelados:Cell("NATUREZA"):SetBlock({|| cNaturez })
oCancelados:Cell("COB")     :SetBlock({|| cCobert })
oCancelados:Cell("NOMEAG")  :SetBlock({|| cUsrPri })
oCancelados:Cell("CNPJCGC") :SetBlock({|| cCPF })
oCancelados:Cell("VLBASE")  :SetBlock({|| aVlrTot[5] })
oCancelados:Cell("VLCOMIS") :SetBlock({|| aVlrTot[6] })

oEncerramento:Cell("CONREG"):SetBlock({||cTexto })  
oOcorrencias:Cell("DESC")   :SetBlock({||cLog }) 

oReport:SetMeter((cAliasBXQ)->(LastRec()))
dbSelectArea(cAliasBXQ) 
oReport:Section(1):Init()
oReport:PrintText("")       
oReport:SkipLine() 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime termo de abertura...		                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(cAliasBXQ)->(Eof())
	If lLivro
		If !File("AbrLvr.ini")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Mensagem quando nao encontra o arquivo                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cMsg := "Arquivo AbrLvr.ini nao foi encontrado favor cria-lo " + chr(13)
			cMsg += "no diretorio  " + cSigaadv + chr(13)								
			cMsg += "Obs.: Nao sera impresso o termo de abertura e encerramento do Livro " + chr(13)		
			msgalert(cMsg,"AbrLvr.ini nao encontrado")
			lLivro := .F.
		Else
			Abertura(oReport)
		Endif	
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa as Comissoes		                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !oReport:Cancel() .And. !(cAliasBXQ)->(Eof())
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Verifica se foi cancelada a impressao                                 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If oReport:Cancel() 
			Exit
		EndIf 
		 
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Posiciona BXQ...			                                             ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ! BXQ->(DBSeek(xFilial("BXQ")+(cAliasBXQ)->(BXQ_ANO+BXQ_MES+BXQ_CODVEN+BXQ_PREFIX+BXQ_NUM+BXQ_PARC+BXQ_CODINT+BXQ_CODEMP+BXQ_MATRIC+BXQ_TIPREG+BXQ_DIGITO+BXQ_PAGCOM),.F.))
	   	  (cAliasBXQ)->(DbSkip())
	   	  Loop
	   Endif
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Posiciona SE2...			                                             ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If !SE2->(DBSeek(xFilial("SE2")+BXQ->(BXQ_E2PREF+BXQ_E2NUM+BXQ_E2PARC+BXQ_E2TIPO+BXQ_E2FORN+BXQ_E2LOJA)))
		   If BXQ->BXQ_MAT <> Space(6)
		   	   cTipBai := "FO" //Folha de Pagamento
	       Else
		       (cAliasBXQ)->(DBSkip())
		       Loop
		   Endif    
	   Else
		   cTipBai := "FI" //Financeiro
	   Endif                                        
	   
	   
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa SA3-Vendedores                                                 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If  SA3->(DBSeek(xFilial("SA3")+BXQ->BXQ_CODVEN))
	       cUsrPri  := SA3->A3_NOME  
		   cUsrPri  := alltrim(cUsrPri) + space(47 - len(alltrim(cUsrPri)))
	       cCPF     := SA3->A3_CGC   
	   Else
	       cMsg := "Vendedor (SA3) nao cadastrado            " + space(3)
	       cMsg += "Titulo Pxf/Num/P: " + BXQ->(BXQ_PREFIX+BXQ_NUM+BXQ_PARC) + space(3)
	       cMsg += "Codigo do Vendedor: " + BXQ->BXQ_CODVEN
	       aadd(aLog,cMsg)
	       (cAliasBXQ)->(DBSkip())
	       Loop
	   Endif
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Se nao encontrar o usuario, nao imprimo a comissao                    ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If  ! BA1->(DBSeek(xFilial("BA1")+BXQ->(BXQ_CODINT+BXQ_CODEMP+BXQ_MATRIC+BXQ_TIPREG)))
	       cMsg := "Usuario (BA1) nao cadastrado    " + space(3)
	       cMsg += "Titulo Pxf/Num/P: " + BXQ->(BXQ_PREFIX+BXQ_NUM+BXQ_PARC) + space(3)
	       cMsg += "Usuario: " + BXQ->(BXQ_CODINT+BXQ_CODEMP+BXQ_MATRIC+BXQ_TIPREG)
	       aadd(aLog,cMsg)
	       (cAliasBXQ)->(DBSkip())
	       Loop
	   Endif
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Se nao encontrar a familia, nao imprimo a comissao                    ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If  ! BA3->(DBSeek(xFilial("BA3")+BXQ->(BXQ_CODINT+BXQ_CODEMP+BXQ_MATRIC)))
	       cMsg := "Familia (BA3) nao cadastrada    " + space(3)
	       cMsg += "Titulo Pxf/Num/P: " + BXQ->(BXQ_PREFIX+BXQ_NUM+BXQ_PARC) + space(3)
	       cMsg += "Familia: " + BXQ->(BXQ_CODINT+BXQ_CODEMP+BXQ_MATRIC)
	       aadd(aLog,cMsg)
	       (cAliasBXQ)->(DBSkip())
	       Loop
	   Endif
	
	   If BA3->BA3_TIPOUS <> "1"
	   
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Acessa Sub-Contrato...			                                     ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If ! BQC->(DbSeek(xFilial("BQC")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
		       cMsg := "Sub-Contrato (BQC) nao cadastrado    " + space(3)
		       cMsg += "Titulo Pxf/Num/P: " + BXQ->(BXQ_PREFIX+BXQ_NUM+BXQ_PARC) + space(3)
		       cMsg += "Usuario: " + BXQ->(BXQ_CODINT+BXQ_CODEMP+BXQ_MATRIC+BXQ_TIPREG)
		       aadd(aLog,cMsg)
		       (cAliasBXQ)->(DBSkip())
		       Loop
		   Endif    
		
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Acessa Contrato...			                                         ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If ! BT5->(DbSeek(xFilial("BT5")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
		       cMsg := "Contrato (BT5) nao cadastrado    " + space(3)
		       cMsg += "Titulo Pxf/Num/P: " + BXQ->(BXQ_PREFIX+BXQ_NUM+BXQ_PARC) + space(3)
		       cMsg += "Usuario: " + BXQ->(BXQ_CODINT+BXQ_CODEMP+BXQ_MATRIC+BXQ_TIPREG)
		       aadd(aLog,cMsg)
		       (cAliasBXQ)->(DBSkip())
		       Loop
		   Endif    
		   
	   Endif
	   
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa Grupo/Empresa...			                                     ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ! BG9->(DbSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)))
	       cMsg := "Grupo/Empresa (BG9) nao cadastrado    " + space(3)
	       cMsg += "Titulo Pxf/Num/P: " + BXQ->(BXQ_PREFIX+BXQ_NUM+BXQ_PARC) + space(3)
	       cMsg += "Grupo/Empresa: " + BXQ->BXQ_CODEMP
	       aadd(aLog,cMsg)
	       (cAliasBXQ)->(DBSkip())
	       Loop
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
	       cMsg := "Cliente (SA1) nao cadastrado    " + space(3)
	       cMsg += "Titulo Pxf/Num/P: " + BXQ->(BXQ_PREFIX+BXQ_NUM+BXQ_PARC) + space(3)
	       cMsg += "Usuario: " + BXQ->(BXQ_CODINT+BXQ_CODEMP+BXQ_MATRIC+BXQ_TIPREG)
	       aadd(aLog,cMsg)
	       (cAliasBXQ)->(DBSkip())
	       Loop
	   Endif    
	   
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa BI3-Produto Saude - Usuario                                    ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If  BI3->(DbSeek(xFilial("BI3")+BA1->(BA1_CODINT+BA1_CODPLA)))
	       cNaturez := BI3->BI3_TIPCON
	       cCobert  := BI3->BI3_CODSEG
	   Else
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Acessa BI3-Produto Saude - Familia                                    ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If  BI3->(DbSeek(xFilial("BI3")+BA3->(BA3_CODINT+BA3_CODPLA)))
		       cNaturez := BI3->BI3_TIPCON
		       cCobert  := BI3->BI3_CODSEG
		   Else		  
		       cMsg := "Produto (BI3) nao cadastrado            " + space(3)
		       cMsg += "Titulo Pxf/Num/P: " + BXQ->(BXQ_PREFIX+BXQ_NUM+BXQ_PARC) + space(3)
		       cMsg += "Produto: " + BA3->(BA3_CODINT+BA3_CODPLA)
		       aadd(aLog,cMsg)
		       (cAliasBXQ)->(DBSkip())
		       Loop
		   Endif
	   Endif
	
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
	   //³ Alimenta o nro do contrato... 			                             ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   Do Case
	       Case cTipFat == "F"
	       	   cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_MATRIC + Space(16)
	       Case cTipFat == "J"	   
	       	   cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP + "." + BA1->BA1_SUBCON
	       Otherwise
	           cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP + Space(10)
	   EndCase
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Inicializa variaveis                                                  ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   dEmissao := BXQ->BXQ_DATA
	   dDtaCan	:= StoD("        ")

	   If cTipBai == "FO"
		   dDtaBai := BXQ->BXQ_DTGER
	   Else
		   If SE2->E2_BAIXA >= dDatDe .and. SE2->E2_BAIXA <= dDatAte
			   dDtaBai := SE2->E2_BAIXA
		   Else
			   dDtaBai  := stod("        ")
		   Endif	   
	   Endif
	   
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acumula valores qdo existir mais de um registro para o      ³
	   //³ mesmo usuario, mesmo vendedor e mesmo titulo                ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   cChave := (cAliasBXQ)->(BXQ_CODINT+BXQ_CODEMP+BXQ_MATRIC+BXQ_TIPREG+BXQ_CODVEN+BXQ_E2PREF+BXQ_E2NUM+BXQ_E2PARC+BXQ_E2TIPO+BXQ_E2FORN+BXQ_E2LOJA)
	   
	   nVlrBas  := 0
	   nVlrCom  := 0
	
	   Do While ( (cAliasBXQ)->(BXQ_CODINT+BXQ_CODEMP+BXQ_MATRIC+BXQ_TIPREG+BXQ_CODVEN+BXQ_E2PREF+BXQ_E2NUM+BXQ_E2PARC+BXQ_E2TIPO+BXQ_E2FORN+BXQ_E2LOJA) == cChave ) .and. ! (cAliasBXQ)->(eof())
	   
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Posiciona BXQ...			                                             ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If ! BXQ->(DBSeek(xFilial("BXQ")+(cAliasBXQ)->(BXQ_ANO+BXQ_MES+BXQ_CODVEN+BXQ_PREFIX+BXQ_NUM+BXQ_PARC+BXQ_CODINT+BXQ_CODEMP+BXQ_MATRIC+BXQ_TIPREG+BXQ_DIGITO+BXQ_PAGCOM)))
		   	  (cAliasBXQ)->(DbSkip())
		   	  Loop
		   Endif
	
		   nVlrBas  += BXQ->BXQ_BASCOM
		   nVlrCom  += BXQ->BXQ_VLRCOM
			     
	       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	       //³ Acumula valores - Emitido                                         ³
	       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If dtos(BXQ->BXQ_DATA) >= dtos(dDatDe) .and. dtos(BXQ->BXQ_DATA) <= dtos(dDatAte) .AND. Empty(dDtaBai) 
	           aVlrTot[1] += BXQ->BXQ_BASCOM
	           aVlrTot[2] += BXQ->BXQ_VLRCOM  
	
	       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	       //³ Acumula valores - Pago                                            ³
	       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   ElseIf dDtaBai >= dDatDe .and. dDtaBai <= dDatAte .and. !Empty(dDtaBai)
				
				// Cancelados, baixa sem movimento bancário (ex: DACAO)
				If Empty(SE2->E2_BCOPAG)
					aVlrTot[5] += BXQ->BXQ_BASCOM 
					aVlrTot[6] += BXQ->BXQ_VLRCOM	
					dDtaCan	:= dDtaBai				
				// Pagos
				Else  		   
					aVlrTot[3] += BXQ->BXQ_BASCOM 
					aVlrTot[4] += BXQ->BXQ_VLRCOM
					dDtaCan	:= StoD("        ")
				EndIf
	       Endif       
	       
	       (cAliasBXQ)->(DBSkip())
	   Enddo
		   
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Verifica se imprime livro                                             ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   //If  lLivro
			oLivro3:Init()     
			oReport:IncMeter()
			oLivro3:PrintLine()
	       	nSeq++       
	   //Endif
	Enddo
	 

	oReport:Section(1):Finish()
	oReport:SkipLine()
	
	oEmitidos:Init()  
	oEmitidos:Cell("SEQ"):Hide()
	oEmitidos:Cell("CONTRATO"):Hide()
	oEmitidos:Cell("EMISSAO"):Hide()
	oEmitidos:Cell("PAGAMENTO"):Hide()
	oEmitidos:Cell("CANCELA"):Hide()
	oEmitidos:Cell("NATUREZA"):Hide()
	oEmitidos:Cell("COB"):Hide()
	oEmitidos:Cell("NOMEAG"):Hide()
	oEmitidos:Cell("CNPJCGC"):Hide()
	
	oEmitidos:PrintLine()
	oEmitidos:Finish()
	
	oPagos:Init()  
	oPagos:Cell("SEQ"):Hide()
	oPagos:Cell("CONTRATO"):Hide()
	oPagos:Cell("EMISSAO"):Hide()
	oPagos:Cell("PAGAMENTO"):Hide()
	oPagos:Cell("CANCELA"):Hide()
	oPagos:Cell("NATUREZA"):Hide()
	oPagos:Cell("COB"):Hide()
	oPagos:Cell("NOMEAG"):Hide()
	oPagos:Cell("CNPJCGC"):Hide()
	
	oPagos:PrintLine()
	oPagos:Finish()
	
	oCancelados:Init()  
	oCancelados:Cell("SEQ"):Hide()
	oCancelados:Cell("CONTRATO"):Hide()
	oCancelados:Cell("EMISSAO"):Hide()
	oCancelados:Cell("PAGAMENTO"):Hide()
	oCancelados:Cell("CANCELA"):Hide()
	oCancelados:Cell("NATUREZA"):Hide()
	oCancelados:Cell("COB"):Hide()
	oCancelados:Cell("NOMEAG"):Hide()
	oCancelados:Cell("CNPJCGC"):Hide()
	
	oCancelados:PrintLine()
	oCancelados:Finish()
		
	oReport:ThinLine()

	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime totalizadores do livro...                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	            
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
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime termo de encerramento...	                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  lLivro
		If !File("EncLvr.ini")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Mensagem quando nao encontra o arquivo                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cMsg := "Arquivo EncLvr.ini nao foi encontrado favor cria-lo " + chr(13)
			cMsg += "no diretorio  " + cSigaadv + chr(13)										
			cMsg += "Obs.: Nao sera impresso o termo de encerramento do Livro " + chr(13)		
			msgalert(cMsg,"EncLvr.ini nao encontrado")
			lLivro := .F.
		Else
			nPagina := oReport:Page()
	 		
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
	Endif 
	oEncerramento:Init()
	oEncerramento:Finish() 
	 
	oReport:EndPage()                               
	
	oOcorrencias:Cell("DESC")   :SetBlock({||cLog })
	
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
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha arquivo...                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	(cAliasBXQ)->(dbCloseArea())
EndIf
	
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Abertura  ºAutor  ³Sueli C. Santos     º Data ³ 19/09/2008  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       |PLSR443                                                     º±±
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
±±ºPrograma  ³AjustaSX1 ºAutor  ³Sueli C. Santos     º Data ³ 19/09/2008  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta grupo de perguntas                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       |PLSR443                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()

Local aHelpP  := {}
Local aHelpE  := {}
Local aHelpS  := {}   
Local cPerg	  := "PLR443"

SX1->(dbSetOrder(1))
If SX1->(dbSeek(cPerg+Space(Len(SX1->X1_GRUPO)-6)+'01',.F.)) .and. AllTrim(SX1->X1_PERGUNT) # 'Ano?'
	While !SX1->(Eof()) .and. AllTrim(SX1->X1_GRUPO) == cPerg
		RecLock('SX1',.F.)
		SX1->(dbDelete())
		SX1->(msUnlock())
		SX1->(dbSkip())
	EndDo
EndIf

// mv_par01
Aadd( aHelpP, "Informe o ano referência para o       " )
Aadd( aHelpP, "processamento.                        " )
Aadd( aHelpP, "                                      " )
PutSX1(cPerg,"01","Ano?","Ano?","Ano?","mv_ch1","C",4,0,0,"G"," "," "," "," ","mv_par01"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpP,aHelpP) 

aHelpP  := {}
aHelpE  := {}
aHelpS  := {}  
// mv_par02
Aadd( aHelpP, "Informe o trimestre referência para o " )
Aadd( aHelpP, "processamento.                        " )
Aadd( aHelpP, "                                      " )
PutSX1(cPerg,"02","Trimestre?","Trimestre?","Trimestre?","mv_ch2","N",1,0,0,"C"," "," "," "," ","mv_par02","1.o Trimestre"," "," "," ","2.o Trimestre"," "," ","3.o Trimestre"," "," ","4.o Trimestre"," "," "," "," "," ",aHelpP,aHelpP,aHelpP) 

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
Aadd( aHelpP, "Informe o Empresa inicial para o   " )
Aadd( aHelpP, "processamento.                       " )
Aadd( aHelpP, "                                       " )
Aadd( aHelpE, "Informe o Empresa inicial para o   " )
Aadd( aHelpE, "processamento.                       " )
Aadd( aHelpE, "                                       " )
Aadd( aHelpS, "Informe o Empresa inicial para o   " )
Aadd( aHelpS, "processamento.                       " )
Aadd( aHelpS, "                                       " )
PutSX1(cPerg,"04","Empresa De ?","Empresa De ?","Empresa De ?","mv_ch4","C",4,0,0,"G"," "," "," "," ","mv_par04"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 

aHelpP  := {}
aHelpE  := {}
aHelpS  := {}  
// mv_par05
Aadd( aHelpP, "Informe o Empresa final para o   " )
Aadd( aHelpP, "processamento.                       " )
Aadd( aHelpP, "                                       " )
Aadd( aHelpE, "Informe o Empresa final para o   " )
Aadd( aHelpE, "processamento.                       " )
Aadd( aHelpE, "                                       " )
Aadd( aHelpS, "Informe o Empresa final para o     " )
Aadd( aHelpS, "processamento.                       " )
Aadd( aHelpS, "                                       " )
PutSX1(cPerg,"05","Empresa Ate ?","Empresa Ate ?","Empresa Ate ?","mv_ch5","C",4,0,0,"G"," "," "," "," ","mv_par05"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 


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

