#include 'Protheus.ch'
#include 'WmsR320.ch'
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ WmsR320 ³ Autor ³ Flavio Luiz Vicco      ³ Data ³16/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio de enderecos vazios                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAWMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function WmsR320()
Local oReport
If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef()
	oReport:PrintDialog()
Else
	WmsR320R3()
EndIf
Return NIL
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ReportDef³Autor  ³Flavio Luiz Vicco      ³Data  ³16/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de enderecos vazios                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp01: nReg = Registro posicionado do SC3 apartir Browse  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ oExpO1: Objeto do relatorio                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()
Local cAliasNew := "SBE"
Local cTitle    := OemToAnsi(STR0001) //"Relatorio de Enderecos Vazios"
Local oReport
Local oSection1
Local oSection2
dbSelectArea(cAliasNew)
dbSetOrder(1)
#IFDEF TOP
	cAliasNew := GetNextAlias()
#ENDIF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport := TReport():New("WMSR320",cTitle,"WMR320",{|oReport| ReportPrint(oReport,cAliasNew)},STR0001) //"Relatorio de Enderecos Vazios"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                                   ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ mv_par01  //  Armazem   De  ?                                          ³
//³ mv_par02  //            Ate ?                                          ³
//³ mv_par03  //  Zona      De  ?                                          ³
//³ mv_par04  //            Ate ?                                          ³
//³ mv_par05  //  Estrutura De  ?                                          ³
//³ mv_par06  //            Ate ?                                          ³
//³ mv_par07  //  Endereco  De  ?                                          ³
//³ mv_par08  //            Ate ?                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(oReport:uParam,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da secao utilizada pelo relatorio                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1:= TRSection():New(oReport,STR0010,{"SBE"},/*aOrdem*/) //"Enderecos - Estruturas"
oSection1:SetLineStyle()
TRCell():New(oSection1,"BE_LOCAL",	"SBE")
TRCell():New(oSection1,"BE_CODZON",	"SBE")
TRCell():New(oSection1,"CDESZON",	"",STR0012,,20,,{||If(lQuery,(cAliasNew)->DC4_DESZON,Posicione('DC4',1,xFilial('DC4')+(cAliasNew)->BE_CODZON,'DC4_DESZON'))}) //"Descricao"
TRCell():New(oSection1,"BE_ESTFIS",	"SBE")
TRCell():New(oSection1,"CDESEST",	"",STR0012,,30,,{||If(lQuery,(cAliasNew)->DC8_DESEST,Posicione('DC8',1,xFilial('DC8')+(cAliasNew)->BE_ESTFIS,'DC8_DESEST'))}) //"Descricao"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da secao utilizada pelo relatorio                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection2:= TRSection():New(oSection1,STR0011,{"SBE"},/*aOrdem*/) //"Enderecos"
oSection2:SetHeaderPage(.T.)
TRCell():New(oSection2,"BE_LOCALIZ","SBE")
TRCell():New(oSection2,"LACUNA1","",STR0013,,16,,{||"________________"}) //"Documento"
TRCell():New(oSection2,"LACUNA2","",STR0014,,19,,{||"___________________"}) //"Produto"
TRCell():New(oSection2,"LACUNA3","",STR0015,,17,,{||"_________________"}) //"Quantidade"
Return(oReport)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³Flavio Luiz Vicco     ³Data  ³16/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relatorio de enderecos vazios                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportPrint(oReport,cAliasNew)
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(1):Section(1)
Local cQuebra   := ""
Local cCondicao := ""
Local lQuery    := .F.
oSection1:Cell("CDESZON"):HideHeader()
oSection1:Cell("CDESEST"):HideHeader()
#IFDEF TOP
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao SQL                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeSqlExpr(oReport:GetParam())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query do relatório da secao 1                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lQuery := .T.
	oSection1:BeginQuery()
	BeginSql Alias cAliasNew
	//-->
	SELECT BE_FILIAL, BE_LOCAL, BE_CODZON, BE_ESTFIS, BE_LOCALIZ, DC4_DESZON, DC8_DESEST
	FROM %table:SBE% SBE
	LEFT JOIN %table:DC4%  DC4 ON DC4_FILIAL = %xFilial:DC4% AND DC4_CODZON = BE_CODZON AND DC4.%NotDel%
	LEFT JOIN %table:DC8%  DC8 ON DC8_FILIAL = %xFilial:DC8% AND DC8_CODEST = BE_ESTFIS AND DC8.%NotDel%
	WHERE BE_FILIAL = %xFilial:SBE%
	AND BE_STATUS  = '1'
	AND BE_LOCAL   BETWEEN %Exp:mv_par01% AND %Exp:mv_par02%
	AND BE_CODZON  BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%
	AND BE_ESTFIS  BETWEEN %Exp:mv_par05% AND %Exp:mv_par06%
	AND BE_LOCALIZ BETWEEN %Exp:mv_par07% AND %Exp:mv_par08%
	AND SBE.%NotDel%
	ORDER BY BE_FILIAL, BE_LOCAL, BE_CODZON, BE_ESTFIS, BE_LOCALIZ
	//-->
	EndSql 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Metodo EndQuery ( Classe TRSection )                                    ³
	//³                                                                        ³
	//³Prepara o relatório para executar o Embedded SQL.                       ³
	//³                                                                        ³
	//³ExpA1 : Array com os parametros do tipo Range                           ³
	//³                                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSection1:EndQuery(/*Array com os parametros do tipo Range*/)
#ELSE
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao Advpl                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeAdvplExpr(oReport:uParam)
	cCondicao := " BE_FILIAL  == '"+xFilial("SBE")+"' .And. "
	cCondicao += " BE_STATUS  == '1' .And. "
	cCondicao += " BE_LOCAL   >= '"+mv_par01+"' .And. "
	cCondicao += " BE_LOCAL   <= '"+mv_par02+"' .And. "
	cCondicao += " BE_CODZON  >= '"+mv_par03+"' .And. "
	cCondicao += " BE_CODZON  <= '"+mv_par04+"' .And. "
	cCondicao += " BE_ESTFIS  >= '"+mv_par05+"' .And. "
	cCondicao += " BE_ESTFIS  <= '"+mv_par06+"' .And. "
	cCondicao += " BE_LOCALIZ >= '"+mv_par07+"' .And. "
	cCondicao += " BE_LOCALIZ <= '"+mv_par08+"'"
	oSection1:SetFilter(cCondicao,"BE_FILIAL+BE_LOCAL+BE_CODZON+BE_ESTFIS+BE_LOCALIZ")
#ENDIF
oSection1:SetParentQuery()
oSection2:SetParentQuery()
oReport:SetMeter(SBE->(LastRec()))
dbSelectArea(cAliasNew)
oSection1:Init()
oSection2:Init()
While !oReport:Cancel() .And. !(cAliasNew)->(Eof())
	oReport:IncMeter()
	If oReport:Cancel()
		Exit
	EndIf
	If	cQuebra != (cAliasNew)->BE_FILIAL+(cAliasNew)->BE_LOCAL+(cAliasNew)->BE_CODZON+(cAliasNew)->BE_ESTFIS
		cQuebra := (cAliasNew)->BE_FILIAL+(cAliasNew)->BE_LOCAL+(cAliasNew)->BE_CODZON+(cAliasNew)->BE_ESTFIS
		oReport:EndPage()
		oSection1:PrintLine()
	EndIf
	oReport:SkipLine()
	oSection2:PrintLine()
	(cAliasNew)->(dbSkip())
EndDo
oSection1:Finish()
Return NIL
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WmsR320R3³ Autor ³ Alex Egydio            ³ Data ³13.01.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio de enderecos vazios                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function WmsR320R3()
Local wnRel		:= 'WMSR320'
Local cDesc1	:= STR0001 //'Relatorio de Enderecos Vazios'
Local cDesc2	:= ''
Local cDesc3	:= ''
Local cPerg		:= 'WMR320'
Local Tamanho	:= 'P'
Local Titulo	:= STR0001 //'Relatorio de Enderecos Vazios'
Local lEnd		:= .F.

Private aReturn:= {STR0002,1,STR0003,1,2,1,'',1} //'Zebrado'###'Administracao'
//-- Variaveis utilizadas como parametro
//--
//-- mv_par01  //  Armazem   De  ?
//-- mv_par02  //            Ate ?
//-- mv_par03  //  Zona      De  ?
//-- mv_par04  //            Ate ?
//-- mv_par05  //  Estrutura De  ?
//-- mv_par06  //            Ate ?
//-- mv_par07  //  Endereco  De  ?
//-- mv_par08  //            Ate ?
Pergunte(cPerg,.F.)

wnRel:=SetPrint('SBE',wnRel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,,.T.,Tamanho,.T.)

If ( nLastKey==27 )
	DbSelectArea('SBE')
	DbSetOrder(1)
	Set Filter to
	Return NIL
EndIf

SetDefault(aReturn,'SBE')

If ( nLastKey==27 )
	DbSelectArea('SBE')
	DbSetOrder(1)
	Set Filter to
	Return NIL
EndIf

RptStatus({|lEnd| WmsR320Imp(@lEnd,wnRel,Tamanho,Titulo)},Titulo)

Return NIL
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WmsR320Imp³ Autor ³ Alex Egydio           ³ Data ³13.01.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio de enderecos vazios                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 - .F. = Interrompe a impressao                       ³±±
±±³          ³ ExpC1 - Nome do arquivo utilizado no spool de impressao    ³±±
±±³          ³ ExpC2 - Tamanho do relatorio                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function WmsR320Imp(lEnd,wnRel,Tamanho,Titulo)
Local cAliasNew:= 'SBE'
//                 0         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
//                 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Local cCabec1	:= ''
Local cCabec2	:= STR0004	//' ENDERECO              DOCUMENTO         PRODUTO                     QUANTIDADE'
//                                        ________________  ___________________  _________________
Local cQuebra	:= ''
Local cQuery	:= ''
#IFNDEF TOP
	Local cIndSBE	:= ''
	Local nIndex	:= 0
#ENDIF
Private li		:= 80
Private m_pag	:= 01

#IFDEF TOP
	cAliasNew:= GetNextAlias()
	cQuery := " SELECT BE_FILIAL, BE_LOCAL, BE_CODZON, BE_ESTFIS, BE_LOCALIZ, DC4_DESZON, DC8_DESEST "
	cQuery += " FROM"
	cQuery += " "+RetSqlName('SBE')+" SBE"
	cQuery += " LEFT JOIN "+RetSqlName('DC4')+" DC4 ON DC4_FILIAL = '"+xFilial("DC4")+"' AND DC4_CODZON = BE_CODZON AND DC4.D_E_L_E_T_ = ' '"
	cQuery += " LEFT JOIN "+RetSqlName('DC8')+" DC8 ON DC8_FILIAL = '"+xFilial("DC8")+"' AND DC8_CODEST = BE_ESTFIS AND DC8.D_E_L_E_T_ = ' '"
	cQuery += " WHERE "
	cQuery += " BE_FILIAL      = '"+xFilial("SBE")+"'"
	cQuery += " AND BE_STATUS  = '1'"
	cQuery += " AND BE_LOCAL   BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
	cQuery += " AND BE_CODZON  BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'"
	cQuery += " AND BE_ESTFIS  BETWEEN '"+mv_par05+"' AND '"+mv_par06+"'"
	cQuery += " AND BE_LOCALIZ BETWEEN '"+mv_par07+"' AND '"+mv_par08+"'"
	cQuery += " AND SBE.D_E_L_E_T_ = ' '"
	cQuery += " ORDER BY BE_FILIAL, BE_LOCAL, BE_CODZON, BE_ESTFIS, BE_LOCALIZ"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasNew,.F.,.T.)
#ELSE
	DbSelectArea('SBE')
	cIndSBE := CriaTrab(NIL,.F.)
	cQuery := " BE_FILIAL  == '"+xFilial("SBE")+"' .And. "
	cQuery += " BE_STATUS  == '1' .And. "
	cQuery += " BE_LOCAL   >= '"+mv_par01+"' .And. "
	cQuery += " BE_LOCAL   <= '"+mv_par02+"' .And. "
	cQuery += " BE_CODZON  >= '"+mv_par03+"' .And. "
	cQuery += " BE_CODZON  <= '"+mv_par04+"' .And. "
	cQuery += " BE_ESTFIS  >= '"+mv_par05+"' .And. "
	cQuery += " BE_ESTFIS  <= '"+mv_par06+"' .And. "
	cQuery += " BE_LOCALIZ >= '"+mv_par07+"' .And. "
	cQuery += " BE_LOCALIZ <= '"+mv_par08+"'"
	IndRegua(cAliasNew,cIndSBE,'BE_FILIAL+BE_LOCAL+BE_CODZON+BE_ESTFIS+BE_LOCALIZ',,cQuery,STR0005)		//'Selecionando enderecos...'
	nIndex := RetIndex()
	DbSetIndex(cIndSBE+OrdBagExt())
	DbSetOrder(nIndex+1)
	DbGotop()
#ENDIF

While (cAliasNew)->(!Eof())
	If lEnd
		@ Prow()+1,001 PSAY STR0006	//'CANCELADO PELO OPERADOR'
		Exit
	EndIf

	#IFDEF TOP
		cCabec1 := STR0007+(cAliasNew)->BE_LOCAL+STR0008+(cAliasNew)->DC4_DESZON+STR0009+(cAliasNew)->DC8_DESEST	//'ARMAZEM: '###' ZONA: '###' ESTRUTURA: '
	#ELSE
		cCabec1 := STR0007+(cAliasNew)->BE_LOCAL+STR0008+Posicione('DC4',1,xFilial('DC4')+(cAliasNew)->BE_CODZON,'DC4_DESZON')+STR0009+Posicione('DC8',1,xFilial('DC8')+(cAliasNew)->BE_ESTFIS,'DC8_DESEST')
	#ENDIF

	If	li > 55 .Or. cQuebra != (cAliasNew)->BE_FILIAL+(cAliasNew)->BE_LOCAL+(cAliasNew)->BE_CODZON+(cAliasNew)->BE_ESTFIS
		cQuebra := (cAliasNew)->BE_FILIAL+(cAliasNew)->BE_LOCAL+(cAliasNew)->BE_CODZON+(cAliasNew)->BE_ESTFIS
		Cabec(Titulo,cCabec1,cCabec2,wnRel,Tamanho)
		li++
	EndIf
	@ li,001 PSay (cAliasNew)->BE_LOCALIZ
	@ li,023 PSay '________________'
	@ li,041 PSay '___________________'
	@ li,062 PSay '_________________'
	li+=2
	(cAliasNew)->(DbSkip())
EndDo

#IFDEF TOP
	DbSelectarea(cAliasNew)
	DbCloseArea()
#ELSE
	If	File(cIndSBE+OrdBagExt())
		Ferase(cIndSBE+OrdBagExt())
	EndIf
#ENDIF
	
If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	OurSpool(wnRel)
Endif

MS_FLUSH()

Return NIL