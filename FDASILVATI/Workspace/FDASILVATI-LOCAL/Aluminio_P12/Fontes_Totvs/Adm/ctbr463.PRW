#Include "PROTHEUS.Ch"     
#Include "CTBR463.Ch" 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CTBR463  ³ Autor ³Roberto Rogério Mezzalira ³ Data ³ 24.12.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 1- "PROVEEDORES (CUENTA 42)"                                  ³±±
±±³          ³ 2- "CUENTAS POR PAGAR DIVERSAS (CUENTA 46)"                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTBR463(nOpca)                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Generico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpca 4- Demonstrativo - Contas de Proveedores (CUENTA 42)    ³±±
±±³          ³ nOpca 5- Demonstrativo - Contas diversas por pagar (CUENTA 46)³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ctbr463(nOpca,cCta)
Local CREPORT	:= ""
Local CTITULO	:= ""
Local CDESC		:= ""
Local cPerg		:= "CTR461"
Local cPicture	:= ""
Local nDecimais	:= 2
Local aCtbMoeda	:= {}
Local lRet		:= .T.

Private cDescMoeda	:= ""
Private nOpca1		:= nOpca
Private aSelFil		:= {}
Private oReport
Private cConta1		:= ""
Private cConta2		:= ""

cCONTA1 := cCta
cCONTA2 := cCONTA1 + "zzz"


If CT1->(DbSeek(xFilial("CT1") + cConta1))
	CTITULO := STR0001		//livro de inventario e balancos
	CDESC := STR0002 + " " + cConta1 + " - " + Lower(Alltrim(CT1->CT1_DESC01))		//detalhe do saldo da conta
	CREPORT := STR0001
Endif


/*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³CtDelSx1 -> Diminuiu a qtd de perguntas para PERU em relacao ao ATUSX .³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ENDDOC*/

CtDelSx1("CTR463") // Foi diminuído a qtd de perguntas para PERU .
//CtDelSx1("CTR461",4) // Foi diminuído a qtd de perguntas para PERU .

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01  	      	   Data Inicial                          ³
//³ mv_par02               Data Final                            ³
//³ mv_par03               Moeda?                                ³
//| mv_par04               Seleciona Filiais?					 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !Pergunte( cperg , .T. )
	lRet := .F.
EndIf

IF lRet
 	// seta a moeda
 	aCtbMoeda	:= CtbMoeda(mv_par03)
 	If Empty(aCtbMoeda[1])
 		Help(" ",1,"NOMOEDA")
 		lRet := .F.
 	EndIf	
Endif

If lRet .And. mv_par04 == 1 .And. Len( aSelFil ) <= 0 //SELECIONA FILIAIS
	aSelFil := AdmGetFil()
	If Len( aSelFil ) <= 0
		lRet := .F.
	EndIf
Else
	aSelFil := {cFilAnt} 
EndIf 
	
If !lRet	
	Set Filter To
	Return
EndIf

cMoeda		:= mv_par03
cDescMoeda 	:= aCtbMoeda[2]
nDecimais 	:= aCtbMoeda[5] // DecimalCTB(",cMoeda)

cMascara := GetMv("MV_MASCARA")

cPicture := Ctb461Pic(nDecimais)

if cConta1 == "42"  // "DE LA CUENTA 42 - PROVEEDORES"
	aRelatorio := {{.06,.15,.44,.20,.15},{},{},{},{},{},{}}	//tamanho das celulas,detalhe,total,cabec1,cabec2
	
	//detalhe
	Aadd(aRelatorio[2],Nil)
	Aadd(aRelatorio[2],{"CTIPO",,"CENTER",,"14"})
	Aadd(aRelatorio[2],{"CNUMERO",,"CENTER",,"14"})
	Aadd(aRelatorio[2],{"CNOME",,"LEFT",,"14"})
	Aadd(aRelatorio[2],{"NVALOR",cPicture,"CENTER",,"14"}) 
	Aadd(aRelatorio[2],{"DTPGTO",,"CENTER",,"134"})
	//total
	Aadd(aRelatorio[3],Nil)
	Aadd(aRelatorio[3],{"TOTFIL1",,"CENTER",,""})
	Aadd(aRelatorio[3],{"TOTFIL2",,"CENTER",,""})
	Aadd(aRelatorio[3],{"TOTFIL3",,"CENTER",{|| STR0004},""})						//"saldo total" 
	Aadd(aRelatorio[3],{"TOTVAL",cPicture,"CENTER",,"14"}) 
	Aadd(aRelatorio[3],{"TOTFIL4",,"CENTER",,"1"})
	//Cabecalho 1
	Aadd(aRelatorio[4],Nil)
	Aadd(aRelatorio[4],{"CABFIL1",,"CENTER",,"124"})
 	Aadd(aRelatorio[4],{"CABFIL2",,"CENTER",,"24"})
 	Aadd(aRelatorio[4],{"CABTER",,"LEFT",{|| STR0003},"24"})						//"Informação do fornecedor"
	Aadd(aRelatorio[4],{"CABVAL",,"CENTER",{|| STR0010},"12"})						//"Total da conta"
	Aadd(aRelatorio[4],{"CABDAT",,"CENTER",{|| STR0009},"123"})				     	//"Data de Emissao do "
	/* Cabecalho 2 */
	Aadd(aRelatorio[5],Nil)
	Aadd(aRelatorio[5],{"CABTIPO",,"RIGHT",{|| ""},"14"})					    	//"Doc. de Identidade"
	Aadd(aRelatorio[5],{"CABNUM",,"LEFT",{|| STR0012},"4"})
	Aadd(aRelatorio[5],{"CABNOM",,"CENTER",{||STR0019 + " y " + STR0013 + ","},"1"})  
	Aadd(aRelatorio[5],{"CABVAL",,"CENTER",{|| ""},"1"})
	Aadd(aRelatorio[5],{"CABDAT",,"CENTER",{|| ""},"13"})
	/* Cabecalho 3 */
	Aadd(aRelatorio[6],Nil)
	Aadd(aRelatorio[6],{"CABTIPO",,"CENTER",{|| STR0005},"14"})				       	//"Tipo"
	Aadd(aRelatorio[6],{"CABNUM",,"CENTER",{|| STR0006},"14"})						//"Número"
	Aadd(aRelatorio[6],{"CABNOM" ,,"CENTER" ,{||Alltrim(STR0014 + " o " + STR0007)},"14"})
	Aadd(aRelatorio[6],{"CABVAL",,"CENTER",{|| STR0015},"14"})						//"a pagar"
	Aadd(aRelatorio[6],{"CABDAT",,"CENTER",{|| STR0016},"134"})				    	//"comprovante de pagto"
	/*conta+descricao*/
	Aadd(aRelatorio[7],Nil)
	Aadd(aRelatorio[7],{"CONTA","@X","LEFT",{|| ""},""})	
	
Elseif cConta1 $ "46"
	aRelatorio := {{.06,.12,.26,.22,.14,.20},{},{},{},{},{},{}}	//tamanho das celulas,detalhe,total,cabec1,cabec2
	/* Linha de detalhe */
	Aadd(aRelatorio[2],Nil)
	Aadd(aRelatorio[2],{"CTIPO",,"CENTER",,"14"})
	Aadd(aRelatorio[2],{"CNUMERO",,"CENTER",,"14"})
	Aadd(aRelatorio[2],{"CNOME",,"LEFT",,"14"})
	Aadd(aRelatorio[2],{"CDOCUM",,"LEFT",,"14"})
	Aadd(aRelatorio[2],{"DTPGTO",,"CENTER",,"14"})
	Aadd(aRelatorio[2],{"NVALOR",cPicture,"CENTER",,"134"}) 
	/* Linha de total */
	Aadd(aRelatorio[3],Nil)
	Aadd(aRelatorio[3],{"TOTFIL1",,"CENTER",,""})
	Aadd(aRelatorio[3],{"TOTFIL2",,"CENTER",,""})
	Aadd(aRelatorio[3],{"TOTFIL3",,"CENTER",,""})
	Aadd(aRelatorio[3],{"TOTFIL4",,"CENTER",{|| ""},""}) 
	Aadd(aRelatorio[3],{"TOTFIL5",,"CENTER",{|| STR0004},""})			    	//"Saldo total"  
	Aadd(aRelatorio[3],{"TOTVAL",cPicture,"CENTER",,"134"}) 
	/* Linha de cabecalho 1 */
	Aadd(aRelatorio[4],Nil)
	Aadd(aRelatorio[4],{"CABFIL1",,"CENTER",,"124"})
	Aadd(aRelatorio[4],{"CABFIL2",,"CENTER",,"24"})
	Aadd(aRelatorio[4],{"CABTER",,"LEFT",{|| STR0017},"24"})			    	//"Informação sobre terceiros"
	Aadd(aRelatorio[4],{"CABDOC",,"RIGHT",{|| ""},"12"})
	Aadd(aRelatorio[4],{"CABDAT",,"CENTER",{|| STR0009},"12"})					//"Data de emissão"	
	Aadd(aRelatorio[4],{"CABVAL",,"CENTER",{|| ""},"123"})				
	/* Cabecalho 2 */
	Aadd(aRelatorio[5],Nil)
	Aadd(aRelatorio[5],{"CABTIPO",,"RIGHT",{|| ""},"14"})			        	//"Documento de Identidade"
	Aadd(aRelatorio[5],{"CABNUM",,"LEFT"  ,{||STR0012},"4"})
	Aadd(aRelatorio[5],{"CABNOM",,"CENTER",{||STR0019 + " y " + STR0013 + ","},"1"})  
	Aadd(aRelatorio[5],{"CABDOC",,"CENTER",{|| ""},"1"})
	Aadd(aRelatorio[5],{"CABDAT",,"CENTER",{|| STR0016},"1"})		        	//"comprovante"
	Aadd(aRelatorio[5],{"CABVAL",,"CENTER",{|| STR0018},"13"})		        	//"valor"
	/* Linha de cabecalho 3 */
	Aadd(aRelatorio[6],Nil)
	Aadd(aRelatorio[6],{"CABTIPO",,"CENTER" ,{|| STR0005},"1"})					//"Tipo"
	Aadd(aRelatorio[6],{"CABNUM" ,,"CENTER" ,{|| STR0006},"1"})					//"Número"
	Aadd(aRelatorio[6],{"CABNOM" ,,"CENTER" ,{|| STR0014 + " o " + STR0007},"1"})
	Aadd(aRelatorio[6],{"CABDOC" ,,"CENTER" ,{|| STR0008},"1"})					//"Descrição da obrigação"
	Aadd(aRelatorio[6],{"CABDAT" ,,"CENTER" ,{|| STR0020},"1"})  				//	"o Fecha de inicio"
	Aadd(aRelatorio[6],{"CABVAL" ,,"CENTER" ,{|| STR0011},"13"})				//"pendente de pagamento"
	/* Linha de cabecalho 4 */
	Aadd(aRelatorio[7],Nil)
	Aadd(aRelatorio[7],{"CABFIL1",,"CENTER",,"14"})
	Aadd(aRelatorio[7],{"CABFIL2",,"CENTER",,"14"})
	Aadd(aRelatorio[7],{"CABTER",,"CENTER",{||},"14"})
	Aadd(aRelatorio[7],{"CABDOC",,"LEFT",{|| ""},"14"})
	Aadd(aRelatorio[7],{"CABDAT",,"CENTER",{|| STR0021},"14"})  //	"de la Operacion"
	Aadd(aRelatorio[7],{"CABVAL",,"LEFT",,"134"}) 
Elseif cConta1 $ "47"
	aRelatorio := {{.06,.12,.26,.20},{},{},{},{}}	//tamanho das celulas,detalhe,total,cabec1,cabec2
	/* Linha de detalhe */
	Aadd(aRelatorio[2],Nil)
	Aadd(aRelatorio[2],{"CTIPO",,"CENTER",,"14"})
	Aadd(aRelatorio[2],{"CNUMERO",,"CENTER",,"14"})
	Aadd(aRelatorio[2],{"CNOME",,"LEFT",,"14"})
	Aadd(aRelatorio[2],{"NVALOR",cPicture,"RIGHT",,"134"})
	/* Linha de total */
	Aadd(aRelatorio[3],Nil)
	Aadd(aRelatorio[3],{"TOTFIL1",,"CENTER",,""})
	Aadd(aRelatorio[3],{"TOTFIL2",,"CENTER",,""})
	Aadd(aRelatorio[3],{"TOTFIL3",,"RIGHT",{|| STR0025},""})			   	//"Saldo total" 
	Aadd(aRelatorio[3],{"TOTVAL",cPicture,"RIGHT",,"134"})
	/* Linha de cabecalho 1 */
	Aadd(aRelatorio[4],Nil)                                               
	Aadd(aRelatorio[4],{"CABTIPO",,"RIGHT",{|| ""},"124"})				     //"Documento de Identidade"
	Aadd(aRelatorio[4],{"CABNUM",,"LEFT",{|| STR0012},"24"})
	Aadd(aRelatorio[4],{"CABNOM",,"CENTER",{|| STR0022},"125"})	            //"Apellidos y Nombres"  
	Aadd(aRelatorio[4],{"CABVAL",,"CENTER",{|| STR0024},"123"})		    	//"valor" 
	/* Linha de cabecalho 2 */
	Aadd(aRelatorio[5],Nil)
	Aadd(aRelatorio[5],{"CABFIL1",,"CENTER",{|| STR0005},"14"})
	Aadd(aRelatorio[5],{"CABFIL2",,"CENTER",{|| STR0006},"14"})
	Aadd(aRelatorio[5],{"CABTER",,"CENTER",{||  STR0023},"14"})
	Aadd(aRelatorio[5],{"CABVAL",,"CENTER",{|| ""},"134"}) 
Endif	
oReport := CTB461Def(CREPORT,CTITULO,CPERG,CDESC) 
oReport:SetAction({|oReport| ReportPrint(oReport)})

IF Valtype( oReport ) == 'O'
	If !Empty( oReport:uParam )
		Pergunte( oReport:uParam, .F. )
	EndIf	
	oReport:PrintDialog()      
Endif

oReport := Nil

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³ Roberto Rogério Mezzalira ³ Data ³ 30/12/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime o relatorio definido pelo usuario de acordo com as       ³±±
±±³          ³secoes/celulas criadas na funcao ReportDef definida acima.       ³±±
±±³          ³Nesta funcao deve ser criada a query das secoes se SQL ou        ³±±
±±³          ³definido o relacionamento e filtros das tabelas em CodeBase.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportPrint(oReport)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³EXPO1: Objeto do relatório                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport)
Local cPerg	   		:= "CTR461" // !! NAO SERA' USADO O CTR463!
Local oSection1 	:= oReport:Section(1)
Local lImpLivro		:=.t.
Local lImpTermos	:=.f.
Local i				:= 0
Local nMaxLin		:= 55
Local lSalLin 		:= .F. // IIF(mv_par13==1,.T.,.F.)
Local lResetPag		:= .T.
Local m_pag			:= 1 // controle de numeração de pagina
Local l1StQb		:= .T.
Local nPagIni		:= 1
Local nPagFim		:= 99999
Local nReinicia		:= 1
Local nBloco		:= 0
Local nBlCount		:= 1
Local nPaginas      := 999999
Local nToDiaD		:= 0
Local nToMesC		:= 0
Local nToMesD		:= 0
Local nK			:= 0
Local nSaldoFin		:= 0
Local cFilOld	    := cFilAnt
Local aArea			:= GetArea()
Local aAreaSM0		:= SM0->(GetArea())
Local nTotQuebra, cQuebra
Local nTotQuebr1, cQuebr1
Public lPrintZero	:= .T. // Iif(mv_par12 == 1,.T.,.F.)

CTB461Dim(oReport)

For nK := 1 to Len(aSelFil)
	cFilAnt := aSelFil[nK]
	SM0->(DbSeek(cEmpAnt+cFilAnt))
	nToDiaD		:= 0
	nToMesC		:= 0
	nToMesD		:= 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| titulo do relatorio                                          |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If CT1->(DbSeek(xFilial("CT1") + cConta1))
		titulo := STR0002 + " " + cConta1 + " - " + Lower(Alltrim(CT1->CT1_DESC01))
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| cabeçalho do relatorio                                       |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	oReport:SetCustomText( {|| CTB461CabL(oReport,titulo,MV_PAR01,MV_PAR02,(MV_PAR04 == 1))} )
	
	cAliasqry := GetNextAlias()
	IF Select( cAliasqry ) > 0
		dbSelectArea( cAliasqry )
		dbCloseArea()
	EndIf
	

	BeginSql alias cAliasqry
	
	  	SELECT CT1.CT1_CONTA,CT1.CT1_DESC01,CT2.CT2_DATA,CT2.CT2_VALOR,CT2.CT2_DEBITO,CT2.CT2_CREDIT,CT2.CT2_NODIA,CV3.CV3_SEQUEN,SA2.A2_NOME,SA2.A2_CGC,SA2.A2_PFISICA,SA2.A2_TIPDOC,SE2.E2_EMISSAO,SE2.E2_NUM
		FROM %table:CT1% CT1 
		LEFT JOIN %table:CT2% CT2 ON CT2.CT2_FILIAL=(%exp:XFILIAL('CT2')%) AND CT2_DEBITO = CT1_CONTA AND CT2.CT2_DATA BETWEEN (%exp:MV_PAR01%) AND (%exp:MV_PAR02%) AND CT2.%notDel%  
		LEFT JOIN %table:CV3% CV3 ON CV3.CV3_FILIAL=(%exp:XFILIAL('CV3')%) AND CV3_DEBITO = CT1_CONTA AND CV3.CV3_SEQUEN = CT2.CT2_SEQUEN AND CV3_TABORI = 'SE2' AND CV3.%notDel% 
		LEFT JOIN %table:SE2% SE2 ON SE2.E2_FILIAL =(%exp:XFILIAL('SE2')%) AND E2_NODIA = CT2_NODIA AND SE2.E2_EMISSAO BETWEEN (%exp:MV_PAR01%) AND (%exp:MV_PAR02%) AND SE2.%notDel% 
		LEFT JOIN %table:SA2% SA2 ON SA2.A2_FILIAL =(%exp:XFILIAL('SA2')%) AND A2_COD = E2_FORNECE AND A2_LOJA = E2_LOJA AND SA2.%notDel% 
		WHERE CT1.CT1_FILIAL = (%exp:XFILIAL('CT1')%)
		AND SUBSTRING(CT1_CONTA,1,2) = (%exp:cSelCta%) AND CT1.%notDel%  
		AND CT2.CT2_MOEDLC = (%exp:mv_par03%) AND CT2.CT2_VALOR <> 0                	
		UNION
	  	SELECT CT1.CT1_CONTA,CT1.CT1_DESC01,CT2.CT2_DATA,CT2.CT2_VALOR,CT2.CT2_DEBITO,CT2.CT2_CREDIT,CT2.CT2_NODIA,CV3.CV3_SEQUEN,SA2.A2_NOME,SA2.A2_CGC,SA2.A2_PFISICA,SA2.A2_TIPDOC,SE2.E2_EMISSAO,SE2.E2_NUM
		FROM %table:CT1% CT1 
		LEFT JOIN %table:CT2% CT2 ON CT2.CT2_FILIAL=(%exp:XFILIAL('CT2')%) AND CT2_CREDIT = CT1_CONTA AND CT2.CT2_DATA BETWEEN (%exp:MV_PAR01%) AND (%exp:MV_PAR02%) AND CT2.%notDel%  
		LEFT JOIN %table:CV3% CV3 ON CV3.CV3_FILIAL=(%exp:XFILIAL('CV3')%) AND CV3_CREDIT = CT1_CONTA AND CV3.CV3_SEQUEN = CT2.CT2_SEQUEN AND CV3_TABORI = 'SE2' AND CV3.%notDel% 
		LEFT JOIN %table:SE2% SE2 ON SE2.E2_FILIAL =(%exp:XFILIAL('SE2')%) AND E2_NODIA = CT2_NODIA AND SE2.E2_EMISSAO BETWEEN (%exp:MV_PAR01%) AND (%exp:MV_PAR02%) AND SE2.%notDel% 
		LEFT JOIN %table:SA2% SA2 ON SA2.A2_FILIAL =(%exp:XFILIAL('SA2')%) AND A2_COD = E2_FORNECE AND A2_LOJA = E2_LOJA AND SA2.%notDel% 
		WHERE CT1.CT1_FILIAL = (%exp:XFILIAL('CT1')%)
		AND SUBSTRING(CT1_CONTA,1,2) = (%exp:cSelCta%) AND CT1.%notDel%  
		AND CT2.CT2_MOEDLC = (%exp:mv_par03%) AND CT2.CT2_VALOR <> 0                	
		ORDER BY CT1_CONTA, A2_TIPDOC, A2_CGC, A2_PFISICA 		
		
	EndSql
	
	// Endif
	DBSelectArea(cAliasqry)
	DBGOTOP()
	
	oREPORT:SETMETER(RECCOUNT())
	nSaldoFin := 0
	IF cConta1 $ "42|46" .And. (cAliasqry)->(!Eof())
		nTotQuebra := 0
		cQuebra := (cAliasqry)->(CT1_CONTA)
		nTotQuebr1 := 0
		cQuebr1 := (cAliasqry)->(CT1_CONTA+A2_TIPDOC+A2_CGC+A2_PFISICA)
		cDescCta := ""
	EndIf		

	oSection1:INIT()
	
	DO WHILE (cAliasqry)->(!Eof())
		
		IF oREPORT:CANCEL()
			EXIT
		ENDIF
		
		oSection1:Cell("CTIPO"     ):SetBlock( { || (cAliasqry)->A2_TIPDOC } )
		oSection1:Cell("CNUMERO"   ):SetBlock( { || If ((cAliasqry)->A2_TIPDOC != '06',(cAliasqry)->A2_PFISICA,(cAliasqry)->A2_CGC) } )
		oSection1:Cell("CNOME"	   ):SetBlock( { || (cAliasqry)->A2_NOME} )
		oSection1:Cell("NVALOR"    ):SetBlock( { || nValor } )
		If !(cConta1 $ '47')
			oSection1:Cell("DTPGTO"    ):SetBlock( { || STOD((cAliasqry)->CT2_DATA) } )
		EndIf                                 
		
		If cConta1 $ '42' .And. cDescCta != (cAliasqry)->CT1_CONTA
			aRelatorio[7,1]:Cell("CONTA"):SetSize(oSection1:Cell(1):GetSize()+oSection1:Cell(2):GetSize()+oSection1:Cell(3):GetSize()+oSection1:Cell(4):GetSize()+oSection1:Cell(5):GetSize())
			CTB463Cta({ { "CONTA",Space(2)+(cAliasqry)->(AllTrim(CT1_CONTA)+"-"+CT1_DESC01) } })
			oSection1:SetCellBorder(1)
			cDescCta := (cAliasqry)->CT1_CONTA
		EndIf                                 

		If Substr((cAliasqry)->CT2_CREDIT,1,2)=cConta1
			nValor=(cAliasqry)->CT2_VALOR*(-1)
		Else
			nValor=(cAliasqry)->CT2_VALOR
		Endif		
		
		oSection1:Cell("CTIPO"     ):SetBlock( { || (cAliasqry)->A2_TIPDOC } )
		oSection1:Cell("CNUMERO"   ):SetBlock( { || If ((cAliasqry)->A2_TIPDOC == '01',(cAliasqry)->A2_PFISICA,(cAliasqry)->A2_CGC) } )
		oSection1:Cell("CNOME"	   ):SetBlock( { || (cAliasqry)->A2_NOME} )
		oSection1:Cell("NVALOR"    ):SetBlock( { || nValor } )
		If !(cConta1 $ '47')
			oSection1:Cell("DTPGTO"    ):SetBlock( { || If(Empty((cAliasqry)->E2_EMISSAO)," ",STOD((cAliasqry)->E2_EMISSAO)) } )
		Endif		
		
		IF cConta1 == "46"
			oSection1:Cell("CDOCUM"    ):SetBlock( { || (cAliasqry)->(Alltrim(CT1_CONTA)+"-"+CT1_DESC01)  } )
			nTotQuebra += nValor
			nTotQuebr1 += nValor
		ElseIF cConta1 == "42"
			nTotQuebra += nValor
			nTotQuebr1 += nValor
		ENDIF
		
		oSECTION1:PRINTLINE()
		nSaldoFin += nValor
		
		DBSELECTAREA(cAliasqry)
		DBSKIP()
		If cConta1 $ '42|46' .And. ( cQuebr1 != (cAliasqry)->(CT1_CONTA+A2_TIPDOC+A2_CGC+A2_PFISICA) .OR. (cAliasqry)->(Eof()) )
			CTB461Tot({{"TOTVAL",nTotQuebr1}},"",cConta1)
			oSection1:SetCellBorder(1)
			cQuebr1 := (cAliasqry)->(CT1_CONTA+A2_TIPDOC+A2_CGC+A2_PFISICA)
			nTotQuebr1 := 0
		EndIf                                 

		If cConta1 $ '42|46' .And. ( cQuebra != (cAliasqry)->CT1_CONTA .OR. (cAliasqry)->(Eof()) )
			CTB461Tot({{"TOTVAL",nTotQuebra}},"",cConta1)
			oSection1:SetCellBorder(1)
			cQuebra := (cAliasqry)->(CT1_CONTA)
			nTotQuebra := 0
		EndIf                                 

		oREPORT:INCMETER()
		
	ENDDO
	
	CTB461Tot({{"TOTVAL",nSaldoFin}})
	oReport:EndPage()
	oReport:SetPageNumber(1)
	
Next nK

If MV_PAR05 == 1           
	IF MSGYESNO("Gerar arquivo TXT")    			
	   Processa({|| GerArq(AllTrim(MV_PAR06),cAliasqry)},,"Gerado com Êxito") 
	Endif   
EndIf

cFilAnt := cFilOld
RestArea(aAreaSM0)
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtDelSx1  ºAutor  ³Microsiga           º Data ³  04/15/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Excluir perguntas do SX1 se for acima da quantidade -nQtd1 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ cPERGSX1( cx1_grupo , nQtd1)                               º±±
±±º          ³ cx1_grupo -> Código da Pergunta no SX1                     º±±
±±º          ³ nQtd1 ->  nova quantidade de perguntas                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CtDelSx1(cPERGSX1,nQtd1)
Local aArea1 := Getarea()

Default nQtd1	:= 0

cPERGSX1	:= UPPER(ALLTRIM(cPERGSX1))
DBSELECTAREA("SX1")
DBSETORDER1(1)
If dbSeek( cPERGSX1 )
   nREG:= SX1->(RECNO())
   COUNT TO nI1 WHILE (UPPER(ALLTRIM(SX1->X1_GRUPO)) == cPERGSX1) .AND. SX1->(!EOF())
   IF nI1 <> 0 .AND. nI1 > nQtd1 
      DBGOTO(nREG)
		Do While SX1->(!EOF()) .And. (UPPER(ALLTRIM(SX1->X1_GRUPO)) == cPERGSX1)
			RecLock("SX1",.F.)
			SX1->(DbDelete())
			SX1->(MsUnlock())
			SX1->(dbSkip())
		EndDo
	Endif	
EndIf
RestArea(aArea1)		
return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBR463   ºAutor  ³Microsiga           º Data ³  17/09/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao da Conta + Descricao                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function CTB463Cta(aValores)
Local nX	:= 0

Default aValores	:= {}

If !Empty(aValores)
	If Type("aRelatorio") <> "A"
		aRelatorio := {}
	Endif
	aRelatorio[7,1]:Init()
	For nX := 1 To Len(aValores)
		aRelatorio[7,1]:Cell(aValores[nX,1]):SetValue(aValores[nX,2])
	Next	
	aRelatorio[7,1]:PrintLine()
	aRelatorio[7,1]:Finish()
Endif

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao     ³ GerArq   ³ Autor ³                     ³ Data ³ 12.05.2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao  ³ 3.12 y 3.13 LIBRO DE INVENTARIOS Y BALANCES                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ cDir - Diretorio de criacao do arquivo.                    ³±±
±±³            ³ cArq - Nome do arquivo com extensao do arquivo.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno    ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Fiscal Peru                  - Arquivo Magnetico           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GerArq(cDir,cAliasqry)

Local nHdl    := 0
Local cLin    := ""
Local cSep    := "|"
Local nCont   := 0
Local cArq    := ""

FOR nCont:=LEN(ALLTRIM(cDir)) TO 1 STEP -1
	IF SUBSTR(cDir,nCont,1)=='\'
		cDir:=Substr(cDir,1,nCont)
		EXIT
	ENDIF	
NEXT

DBSelectArea(cAliasqry)
DBGOTOP()

cArq += "LE"                                  // Fixo  'LE'
cArq +=  AllTrim(SM0->M0_CGC)                 // Ruc
cArq +=  AllTrim(Str(Year(MV_PAR02)))         // Ano
cArq +=  AllTrim(Strzero(Month(MV_PAR02),2))  // Mes
cArq +=  AllTrim(Strzero(Day(MV_PAR02),2))    // Dia
If cConta1 == "42" .Or. cConta1 == "43"
	cArq += "031200"                              // Fixo '031200'
ElseIf cConta1 == "46"
	cArq += "031300"                             // Fixo '031300'
EndIf
cArq += "01"                                  // Al 31 de diciembre                       
cArq += "1"
cArq += "1"
cArq += "1"
cArq += "1"
cArq += ".TXT" // Extensao

nHdl := fCreate(cDir+cArq)
If nHdl <= 0
	ApMsgStop(STR0028 )
Else
	
	DO WHILE (cAliasqry)->(!Eof())		
			
		cLin := ""
		
		//01 - Periodo
		cLin += SubStr(DTOS(mv_par02),1,8)
		cLin += cSep
		
		//02 - Código Único de la Operación (CUO), que es la llave única o clave única o 
		  //clave primaria del software contable que identifica de manera unívoca el asiento contable. Debe ser el mismo consignado en el Libro Diario.
		cLin += AllTrim(CT2_NODIA)
		cLin += cSep		
		
		//03 - Número correlativo del asiento contable identificado en el campo 2. 
		cLin += "M" + Right(AllTrim(CT2_NODIA),9)	
		cLin += cSep		
		
		If cConta1 == "42"
			//04 - Tipo de Documento de Identidad del proveedor
			cLin += Right(AllTrim(A2_TIPDOC),1)
			cLin += cSep	
		EndIf
		
		If cConta1 == "46"
			//04 - Tipo de Documento de Identidad del tercero
			cLin += Right(AllTrim(A2_TIPDOC),1)
			cLin += cSep
			
			//05 - Número de Documento de Identidad del tercero
			cLin += AllTrim(A2_CGC)
			cLin += cSep
					
			//06 - Fecha de emisión del Comprobante de Pago o Fecha de inicio de la operación
			cData := ""
			cData := STOD(E2_EMISSAO)
			cLin += SubStr(DTOC(cData),1,6)+SubStr(DTOS(cData),1,4)
			cLin += cSep
					
			//07 - Apellidos y Nombres de terceros
			cLin += AllTrim(A2_NOME)
			cLin += cSep
					
			//08 - Código de la cuenta contable asociada a la obligación y desagregado en subcuentas al nivel máximo de dígitos utilizado, según la estructura 5.3
			cLin += AllTrim(CT1_CONTA)
			cLin += cSep		
			
			//09 - Monto pendiente de pago al tercero
			cLin += AllTrim(StrTran(Transform(CT2_VALOR,"@E 999999999.99"),",","."))
			cLin += cSep
		
			//10 - Indica el estado de la operación
			cLin += "1"
			cLin += cSep
		Else	
						
			//05 - Número de Documento de Identidad del proveedor
			cLin += AllTrim(A2_CGC)
			cLin += cSep			
				
			//06 - Fecha de emisión del Comprobante de Pago
			cData := ""
			cData := STOD(E2_EMISSAO)
			cLin += SubStr(DTOC(cData),1,6)+SubStr(DTOS(cData),1,4)
			cLin += cSep		
			
			//07 - Apellidos y Nombres, Denominación o Razón Social del proveedor
			cLin += AllTrim(A2_NOME)
			cLin += cSep	
			
			//08 - Monto de cada cuenta por pagar al proveedor	
			cLin += AllTrim(StrTran(Transform(CT2_VALOR,"@E 999999999.99"),",","."))
			cLin += cSep
		
			//09 - Indica el estado de la operación
			cLin += "1"
			cLin += cSep
			
		EndIf	

								
		cLin += chr(13)+chr(10)
		
		fWrite(nHdl,cLin)
		
		
		dbSelectArea(cAliasqry)
		dbSkip() 
	
	EndDo
	fClose(nHdl)
	MsgAlert(STR0029)
	EndIf

Return Nil