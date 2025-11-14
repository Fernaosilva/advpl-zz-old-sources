#INCLUDE "PROTHEUS.CH"
#INCLUDE "topconn.ch"
#INCLUDE "SHELL.CH"
#INCLUDE "Protheus.ch"
#INCLUDE "TBICONN.CH"
#INCLUDE "FWPrintSetup.ch"

#DEFINE IMP_PDF   6
#DEFINE nColIni   50   // Coluna inicial
#DEFINE nColFim   2350 // Coluna final
#DEFINE nSalto    40   // Salto de uma linha a outra
#DEFINE nFimL     3000 // Linha Final da página de um relatório
#DEFINE nTamCarac 20.5 // Tamanho de um caractere no relatório

//------------------------------------------------------------------
/*/{Protheus.doc} JURR095S(cUser, cThread)
Regras do relatório de Societário

@param cUser Usuario
@param cThread Seção
@param lAndam Indica se os Andamentos devem ser apresentados no relatório
@author Wellington Coelho
@since 19/01/16
@version 1.0

/*/
//-------------------------------------------------------------------
Function JURR095S(cUser, cThread)
Local oFont      := TFont():New("Arial",,-20,,.T.,,,,.T.,.F.) // Fonte usada no nome do relatório
Local oFontDesc  := TFont():New("Arial",,-12,,.F.,,,,.T.,.F.)   // Fonte usada nos textos
Local oFontTit   := TFont():New("Arial",,-12,,.T.,,,,.F.,.F.)   // Fonte usada nos títulos do relatório (Título de campos e títulos no cabeçalho)
Local oFontSub   := TFont():New("Arial",,-12,,.T.,,,,.F.,.F.)   // Fonte usada nos títulos das sessões
Local cQuery     := ""
Local aRelat     := {}
Local aCabec     := {}
Local aSessao    := {}
Local cRelat     := "Societário"

//Título do Relatório
  // 1 - Título,
  // 2 - Posição da descrição,
  // 3 - Fonte do título
aRelat := {cRelat,((2300-(10*Len(cRelat)))/2),oFont}//"Relatório de Societário"

//Cabeçalho do Relatório
  // 1 - Título, 
  // 2 - Conteúdo, 
  // 3 - Posição de início da descrição(considere 20,5 para cada caractere do título, ou seja se o título tiver 6 caracteres indique 6x20,5 = 123. 
  //     Indique esse número para todos os itens do cabeçalho, para que todos tenham o mesmo alinhamento. 
  //     Para isso considere sempre a posição da maior descrição),
  // 4 - Fonte do título, 
  // 5 - Fonte da descrição
aCabec := {{"Impressão",DToC(Date()) ,(nTamCarac*9),oFontTit,oFontDesc}} //"Impressão"

//Campos do Relatório
  //Exemplo da primeira parte -> aAdd(aSessao, {"Relatório de Societário",65,oFontSub,.F.,;// 
  // 1 - Título da sessão do relatório,
  // 2 - Posição de início da descrição, 
  // 3 - Fonte no quadro com título da sessão,
  // 4 - Impressão na horizontal -> Título e descrição na mesma linha (Ex: Data: 01/01/2016)
  // 5 - Query do subreport - Se for parte do relatório principal não precisa ser indicado
    // Arrays a partir da 6ª posição
      // 1 - Título do campo,
      // 2 - Tabela do campo,
      // 3 - Nome do campo no dicionário,
      // 4 - Nome do Campo na Query,
      // 5 - Tipo do Campo,
      // 6 - Indica a coordenada horizontal em pixels ou caracteres, 
      // 7 - Tamanho que o conteúdo pode ocupar,
      // 8 - Fonte do título, 
      // 9 - Fonte da descrição
      // 10 - Posição de início da descrição
      // 11 - Quebra Linha após impressão do conteúdo?
aAdd(aSessao, {"Detalhe",65,oFontSub,.T.,,;
                {"Razão Social:"            ,"SA1","A1_NOME"   ,"A1_NOME"   ,"C",65  ,1500 ,oFontTit,oFontDesc,(nTamCarac*18),.T.},;
                {"Nome Fantasia:"           ,"NSZ","NSZ_NOMEFT","NSZ_NOMEFT","C",65  ,1500 ,oFontTit,oFontDesc,(nTamCarac*18),.T.},;
                {"Tipo de Sociedade:"       ,"SX5","X5_DESCRI" ,"X5_DESCRI" ,"C",65  ,1000 ,oFontTit,oFontDesc,(nTamCarac*18),.T.},;
                {"Denom. Ant.:"             ,"NSZ","NSZ_DENOM" ,"RECNONSZ"  ,"M",65  ,1000 ,oFontTit,oFontDesc,(nTamCarac*18),.T.},;
                {"Data Constituição:"       ,"NSZ","NSZ_DTCONS","NSZ_DTCONS","D",65  ,1000 ,oFontTit,oFontDesc,(nTamCarac*18),.F.},;
                {"Inscr. Estadual:"         ,"NSZ","NSZ_INSEST","NSZ_INSEST","C",1000,1000 ,oFontTit,oFontDesc,(nTamCarac*14),.F.},;
                {"Inscr. Municipal:"        ,"NSZ","NSZ_INSMUN","NSZ_INSMUN","C",1700,1000 ,oFontTit,oFontDesc,(nTamCarac*14),.T.},;
                {"NIRE Matriz:"             ,"NSZ","NSZ_NIRE"  ,"NSZ_NIRE"  ,"C",65  ,1000 ,oFontTit,oFontDesc,(nTamCarac*18),.F.},;
                {"Alvará:"                  ,"NSZ","NSZ_ALVARA","NSZ_ALVARA","C",1000,1000 ,oFontTit,oFontDesc,(nTamCarac*14),.F.},;
                {"CNAE Principal:"          ,"NSZ","NSZ_CNAE"  ,"NSZ_CNAE"  ,"C",1700,1000 ,oFontTit,oFontDesc,(nTamCarac*14),.T.},;
                {"Logradouro:"              ,"NSZ","NSZ_LOGRAD","NSZ_LOGRAD","C",65  ,1000 ,oFontTit,oFontDesc,(nTamCarac*18),.T.},;
                {"Número:"                  ,"NSZ","NSZ_LOGNUM","NSZ_LOGNUM","C",65  ,1000 ,oFontTit,oFontDesc,(nTamCarac*18),.F.},;
                {"Complemento:"             ,"NSZ","NSZ_COMPLE","NSZ_COMPLE","C",1000,1000 ,oFontTit,oFontDesc,(nTamCarac*14),.F.},;
                {"Bairro:"                  ,"NSZ","NSZ_BAIRRO","NSZ_BAIRRO","C",1700,1000 ,oFontTit,oFontDesc,(nTamCarac*14),.T.},;
                {"Município:"               ,"CC2","CC2_MUN"   ,"CC2_MUN"   ,"C",65  ,1000 ,oFontTit,oFontDesc,(nTamCarac*18),.F.},;
                {"CEP:"                     ,"NSZ","NSZ_CEP"   ,"NSZ_CEP"   ,"C",1000,1000 ,oFontTit,oFontDesc,(nTamCarac*14),.F.},;
                {"UF:"                      ,"NSZ","NSZ_ESTADO","NSZ_ESTADO","C",1700,1000 ,oFontTit,oFontDesc,(nTamCarac*14),.T.},;
                {"Capital Social:"          ,"CTO","CTO_SIMB"  ,"CTO_SIMB"  ,"C",65  ,800  ,oFontTit,oFontDesc,(nTamCarac*18),.F.},;
                {""/*Valor*/                ,"NSZ","NSZ_VLCAPI","NSZ_VLCAPI","C",150 ,1000 ,oFontTit,oFontDesc,(nTamCarac*18),.T.},;
                {"Qtde. Quotas/Ações:"      ,"NSZ","NSZ_VLACAO","NSZ_VLACAO","C",65  ,1000 ,oFontTit,oFontDesc,(nTamCarac*18),.T.},;
                {"Ult. Consolidação:"       ,"NSZ","NSZ_ULTCON","NSZ_ULTCON","C",65  ,1800 ,oFontTit,oFontDesc,(nTamCarac*16),.F.},;
                {"Alt. Posteriores:"        ,"NSZ","NSZ_ALTPOS","NSZ_ALTPOS","C",1000,1800 ,oFontTit,oFontDesc,(nTamCarac*16),.T.},;
                {"Descr. Posterior:"        ,"NSZ","NSZ_DESALT","RECNONSZ"  ,"M",65  ,2800 ,oFontTit,oFontDesc,(nTamCarac*16),.T.},;
                {"Objeto Social:"           ,"NSZ","NSZ_OBJSOC","NSZ_OBJSOC","C",65  ,2800 ,oFontTit,oFontDesc,(nTamCarac*16),.T.}})

aAdd(aSessao, {"Participantes",65,oFontSub,.T.,J95SQryEnv(),;// Título da sessão do relatório
                {"Nome:"    			,"NT9","NT9_NOME"  ,"NT9_NOME"  ,"C",65   ,1500,oFontTit,oFontDesc,(nTamCarac*14),.F.},;
                {"Início Mandato:" 		,"NT9","NT9_DTENTR","NT9_DTENTR","D",1000 ,1000,oFontTit,oFontDesc,(nTamCarac*14),.F.},;
                {"Fim Mandato:"  		,"NT9","NT9_DTSAID","NT9_DTSAID","D",1700 ,1000,oFontTit,oFontDesc,(nTamCarac*14),.T.},;
                {"Participação:"    	,"NQA","NQA_DESC"  ,"NQA_DESC"  ,"C",65   ,1500,oFontTit,oFontDesc,(nTamCarac*14),.F.},;                
                {"Qtd. Ações/Quotas:"	,"NT9","NT9_QTPARC","NT9_QTPARC","C",1000 ,1000,oFontTit,oFontDesc,(nTamCarac*14),.F.},;
                {"% Ações/Quotas:"   	,"NT9","NT9_PERCAC","NT9_PERCAC","C",1700 ,1000,oFontTit,oFontDesc,(nTamCarac*14),.T.},;      
                {"Valor:"            	,"NT9","NT9_PRECO" ,"NT9_PRECO" ,"N",1000 ,1000,oFontTit,oFontDesc,(nTamCarac*14),.T.}});                          

aAdd(aSessao, {"Unidades",65,oFontSub,.T.,J95SQryUni(),;// Título da sessão do relatório  
                {"Unidade:"                 ,"NYJ","NYJ_UNIDAD","NYJ_UNIDAD","C",65  ,1000 ,oFontTit,oFontDesc,(nTamCarac*16),.T.},;
                {"Razão Social:"            ,"NYJ","NYJ_NOMEFT","NYJ_NOMEFT","C",65  ,1500 ,oFontTit,oFontDesc,(nTamCarac*16),.T.},;
                {"Tipo de Sociedade:"       ,"SX5","X5_DESCRI" ,"X5_DESCRI" ,"C",65  ,1000 ,oFontTit,oFontDesc,(nTamCarac*16),.T.},;
                {"Denom. Ant.:"             ,"NYJ","NYJ_DENOM" ,"RECNONYJ"  ,"M",65  ,1000 ,oFontTit,oFontDesc,(nTamCarac*16),.T.},;
                {"Data Constituição:"       ,"NYJ","NYJ_DTCONS","NYJ_DTCONS","D",65  ,1000 ,oFontTit,oFontDesc,(nTamCarac*16),.F.},;
                {"Inscr. Estadual:"         ,"NYJ","NYJ_INSEST","NYJ_INSEST","C",1000,1000 ,oFontTit,oFontDesc,(nTamCarac*14),.F.},;
                {"Inscr. Municipal:"        ,"NYJ","NYJ_INSMUN","NYJ_INSMUN","C",1700,1000 ,oFontTit,oFontDesc,(nTamCarac*15),.T.},;
                {"NIRE Matriz:"             ,"NYJ","NYJ_NIRE"  ,"NYJ_NIRE"  ,"C",65  ,1000 ,oFontTit,oFontDesc,(nTamCarac*16),.F.},;
                {"Alvará:"                  ,"NYJ","NYJ_ALVARA","NYJ_ALVARA","C",1000,1000 ,oFontTit,oFontDesc,(nTamCarac*14),.F.},;
                {"CNAE Principal:"          ,"NYJ","NYJ_CNAE"  ,"NYJ_CNAE"  ,"C",1700,1000 ,oFontTit,oFontDesc,(nTamCarac*15),.T.},;
                {"Logradouro:"              ,"NYJ","NYJ_LOGRAD","NYJ_LOGRAD","C",65  ,1000 ,oFontTit,oFontDesc,(nTamCarac*16),.T.},;
                {"Número:"                  ,"NYJ","NYJ_LOGNUM","NYJ_LOGNUM","C",65  ,1000 ,oFontTit,oFontDesc,(nTamCarac*16),.F.},;
                {"Complemento:"             ,"NYJ","NYJ_COMPLE","NYJ_COMPLE","C",1000,1000 ,oFontTit,oFontDesc,(nTamCarac*14),.F.},;
                {"Bairro:"                  ,"NYJ","NYJ_BAIRRO","NYJ_BAIRRO","C",1700,1000 ,oFontTit,oFontDesc,(nTamCarac*15),.T.},;
                {"Município:"               ,"NYJ","CC2_MUN"   ,"CC2_MUN"   ,"C",65  ,1000 ,oFontTit,oFontDesc,(nTamCarac*16),.F.},;
                {"CEP:"                     ,"NYJ","NYJ_CEP"   ,"NYJ_CEP"   ,"C",1000,1000 ,oFontTit,oFontDesc,(nTamCarac*14),.F.},;
                {"UF:"                      ,"NYJ","NYJ_ESTADO","NYJ_ESTADO","C",1700,1000 ,oFontTit,oFontDesc,(nTamCarac*15),.T.}})

aAdd(aSessao, {"Concessões",65,oFontSub,.T.,J95SConQry(),;// Título da sessão do relatório
                {"Número:"    	,"NWU","NWU_NUM"    ,"NWU_NUM"   ,"C",65   ,1000,oFontTit,oFontDesc,(nTamCarac*14),.F.},;
                {"Gênero:" 		,"NWV","NWV_DESC"   ,"NWV_DESC"  ,"C",1000 ,1000,oFontTit,oFontDesc,(nTamCarac*14),.F.},;
                {"Espécie:"  	,"NWX","NWX_DESC"   ,"NWX_DESC"  ,"C",1700 ,1000,oFontTit,oFontDesc,(nTamCarac*14),.T.},;
                {"Área:"  		,"NWY","NWY_DESC"   ,"NWY_DESC"  ,"C",65   ,1000,oFontTit,oFontDesc,(nTamCarac*14),.F.},;                
                {"Estado:"    	,"NWU","NWU_ESTADO" ,"NWU_ESTADO","C",1000 ,1000,oFontTit,oFontDesc,(nTamCarac*14),.F.},;                
                {"Município:"	,"CC2","CC2_MUN"    ,"CC2_MUN"   ,"C",1700 ,1000,oFontTit,oFontDesc,(nTamCarac*14),.T.},;
                {"Início:"   	,"NWU","NWU_DTINIO" ,"NWU_DTINIO","D",1000 ,1000,oFontTit,oFontDesc,(nTamCarac*14),.F.},;      
                {"Vencimento:"  ,"NWU","NWU_DTVENO" ,"NWU_DTVENO","D",1700 ,1000,oFontTit,oFontDesc,(nTamCarac*14),.T.}});

JRelatorio(aRelat,aCabec,aSessao,J095SQrPrin(cUser, cThread)) //Chamada da função de impressão do relatório em TMSPrinter

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J095SQrPrin(cUser, cThread)
Gera a query principal do relatório
 
Uso Geral.

@param cUser Usuario
@param cThread Seção

@Return cQuery Query principal do relatório

@author Wellington Coelho
@since 21/01/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J095SQrPrin(cUser, cThread)
Local cQuery := ""
Local nJ

cQuery := " SELECT NQ3001.NQ3_CUSER,NQ3001.NQ3_SECAO,NSZ001.NSZ_FILIAL,NSZ001.NSZ_COD,SA1001.A1_NOME,NSZ001.NSZ_NOMEFT,SX5001.X5_DESCRI, " 
cQuery += "  NSZ001.NSZ_DTCONS, NSZ001.NSZ_INSEST, NSZ001.NSZ_INSMUN, NSZ001.NSZ_NIRE, NSZ001.NSZ_ALVARA, "
cQuery += "  NSZ001.NSZ_CNAE, NSZ001.NSZ_LOGRAD, NSZ001.NSZ_LOGNUM, NSZ001.NSZ_COMPLE, NSZ001.NSZ_BAIRRO, "
cQuery += "  CC2001.CC2_MUN, NSZ001.NSZ_CEP, NSZ001.NSZ_ESTADO,NSZ001.NSZ_VLACAO, "
cQuery += "  NSZ001.NSZ_ULTCON, NSZ001.NSZ_ALTPOS, NSZ001.NSZ_OBJSOC, SX5001.X5_TABELA, NSZ001.D_E_L_E_T_, "
cQuery += "  CTO001.CTO_SIMB, NSZ001.NSZ_VLCAPI, CC2001.CC2_FILIAL, CTO001.CTO_FILIAL, NQ3001.D_E_L_E_T_, "
cQuery += "  NSZ001.R_E_C_N_O_ RECNONSZ "

cQuery += " FROM " + RetSqlName("NQ3") + " NQ3001 " 

cQuery += "  INNER JOIN "  + RetSqlName("NSZ") + " NSZ001 "
cQuery += "   ON ( NSZ001.D_E_L_E_T_ = ' ' )"
cQuery += "   AND ( NSZ001.NSZ_FILIAL = NQ3001.NQ3_FILORI )"
cQuery += "   AND ( NSZ001.NSZ_COD = NQ3001.NQ3_CAJURI )"

cQuery += "  LEFT OUTER JOIN " + RetSqlName("SA1") + " SA1001 "
cQuery += "   ON ( SA1001.D_E_L_E_T_ = ' ' )"
cQuery += "   AND ( SA1001.A1_FILIAL = '" + xFilial("SA1") + "')"
cQuery += "   AND ( SA1001.A1_COD = NSZ001.NSZ_CCLIEN ) "
cQuery += "   AND ( SA1001.A1_LOJA = NSZ001.NSZ_LCLIEN ) " 

cQuery += "  INNER JOIN "  + RetSqlName("SX5") + " SX5001 "
cQuery += "   ON ( SX5001.D_E_L_E_T_ = ' ' )"
cQuery += "   AND ( SX5001.X5_FILIAL = '" + xFilial("SX5") + "')"
cQuery += "   AND ( SX5001.X5_CHAVE = NSZ001.NSZ_CTPSOC ) "
cQuery += "   AND SX5001.X5_TABELA = 'J4' "

cQuery += "  LEFT OUTER JOIN "  + RetSqlName("CC2") + " CC2001 "
cQuery += "   ON ( CC2001.D_E_L_E_T_ = ' ' )"
cQuery += "   AND ( CC2001.CC2_FILIAL = '" + xFilial("CC2") + "')"
cQuery += "   AND ( CC2001.CC2_EST = NSZ001.NSZ_ESTADO) "
cQuery += "   AND ( CC2001.CC2_CODMUN = NSZ001.NSZ_CMUNIC ) "

cQuery += "  LEFT OUTER JOIN "  + RetSqlName("CTO") + " CTO001 "
cQuery += "   ON ( CTO001.D_E_L_E_T_ = ' ' )"
cQuery += "   AND ( CTO001.CTO_FILIAL = '" + xFilial("CTO") + "')"
cQuery += "   AND ( CTO001.CTO_MOEDA = NSZ001.NSZ_CMOCAP ) "

cQuery += " WHERE  NQ3001.D_E_L_E_T_= ' '"
cQuery += "   AND NQ3001.NQ3_FILIAL = '" + xFilial("NQ3") + "'"
cQuery += "   AND NQ3001.NQ3_SECAO = '" +cThread+ "'"
cQuery += "   AND NQ3001.NQ3_CUSER = '" +cUser+ "'"


cQuery += " ORDER BY NSZ001.NSZ_COD, NSZ001.NSZ_DTSOLI  " 

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} J95SQryEnv(cCajuri)
Gera a query do sub relatório de Responsaveis
 
Uso Geral. 

@param cQueryEnv Query do sub relatório de envolvidos

@Return cQueryEnv Query do sub relatório de envolvidos

@author Wellington Coelho
@since 21/01/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J95SQryEnv(cCajuri)
Local cQuery := ""

cQuery := " SELECT NT9001.NT9_CAJURI, NT9001.D_E_L_E_T_, NT9001.NT9_NOME, NT9001.NT9_CTPENV, NQA001.NQA_DESC, "
cQuery += "        NT9001.NT9_DTENTR, NT9001.NT9_DTSAID, NT9001.NT9_QTPARC, NT9001.NT9_PRECO, NT9001.NT9_PERCAC "
cQuery += "   FROM " + RetSqlName("NT9") + " NT9001 "
cQuery += "  INNER JOIN " + RetSqlName("NQA") + " NQA001 ON NT9001.NT9_CTPENV = NQA001.NQA_COD " 
cQuery += "  WHERE NT9001.NT9_CAJURI = '@#NSZ_COD#@' "
cQuery += "    AND NT9001.NT9_FILIAL = '@#NSZ_FILIAL#@' "
cQuery += "    AND NT9001.D_E_L_E_T_ = ' '"
cQuery += "  ORDER BY NQA001.NQA_DESC, NT9001.NT9_NOME  "
 
Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} J95SQryUni(cCajuri)
Gera a query do sub relatório de Unidades
 
Uso Geral.

@param cQueryUni Query do sub relatório de Unidades

@Return cQueryUni Query do sub relatório de Unidades

@author Wellington Coelho
@since 21/01/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J95SQryUni(cCajuri)
Local cQueryUni := ""
cQueryUni := " SELECT SX5001.X5_DESCRI, SX5001.X5_TABELA, CC2001.CC2_MUN, NYJ001.NYJ_INSEST, NYJ001.NYJ_ALVARA, " 
cQueryUni += "  NYJ001.NYJ_INSMUN, NYJ001.NYJ_CNAE, NYJ001.NYJ_NIRE, NYJ001.NYJ_LOGRAD, NYJ001.NYJ_LOGNUM, "
cQueryUni += "  NYJ001.NYJ_COMPLE, NYJ001.NYJ_BAIRRO, NYJ001.NYJ_CEP, NYJ001.NYJ_ESTADO, NYJ001.NYJ_NOMEFT, "
cQueryUni += "  NYJ001.NYJ_DTCONS, NYJ001.NYJ_CAJURI, NYJ001.D_E_L_E_T_, NYJ001.NYJ_UNIDAD, " 
cQueryUni += "  CC2001.CC2_FILIAL, NYJ001.R_E_C_N_O_ RECNONYJ "
cQueryUni += " FROM " + RetSqlName("NYJ") + " NYJ001 "

cQueryUni += "  INNER JOIN "  + RetSqlName("SX5") + " SX5001 "
cQueryUni += "   ON ( SX5001.D_E_L_E_T_ = ' ' )"
cQueryUni += "   AND ( SX5001.X5_FILIAL = '" + xFilial("SX5") + "')"
cQueryUni += "   AND ( SX5001.X5_CHAVE = NYJ001.NYJ_CTPSOC ) "
cQueryUni += "   AND SX5001.X5_TABELA='J4' "

cQueryUni += "  LEFT OUTER JOIN "  + RetSqlName("CC2") + " CC2001 "
cQueryUni += "   ON ( CC2001.D_E_L_E_T_ = ' ' )"
cQueryUni += "   AND ( CC2001.CC2_FILIAL = '" + xFilial("CC2") + "')"
cQueryUni += "   AND ( CC2001.CC2_EST = NYJ001.NYJ_ESTADO) "
cQueryUni += "   AND ( CC2001.CC2_CODMUN = NYJ001.NYJ_CMUNIC ) " 

cQueryUni += " WHERE  NYJ001.NYJ_CAJURI = '@#NSZ_COD#@' " 
cQueryUni += "  AND NYJ001.D_E_L_E_T_=' ' "
cQueryUni += " ORDER BY NYJ001.NYJ_UNIDAD

Return cQueryUni 

//-------------------------------------------------------------------
/*/{Protheus.doc} JRelatorio(aRelat,aCabec,aSessao,cQuery)
Executa a query principal e inicia a impressão do relatório.
Ferramenta TMSPrinter
Uso Geral.

@param aRelat  Dados do título do relatório
@param aCabec  Dados do cabeçalho do relatório
@param aSessao Dados do conteúdo do relatório
@param cQuery  Query que será executada

@Return nil

@author Jorge Luis Branco Martins Junior
@since 07/01/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JRelatorio(aRelat,aCabec,aSessao,cQuery)
Local cNomeRel  := AllTrim(aRelat[1]) //Nome do Relatório
Local lHori     := .F.
Local lQuebPag  := .F.
Local lValor    := .F.
Local lTitulo   := .T. 
Local lLinTit   := .F.
Local lInicio   := .T.  // Inicio da impressão
Local lUltSes   := .T.
Local nI        := 0    // Contador
Local nJ        := 0    // Contador
Local nX        := 0    // Contador
Local nLin      := 0    // Linha Corrente
Local nLinCalc  := 0    // Contator de linhas - usada para os cálculos de novas linhas
Local nLinCalc2 := 0
Local nLinFinal := 0
Local oPrint    := Nil
Local aDados    := {}
Local cFilePrint:= ""
Local TMP       := GetNextAlias()

oPrint := FWMsPrinter():New( cNomeRel, IMP_PDF,,, .T.,,, "PDF" ) // Inicia o relatório

cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),TMP,.T.,.T.)

If (TMP)->(!EOF())
	While (TMP)->(!EOF())

		oPrint:EndPage() // Se for um novo assunto jurídico, encerra a página atual
		ImpCabec(@oPrint, @nLin, aRelat, aCabec) // Cria um novo cabeçalho
		nLinCalc := nLin // Inicia o controle das linhas impressas
		lTitulo := .T. // Indica que o título pode ser impresso 
		lLinTit := .F. // Essa variável indica que a linha onde será impresso o título dos campos já foi definida e não será mais alterada

		For nI := 1 To Len(aSessao) // Inicia a impressão de cada sessão do relatório
			
			lValor := .F.
			lHori  := aSessao[nI][4]
			
			If !Empty(aSessao[nI][5]) // Nessa posição é indicada a query de um subreport
				JImpSub(aSessao[nI][5], TMP, aSessao[nI],@nLinCalc,@lQuebPag, aRelat, aCabec, @oPrint, @nLin, @lTitulo, @lLinTit) // Imprime os dados do subreport
			Else

				nLinCalc2 := nLinCalc // Backup da próxima linha a ser usada, pois na função JDadosCpo abaixo a variavel tem seu conteúdo alterado para
				                      // que seja realizada uma simulação das linhas usadas para impressão do conteúdo. 

				nLinFinal := 0 // Limpa a variável

				For nJ := 6 to Len(aSessao[nI]) // Lê as informações de cada campo a ser impresso. O contador começa em 6 pois é a partir dessa posição que estão as informações sobre o campo
					cTabela  := aSessao[nI][nJ][2] //Tabela
					cCpoTab  := aSessao[nI][nJ][3] //Nome do campo na tabela
					cCpoQry  := aSessao[nI][nJ][4] //Nome do campo na query
					cTipo    := aSessao[nI][nJ][5] //Tipo do campo
					cValor := JTrataVal(cTabela,cCpoTab,cCpoQry,cTipo,TMP,,.F.) // Retorna o conteúdo/valor a ser impresso. Chama essa função para tratar o valor caso seja um memo ou data
					If !lValor .And. !Empty(AllTrim(cValor))
						lValor := .T.
					EndIf
					aAdd(aDados,JDadosCpo(aSessao[nI][nJ],cValor,@nLinCalc,@lQuebPag)) // Título e conteúdo de cada campo são inseridos do array com os dados para serem impressos abaixo
				Next 
	
				nLinCalc := nLinCalc2 // Retorno do valor original da variável
				
				If nI > 1 // Inclui uma linha em branco no final de cada sessão do relatório principal, desde que não seja a primeira sessão 
					nLin += nSalto
				EndIf		
				
				If lTitulo .And. !Empty(aSessao[nI][1])
					If (nLin + 80) >= nFimL // Verifica se o título da sessão cabe na página
						oPrint:EndPage() // Se for maior, encerra a página atual
						ImpCabec(@oPrint, @nLin, aRelat, aCabec) // Cria um novo cabeçalho
						nLinCalc := nLin // Inicia o controle das linhas impressas
						lTitulo := .T. // Indica que o título pode ser impresso 
						lLinTit := .F. // Essa variável indica que a linha onde será impresso o título dos campos já foi definida e não será mais alterada
					EndIf
					If lValor // Se existir valor a ser impresso na sessão imprime o título da sessão.
						JImpTitSes(@oPrint, @nLin, @nLinCalc, aSessao[nI]) //Imprime o título da sessão no relatório
					EndIf
				EndIf
				
				If !lHori // Caso a impressão dos títulos seja na vertical - Todos os títulos na mesma linha e os conteúdos vem em colunas abaixo dos títulos (Ex: Relatório de andamentos)
					// Os títulos devem ser impressos
					lTitulo := .T. // Indica que o título pode ser impresso 
					lLinTit := .F. // Essa variável indica que a linha onde será impresso o título dos campos já foi definida e não será mais alterada
				EndIf
				
				//Imprime os campos do relatório
				JImpRel(aDados,@nLin,@nLinCalc,@oPrint, @nLinFinal,lHori, @lTitulo, @lLinTit, aRelat,aCabec)
				
				//Limpa array de dados
				aSize(aDados,0)
				aDados := {}
	
				If nLinFinal > 0
					nLinCalc := nLinFinal //Indica a maior refência de uso de linhas para que sirva como referência para começar a impressão do próximo registro
				EndIf
				
				nLinFinal := 0 // Limpa a variável
				
				nLin := nLinCalc//+nSalto //Recalcula a linha de referência para impressão

			EndIf

		Next

		oPrint:Line( nLin, nColIni, nLin, nColFim ) // Imprime uma linha na horizontal no relatório
		oPrint:Line( nLin, nColIni, nLin, nColFim ) // Imprime uma linha na horizontal no relatório
		
		nLin += nSalto //Adiciona uma linha em branco após a linha impressa
		nLinCalc := nLin
		
		(TMP)->(DbSkip())
	Enddo

	(TMP)->(dbCloseArea())

	aSize(aDados,0)  //Limpa array de dados
	aSize(aRelat,0)  //Limpa array de dados do relatório
	aSize(aCabec,0)  //Limpa array de dados do cabeçalho do relatório
	aSize(aSessao,0) //Limpa array de dados das sessões do relatório

	oPrint:EndPage() // Finaliza a página

	oPrint:CFILENAME  := AllTrim(cNomeRel) + '-' + SubStr(AllTrim(Str(ThreadId())),1,4) + RetCodUsr() + StrTran(Time(),':','') + '.rel'
	oPrint:CFILEPRINT := oPrint:CPATHPRINT + oPrint:CFILENAME
	oPrint:Print()

	FErase(oPrint:CFILEPRINT)

EndIf
Return(Nil)

//-------------------------------------------------------------------
/*/{Protheus.doc} ImpCabec(oPrint, nLin, aRelat, aCabec)
Imprime cabeçalho do relatório
 
Uso Geral.

@param oPrint  Objeto do Relatório (TMSPrinter)
@param nLin    Linha Corrente
@param aRelat  Dados do título do relatório
@param aCabec  Dados do cabeçalho do relatório

@Return nil

@author Jorge Luis Branco Martins Junior
@since 07/01/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ImpCabec(oPrint, nLin, aRelat, aCabec)
Local cTit       := aRelat[1] // Título
Local nColTit    := aRelat[2] // Posição da Título
Local oFontTit   := aRelat[3] // Fonte do Título
Local cTitulo    := ""
Local cValor     := ""
Local nPosTit    := 0
Local nPosValor  := 0
Local nSaltoCabe := 30
Local nI         := 0
Local oFontTit
Local oFontValor 
Local oFontRoda  := TFont():New("Arial",,-8,,.F.,,,,.T.,.F.) // Fonte usada no Rodapé

oPrint:SetPortrait()   // Define a orientação do relatório como retrato (Portrait).

oPrint:SetPaperSize(9) //A4 - 210 x 297 mm

// Inicia a impressao da pagina
oPrint:StartPage()
oPrint:Say( nFimL, nColFim - 100, alltochar(oPrint:NPAGECOUNT), oFontRoda )
oPrint:Line( nSaltoCabe, nColIni, nSaltoCabe, nColFim ) // Imprime uma linha na horizontal no relatório
oPrint:Line( nSaltoCabe, nColIni, nSaltoCabe, nColFim ) // Imprime uma linha na horizontal no relatório
nLin := 90

// Imprime o cabecalho
oPrint:Say( nLin, nColTit, cTit, oFontTit )

//nLin += nSaltoCabe // Espaço para que o cabeçalho fique um pouco abaixo do Título do Relatório 

If Len(aCabec) > 0
	For nI := 1 to Len(aCabec)
		cTitulo    := aCabec[nI][1] // Título
		cValor     := aCabec[nI][2] // Conteúdo
		nPosValor  := aCabec[nI][3] // Posição do conteúdo (considere 20,5 para cada caractere do título, ou seja se o título tiver 6 caracteres indique 6x20,5 = 123. Indique esse número para todos os itens do cabeçalho, para que todos tenham o mesmo alinhamento. Para isso considere sempre a posição da maior descrição)
		oFontTit   := aCabec[nI][4] // Fonte do título
		oFontValor := aCabec[nI][5] // Fonte do conteúdo
		oPrint:Say( nLin += nSaltoCabe, 070                        , cTitulo + ":" , oFontTit   ) //Imprime o Título
		oPrint:Say( nLin              , nPosValor + (nTamCarac * 4), cValor        , oFontValor ) //Imprime o Conteúdo - Esse (nTamCarac * 4) é para dar um espaço de 4 caracteres a mais do que o tamanho da descrição
	Next
EndIf

nLin+= nSaltoCabe // Inclui duas linhas em branco após a impressão do cabeçalho
oPrint:Line( nLin, nColIni, nLin, nColFim ) // Imprime uma linha na horizontal no relatório
oPrint:Line( nLin, nColIni, nLin, nColFim ) // Imprime uma linha na horizontal no relatório

nLin+=40 //Recalcula a linha de referência para impressão

Return nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JTrataVal(cTabela,cCpoTab,cCpoQry,cTipo,TMP,SUB,lSub)
Trata os tipos de campos e imprime os valores
 
Uso Geral.

@param cTabela Nome da tabela
@param cCpoTab Nome do campo na tabela
@param cCpoQry Nome do campo na query
@param cTipo   Tipo do campo
@param TMP     Alias aberto da query principal
@param SUB     Alias aberto da query do sub relatório que esta sendo impresso
@param lSub    Indica se é um sub relatório

@return cValor Valor do campo na Query

@author Jorge Luis Branco Martins Junior
@since 15/01/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JTrataVal(cTabela,cCpoTab,cCpoQry,cTipo,TMP,SUB,lSub)
Local cValor := ""
Local cPicture := JURX3INFO(cCpoTab,"X3_PICTURE")
Local lPicture := Iif(Empty(cPicture),.F.,.T.)

If lSub
	If cTipo == "D" // Tipo do campo
		TCSetField(SUB, cCpoQry 	, "D") //Muda o tipo do campo para data.
		cValor   := AllTrim(AllToChar((SUB)->&(cCpoQry))) //Conteúdo a ser gravado
	ElseIf cTipo == "M"
		DbSelectArea(cTabela)
		(cTabela)->(dbGoTo((SUB)->&(cCpoQry))) // Esse seek é para retornar o valor de um campo MEMO
		cValor := AllTrim(AllToChar((cTabela)->&(cCpoTab) )) //Retorna o valor do campo
	ElseIf cTipo == "O" // Lista de opções
		cValor := JTrataCbox( cCpoTab, AllTrim(AllToChar((SUB)->&(cCpoQry))) ) //Retorna o valor do campo
	ElseIf cTipo == "N"
		TcSetField(SUB, cCpoQry, 'N', TamSX3(cCpoTab)[1], TamSX3(cCpoTab)[2] )
		If lPicture
			cValor   := TRANSFORM((SUB)->&(cCpoQry), cPicture)
			cValor   := AllTrim(CVALTOCHAR(cValor)) //Conteúdo a ser gravado
		Else
			cValor := AllTrim(CVALTOCHAR((SUB)->&(cCpoQry)))
		EndIf
	Else
		cValor := AllTrim(AllToChar((SUB)->&(cCpoQry)))
	EndIf
Else 
	If cTipo == "D" // Tipo do campo
		TCSetField(TMP, cCpoQry 	, "D") //Muda o tipo do campo para data.
		cValor   := AllTrim(AllToChar((TMP)->&(cCpoQry))) //Conteúdo a ser gravado
	ElseIf cTipo == "M"
		DbSelectArea(cTabela)
		(cTabela)->(dbGoTo((TMP)->&(cCpoQry))) // Esse seek é para retornar o valor de um campo MEMO
		cValor := AllTrim(AllToChar((cTabela)->&(cCpoTab) )) //Retorna o valor do campo
	ElseIf cTipo == "O" // Lista de opções
		cValor := JTrataCbox( cCpoTab, AllTrim(AllToChar((TMP)->&(cCpoQry))) ) //Retorna o valor do campo
	ElseIf cTipo == "N"
		TcSetField(TMP, cCpoQry, 'N', TamSX3(cCpoTab)[1], TamSX3(cCpoTab)[2] )
		If lPicture
			cValor   := TRANSFORM((TMP)->&(cCpoQry), cPicture)
			cValor   := AllTrim(CVALTOCHAR(cValor)) //Conteúdo a ser gravado
		Else
			cValor := AllTrim(CVALTOCHAR((TMP)->&(cCpoQry)))
		EndIf
	Else
		cValor := AllTrim(AllToChar((TMP)->&(cCpoQry)))
	EndIf
EndIf

Return cValor

//-------------------------------------------------------------------
/*/{Protheus.doc} JImpSub(cQuerySub, TMP, aSessao, nLinCalc,lQuebPag, aRelat, aCabec, oPrint, nLin, lTitulo, lLinTit)
Imprime o sub relatório
 
Uso Geral.

@param cQuerySub  Query do sub Relatório
@param TMP         Alias aberto da query principal 
@param aSessao    Dados do conteúdo do relatório
@param nLinCalc   Variável de cálculo de linhas
@param lQuebPag   Indica se deve existir quebra de pagina
@param aRelat     Dados do título do relatório
@param aCabec     Dados do cabeçalho do relatório
@param oPrint     Objeto do Relatório (TMSPrinter)
@param nLin       Linha Corrente
@param lTitulo    Indica se o titulo de ser impresso
@param lLinTit    Indica se a linha onde será impresso o titulo foi definida 

@return nil

@author Jorge Luis Branco Martins Junior
@since 18/01/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JImpSub(cQuerySub, TMP, aSessao, nLinCalc,lQuebPag, aRelat, aCabec, oPrint, nLin, lTitulo, lLinTit, lUltSes)
Local nI , nJ
Local xValor       // Valor do campo
Local nConta       := 0
Local nLinFinal    := 0
Local cParam       := ""
Local cValor       := ""
Local cHeadAgrup   := ""
Local cVar         := ""  // CAMPO
Local lTitSes      := .F. // Indica se já imprimiu o título da sessão
//Local lHeaderAgrup := .F. // Indica se contém agrupamentos de informações
Local aDados       := {}
Local cTitSes      := aSessao[1]
Local lHori        := aSessao[4]
//Local lIncLin      := aSessao[6] //Indica se deve incluir linha antes da impressão da sessão - Usado para sessões de totalizadores
Local cTxt         := cQuerySub
Local SUB          := GetNextAlias()

While RAT("#@", cTxt) > 0 // Substitui os nomes dos campos passados na query por seus respectivos valores
	cVar     := SUBSTR(cTxt,AT("@#", cTxt) + 2,AT("#@", cTxt) - (AT("@#", cTxt) + 2))
	xValor   := (TMP)->(FieldGet(FieldPos(cVar)))
	cTxt     := SUBSTR(cTxt, 1,AT("@#", cTxt)-1) + ALLTRIM(xValor) + SUBSTR(cTxt, AT("#@", cTxt)+2)
End

cQuerySub := cTxt
cQuerySub := ChangeQuery(cQuerySub)
DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuerySub),SUB,.T.,.T.)

lUltSes := .F.

If (SUB)->(!EOF()) //.And. lIncLin
	If nLin+80 >= nFimL // Verifica se a linha corrente é maior que linha final permitida por página
		oPrint:EndPage() // Se for maior, encerra a página atual
		ImpCabec(@oPrint, @nLin, aRelat, aCabec) // Cria um novo cabeçalho
		nLinCalc := nLin // Inicia o controle das linhas impressas
		lTitulo := .T. // Indica que o título pode ser impresso 
		lLinTit := .F. // Essa variável indica que a linha onde será impresso o título dos campos já foi definida e não será mais alterada
	EndIf
	oPrint:Line( nLin, nColIni, nLin, nColFim ) // Imprime uma linha na horizontal no relatório
	oPrint:Line( nLin, nColIni, nLin, nColFim ) // Imprime uma linha na horizontal no relatório
	nLin += 30 //Adiciona uma linha em branco após a linha impressa
	nLinCalc := nLin
EndIf

While (SUB)->(!EOF())
	//lHeaderAgrup := Iif(cTitSes $ (STR0017+"|"+STR0018+"|"+STR0019+"|"+STR0020)/*"Garantias|Alvarás|Custas|Detalhamento Envolvidos"*/,.T.,.F.) //Indica se contém agrupamentos de informações
	lUltSes := .T. //Indica que a sessão atual tem registros - Usada na construção da próxima sessão
	If nLin+80 >= nFimL // Verifica se a linha corrente é maior que linha final permitida por página
		oPrint:EndPage() // Se for maior, encerra a página atual
		ImpCabec(@oPrint, @nLin, aRelat, aCabec) // Cria um novo cabeçalho
		nLinCalc := nLin // Inicia o controle das linhas impressas
		lTitulo := .T. // Indica que o título pode ser impresso 
		lLinTit := .F. // Essa variável indica que a linha onde será impresso o título dos campos já foi definida e não será mais alterada
	EndIf
		//nLin += nSalto
		nLinCalc := nLin
		nLinCalc2 := nLinCalc // Backup da próxima linha a ser usada, pois na função JDadosCpo abaixo a variavel tem seu conteúdo alterado para
		                      // que seja realizada uma simulação das linhas usadas para impressão do conteúdo. 
		
		For nJ := 6 to Len(aSessao) // Lê as informações de cada campo a ser impresso. O contador começa em 7 pois é a partir dessa posição que estão as informações sobre o campo
			
			nLinFinal := 0 // Limpa a variável
						
			cTabela  := aSessao[nJ][2] //Tabela
			cCpoTab  := aSessao[nJ][3] //Nome do campo na tabela
			cCpoQry  := aSessao[nJ][4] //Nome do campo na query
			cTipo    := aSessao[nJ][5] //Tipo do campo
			cValor   := JTrataVal(cTabela,cCpoTab,cCpoQry,cTipo,,SUB,.T.) // Retorna o conteúdo/valor a ser impresso. Chama essa função para tratar o valor caso seja um memo ou data
			
			/*If lHeaderAgrup
				lHeaderAgrup := .F.
				If Empty(cHeadAgrup) .Or. AllTrim(cHeadAgrup) <> AllTrim(cValor)
					cHeadAgrup := cValor
					aAdd(aDados,JDadosCpo(aSessao[nJ],cValor,@nLinCalc,@lQuebPag)) // Título e conteúdo de cada campo são inseridos do array com os dados para serem impressos abaixo
				EndIf
			Else*/
				aAdd(aDados,JDadosCpo(aSessao[nJ],cValor,@nLinCalc,@lQuebPag)) // Título e conteúdo de cada campo são inseridos do array com os dados para serem impressos abaixo
			//EndIf
		Next
		
		nLinCalc := nLinCalc2 // Retorno do valor original da variável

		If lTitulo .And. (!Empty(cTitSes) .And. !(cTitSes $ "Env|TotalPed|TotalCus|TotalGar")) // As sessões indicadas na condição não terão seus títulos impressos
			If (nLin + 80) >= nFimL // Verifica se o título da sessão cabe na página
				oPrint:EndPage() // Se for maior, encerra a página atual
				ImpCabec(@oPrint, @nLin, aRelat, aCabec) // Cria um novo cabeçalho
				nLinCalc := nLin // Inicia o controle das linhas impressas
				lTitulo := .T. // Indica que o título pode ser impresso 
				lLinTit := .F. // Essa variável indica que a linha onde será impresso o título dos campos já foi definida e não será mais alterada
			EndIf
			If !lTitSes
				JImpTitSes(@oPrint, @nLin, @nLinCalc, aSessao) //Imprime o título da sessão no relatório
				lTitSes := .T.
			EndIf
		EndIf

		If !lHori // Caso a impressão dos títulos seja na vertical - Todos os títulos na mesma linha e os conteúdos vem em colunas abaixo dos títulos (Ex: Relatório de andamentos)
			// Os títulos devem ser impressos
			lTitulo := .T. // Indica que o título pode ser impresso 
			lLinTit := .F. // Essa variável indica que a linha onde será impresso o título dos campos já foi definida e não será mais alterada
		EndIf

//		If cTitSes $ "Env|"+STR0011/*Pedidos*/+"|"+STR0010/*Custas*/ .And. nConta > 0 // Sessões que são na vertical e aparecem o título somente no topo uma única vez, e não registro a registro 
//			lTitulo := .F.
//			lLinTit := .T.
//		Else
			nConta  := 1
//		EndIf

		//Imprime os campos do relatório
		JImpRel(aDados,@nLin,@nLinCalc,@oPrint, @nLinFinal,lHori, @lTitulo, @lLinTit, aRelat,aCabec)
		
		//Limpa array de dados
		aSize(aDados,0)
		aDados := {}

		If nLinFinal > 0
			nLinCalc := nLinFinal //Indica a maior refência de uso de linhas para que sirva como referência para começar a impressão do próximo registro
		EndIf
		
		nLinFinal := 0 // Limpa a variável
		
		nLin := nLinCalc
	
	(SUB)->(DbSkip())
End

aSize(aDados,0)

(SUB)->(dbCloseArea())

Return nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JDadosCpo(aSessao, cValor, nLinCalc, lQuebPag)
Função para montar array com as descrições e conteúdos dos campos que serão impressos, 
assim como suas coordenadas, fontes e quebra de linha após a impressão de cada campo. 
 
Uso Geral.

@param aSessao  Dados do conteúdo do relatório
@param cValor   Conteúdo do campo que será impresso
@param nLinCalc Variável de cálculo de linhas
@param lQuebPag Indica se deve existir quebra de pagina

@return aDados Array com a Sessão formatada

@author Jorge Luis Branco Martins Junior
@since 18/01/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JDadosCpo(aSessao, cValor, nLinCalc, lQuebPag)
Local aDados := {}
Local cTitulo := ""
Local nPosTit := 0
Local oFontTit
Local cTabela := ""
Local cCpoTab := ""
Local cCpoQry := ""
Local cTipo   := ""
Local nPos := 0
Local nQtdCar := 0
Local oFontVal
Local nPosValor := 0
Local lQuebLin := .F.

cTitulo  := aSessao[1] //Título da Coluna
nPosTit  := aSessao[6] //Indica a coordenada horizontal em pixels ou caracteres
oFontTit := aSessao[8] //Fonte do título
nPos     := aSessao[6] //Indica a coordenada horizontal para imprimir o valor do campo
nQtdCar  := aSessao[7] //Quantidade de caracteres para que seja feita a quebra de linha
oFontVal := aSessao[9] //Fonte usada para impressão do conteúdo
nPosValor:= aSessao[10] //Fonte usada para impressão do conteúdo
lQuebLin := aSessao[11] //Indica se deve existir a quebra de linha

If !lQuebPag // Verifica se será necessária quebra de página para essa sessão
	lQuebPag := ((Int((Len(cValor)/nQtdCar) + 1) * nSalto) + nLinCalc) > nFimL
	nLinCalc += (Int((Len(cValor)/nQtdCar) + 1) * nSalto) // Indica a linha que será usada para cada valor quando forem impressos - Usado apenas para uma simulação.
EndIf

aDados := {cTitulo, nPosTit, oFontTit, cValor, nQtdCar, oFontVal, nPos, nPosValor, lQuebLin}

Return aDados

//-------------------------------------------------------------------
/*/{Protheus.doc} JImpRel(aDados, nLin, nLinCalc, oPrint, nLinFinal, lHori, lTitulo, lLinTit, aRelat, aCabec, lSalta)
Função que trata as quebras de pagina e imprime as Sessões na vertical e horizontal 
 
Uso Geral.

@param aDados    Array com a Sessão formatada
@param nLin      Linha Corrente
@param nLinCalc  Variável de cálculo de linhas
@param oPrint    Objeto do Relatório (TMSPrinter)
@param nLinFinal Ultima linha que tem conteúdo impresso 
@param lHori     Indica se impressão será na horizontal ou vertical
@param lTitulo   Indica se o titulo deve ser impresso
@param lLinTit   Indica se a linha onde será impresso o titulo foi definida
@param aRelat    Dados do título do relatório
@param aCabec    Dados do cabeçalho do relatório 
@param lSalta    Indica se precisa continuar a impressão do conteúdo atual na próxima página

@return nil

@author Jorge Luis Branco Martins Junior
@since 18/01/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JImpRel(aDados, nLin, nLinCalc, oPrint, nLinFinal, lHori, lTitulo, lLinTit, aRelat, aCabec, lSalta, lRecursivo)
Local nJ, nX
Local lQuebLin  := .F.
Local lImpTit   := .T.
Local cTitulo   := ""
Local cValor    := ""
Local nPosTit   := 0
Local nPos      := 0
Local nQtdCar   := 0
Local nPosValor := 0
Local nLinTit   := 0
Local nForTo    := 0
Local nLinAtu   := 0
Local aSobra    := aClone(aDados)
Local oFontTit
Local oFontVal

Default lSalta  := .F.
Default lHori   := .T.
Default lRecursivo := .F.

If lRecursivo
	aSobra[4] := ""
Else
	aEval(aSobra,{|x| x[4] := ""}) // Limpa a posição de conteúdo/valor dos campos no array de sobra, pois ele é preenchido com os dados do array aDados. Limpa para que seja preenchido com o conteúdo da sobra.
EndIf

If lSalta // Se for continuação de impressão do conteúdo que não coube na página anterior 
	lImpTit := .F. // Indica que os títulos não precisam ser impressos
	lSalta  := .F. // Limpa variável
EndIf

For nJ := 1 to Len(aDados)

If lRecursivo
	cTitulo  := aDados[1] //Título da Coluna
	nPosTit  := aDados[2] //Indica a coordenada horizontal em pixels ou caracteres
	oFontTit := aDados[3] //Fonte do título
	cValor   := aDados[4] //Valor a ser impresso
	nQtdCar  := aDados[5] //Quantidade de caracteres para que seja feita a quebra de linha
	oFontVal := aDados[6] //Fonte usada para impressão do conteúdo
	nPos     := aDados[7] //Indica a coordenada horizontal para imprimir o valor do campo
	nPosValor:= aDados[8] + nPos //Indica a coordenada horizontal para imprimir o valor do campo
	lQuebLin := aDados[9] // Indica se deve existir quebra de linha após a impressão do campo
Else
	cTitulo  := aDados[nJ][1] //Título da Coluna
	nPosTit  := aDados[nJ][2] //Indica a coordenada horizontal em pixels ou caracteres
	oFontTit := aDados[nJ][3] //Fonte do título
	cValor   := aDados[nJ][4] //Valor a ser impresso
	nQtdCar  := aDados[nJ][5] //Quantidade de caracteres para que seja feita a quebra de linha
	oFontVal := aDados[nJ][6] //Fonte usada para impressão do conteúdo
	nPos     := aDados[nJ][7] //Indica a coordenada horizontal para imprimir o valor do campo
	nPosValor:= aDados[nJ][8] + nPos //Indica a coordenada horizontal para imprimir o valor do campo
	lQuebLin := aDados[nJ][9] // Indica se deve existir quebra de linha após a impressão do campo
EndIf
If cTitulo == "Nome Fantasia:"
	lTitulo := .T.
EndIf
If cTitulo == "Unidade:"
	cValor := JTpUni(cValor)
EndIf
If cTitulo == "Ult. Consolidação:"
	lTitulo := .T.
EndIf

	If lHori// Impressão na horizontal -> título e descrição na mesma linha (Ex: Data: 01/01/2016)
		If lImpTit
			nLinTit  := nLin
			nLinCalc := nLin
			oPrint:Say( nLinTit, nPosTit, cTitulo, oFontTit)// Imprime os títulos das colunas
		EndIf
	Else // Impressão na vertical -> Todos os títulos na mesma linha e os conteúdos vem em colunas abaixo dos títulos (Ex: Data
	     //                                                                                                                01/01/2016 )
		
		If !Empty(cTitulo) .And. lImpTit // Essa variável indica se deve imprimir o título dos campos - Será .F. somente quando ocorrer quebra de um conteúdo em mais de uma página (lSalta == .T.).
			If !lLinTit // Como a linha onde será impresso o título dos campos ainda não foi definida entrará nessa condição
				nLinTit  := nLin
				nLin     += nSalto
				nLinCalc := nLin
				lLinTit := .T. // Indica que a linha onde será impresso o título dos campos já foi definida e não será mais alterada
			EndIf
			
			If lTitulo // Indica que o título pode ser impresso
				oPrint:Say( nLinTit, nPosTit, cTitulo, oFontTit)// Imprime os títulos das colunas
				
				lTitulo := Len(aDados) <> nJ // Enquanto estiver preenchendo os títulos indica .T., para que os outros títulos sejam impressos. 
				                             // Após o preenchimento do último título indica .F., não premitindo mais a impressão dos títulos nessa página.
				                             
				// Deve imprimir apenas uma vez por página para que a letra não fique mais grossa.
				// Se não tiver esse tratamento a impressão será feita várias vezes sobre a mesma palavra devido as condições do laço, 
				// fazendo com que a grossura das letras nas palavras aumente e isso atrapalha.
				
			EndIf
		EndIf
		nPosValor := nPosTit // Indica que a posição (coluna) do conteúdo/valor a ser impresso é a mesma que foi impresso o titulo, ou seja, o conteúdo/valor ficará logo abaixo do título
	EndIf

	nLinAtu := nLinCalc // Controle de linhas usadas para imprimir o conteúdo atual

	JImpLin(@oPrint,@nLinAtu,nPosValor,cValor,oFontVal,nQtdCar,@aSobra[nJ], @lSalta, lImpTit) //Imprime as linhas com os conteúdos/valores

	// Verifica qual campo precisou de mais linhas para ser impresso
	// para usar esse valor como referência para começar a impressão do próximo registro
	If nLinAtu > nLinFinal
		nLinFinal := nLinAtu
	EndIf

	If lSalta .And. lQuebLin // Se precisa continuar a impressão do conteúdo atual na próxima página 
		oPrint:EndPage() // Finaliza a página atual
		ImpCabec(@oPrint, @nLin, aRelat, aCabec) // Cria um novo cabeçalho na próxima página
		nLinCalc  := nLin // Inicia o controle das linhas a serem impressas
		nLinAtu   := nLinCalc // Atualiza variável linha atual
		lQuebPag  := .F. // Indica que não é necessário ocorrer a quebra de pagina, pois já está sendo quebrada nesse momento.
		lTitulo   := .T. // Indica que o título pode ser impresso 
		lLinTit   := .F. // Indica que a linha de impressão do título precisa ser definida, pois iniciará uma nova linha.
		nLinFinal := 0 // Limpa variável de controle da última linha impressa.
		
		// Imprime o restante do conteúdo que não coube na página anterior.
		JImpRel(aSobra,@nLin,@nLinCalc,@oPrint, @nLinFinal,lHori, @lTitulo, @lLinTit, aRelat,aCabec, @lSalta)
		aEval(aSobra,{|x| x[4] := ""})
	EndIf

	If lQuebLin // Indica que é necessária quebra de linha, ou seja, o próximo campo será impresso na próxima linha
		If nLinFinal >= nLin // Se a próxima linha a ser impressa (nLin) for menor que a última linha que tem conteúdo impresso (nLinFinal)
			nLin     := nLinFinal // Deve-se indicar a maior referência
		Else
			nLin     += nSalto // Caso contrário, pule uma linha.
		EndIf
		
		If nLin >= nFimL
			oPrint:EndPage() // Se for maior, encerra a página atual
			ImpCabec(@oPrint, @nLin, aRelat, aCabec) // Cria um novo cabeçalho
			nLinCalc := nLin // Inicia o controle das linhas impressas
			lTitulo := .T. // Indica que o título pode ser impresso 
			lLinTit := .F. // Indica que a linha de impressão do título precisa ser definida, pois iniciará uma nova linha.
			nLinFinal := 0 // Limpa variável de controle da última linha impressa.
		Else
			nLinTit  := nLin // Recebe a próxima linha disponível para impressão do título
			nLinCalc := nLin // Atualiza variável de cálculo de linhas
			lLinTit  := .F.  // Indica que a linha de impressão do título precisa ser definida, pois iniciará uma nova linha.
		EndIf
	EndIf
	If lRecursivo
		Exit
	EndIf
Next nJ

If lSalta // Se precisa continuar a impressão do conteúdo atual na próxima página 
	oPrint:EndPage() // Finaliza a página atual
	ImpCabec(@oPrint, @nLin, aRelat, aCabec) // Cria um novo cabeçalho na próxima página
	nLinCalc  := nLin // Inicia o controle das linhas a serem impressas
	nLinAtu   := nLinCalc // Atualiza variável linha atual
	lQuebPag  := .F. // Indica que não é necessário ocorrer a quebra de pagina, pois já está sendo quebrada nesse momento.
	lTitulo   := .T. // Indica que o título pode ser impresso 
	lLinTit   := .F. // Indica que a linha de impressão do título precisa ser definida, pois iniciará uma nova linha.
	nLinFinal := 0 // Limpa variável de controle da última linha impressa.
	
	// Imprime o restante do conteúdo que não coube na página anterior.
	JImpRel(aSobra,@nLin,@nLinCalc,@oPrint, @nLinFinal,lHori, @lTitulo, @lLinTit, aRelat,aCabec, @lSalta)
EndIf

aSize(aSobra,0)

Return nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JImpLin(oPrint, nLinAtu, nPosValor, cTexto, oFontVal, nQtdCar, aSobra, lSalta, lImpTit)
Função para montar array de titulos das colunas
 
Uso Geral.

@param oPrint    Objeto do Relatório (TMSPrinter)
@param nLinAtu   Linha onde será impresso a próxima informação
@param nPosValor Posição do conteúdo
@param cTexto    Conteúdo completo de cada coluna
@param oFontVal  Fonte usada para impressão do conteúdo
@param nQtdCar   Quantidade de caracteres para que seja feita a quebra de linha
@param aSobra    Array com o valor que não coube em alguma das colunas da página anterior, e falta ser impresso
@param lSalta    Indica se precisa continuar a impressão do conteúdo atual na próxima página
@param lImpTit   Indica se o título precisa ser impresso

@return nil

@author Jorge Luis Branco Martins Junior
@since 18/01/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JImpLin(oPrint, nLinAtu, nPosValor, cTexto, oFontVal, nQtdCar, aSobra, lSalta, lImpTit)
Local nRazao    := oPrint:GetTextWidth( "oPrint:nPageWidth", oFontVal )
Local nTam      := (nRazao * nQtdCar) / 350
Local aCampForm := {} // Array com cada palavra a ser escrita.
Local cValor    := ""
Local cValImp   := "" // Valor impresso
Local nX        := 0

cTexto := StrTran(cTexto, Chr(13)+Chr(10), '')
cTexto := StrTran(cTexto, Chr(10), '')
aCampForm := STRTOKARR(cTexto, " ")

If Len(aCampForm) == 0 // Caso não exista conteúdo/valor
	If lImpTit // E o título do campo foi impresso 
		oPrint:Say(nLinAtu,nPosValor,cValor, oFontVal ) // Será inserida a linha com conteúdo em branco
		nLinAtu += nSalto // Pula uma linha
	EndIf
Else // Caso exista conteúdo/valor
	For nX := 1 To Len(aCampForm) // Laço para cada palavra a ser escrita
		If oPrint:GetTextWidth( cValor + aCampForm[nX], oFontVal ) <= nTam // Se a palavra atual for impressa e NÃO passar do limite de tamanho da linha
			cValor += aCampForm[nX] + " " // Preenche a linha com a palavra atual
		
			If Len(aCampForm) == nX // Caso esteja na última palavra
				oPrint:Say(nLinAtu,nPosValor,cValor, oFontVal ) // Insere a linha com o conteúdo que estava em cValor
				nLinAtu += nSalto // Pula para a próxima linha
			EndIf
	
		Else // Se a palavra atual for impressa e passar do limite de tamanho da linha
			oPrint:Say(nLinAtu,nPosValor,cValor, oFontVal ) // Insere a linha com o conteúdo que estava em cValor sem a palavra que ocasionou a quebra.
			nLinAtu += nSalto // Pula para a próxima linha
					
			If nLinAtu + 2*nSalto > nFimL // Se a próxima linha a ser impressa NÃO couber na página atual
				lSalta := .T. // Indica que precisa continuar a impressão do conteúdo atual na próxima página 
				If Empty(SubStr(cTexto,Len(cValImp+cValor)+2,1))
					aSobra[4] := AllTrim(SubStr(cTexto,Len(cValImp+cValor)+3,Len(cTexto))) // Preenche o array aSobra com o valor que falta ser impresso
				ElseIf Empty(SubStr(cTexto,Len(cValImp+cValor)+1,1))
					aSobra[4] := AllTrim(SubStr(cTexto,Len(cValImp+cValor)+2,Len(cTexto))) // Preenche o array aSobra com o valor que falta ser impresso
				ElseIf Empty(SubStr(cTexto,Len(cValImp+cValor),1))
					aSobra[4] := AllTrim(SubStr(cTexto,Len(cValImp+cValor),Len(cTexto))) // Preenche o array aSobra com o valor que falta ser impresso
				EndIf
				Exit
			Else // Se a próxima linha a ser impressa couber na página atual
				cValImp += cValor // Guarda todo o texto que já foi impresso para que caso necessite de quebra o sistema saiba até qual parte o texto já foi impresso.
				cValor := aCampForm[nX] + " " // Preenche a linha com a palavra atual
			EndIf
			
			If Len(aCampForm) == nX
				oPrint:Say(nLinAtu,nPosValor,cValor, oFontVal ) // Insere a linha com o conteúdo que estava em cValor sem a palavra que ocasionou a quebra.
				nLinAtu += nSalto // Pula para a próxima linha	
			EndIf
			
		EndIf
		
	Next
EndIf

//Limpa array
aSize(aCampForm,0)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JImpTitSes()
Imprime o título da sessão no relatório
 
Uso Geral.

@param cTabela  Nome da tabela
        cCpoTab  Nome do campo na tabela
        cCpoQry  Nome do campo na query
        cTipo    Tipo do campo
        TMP      Alias aberto

@return cValor Valor do campo na Query

@author Jorge Luis Branco Martins Junior
@since 18/01/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JImpTitSes(oPrint, nLin, nLinCalc, aSessao)
Local oBrush1

nLin := Iif (nLin<190,190,nLin)

oPrint:Box( nLin-20, nColIni, (nLin+30), nColFim)
oPrint:Box( nLin-20, nColIni, (nLin+30), nColFim)

oBrush1 := TBrush():New( , CLR_LIGHTGRAY )
oPrint:FillRect( {nLin-20, nColIni, (nLin + 30), nColFim}, oBrush1 )
oBrush1:End()
	
	//aSessao[1] - Título da sessão do relatório
	//aSessao[2] - Posição da descrição
	//aSessao[3] - Fonte da sessão
oPrint:Say( nLin+15, aSessao[2], aSessao[1], aSessao[3])
	
nLin+=80
nLinCalc := nLin

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JTpUni(cTipoUni)
Trata descrição do tipo de unidade
 
Uso Geral.

@param cTipoUni Tipo de unidade

@Return cTipoUni Descrição do tipo de unidade

@author Wellington Coelho
@since 18/04/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JTpUni(cTipoUni)

If cTipoUni == '1'
	cTipoUni := "Matriz"
ElseIf cTipoUni == '2'
	cTipoUni := "Filial"
EndIf
Return cTipoUni
//-------------------------------------------------------------------
/*/{Protheus.doc} JTrataCbox
Função geral que retorna o valor de uma opção de combobox

@param cCampo  Nome do campo (Ex: NSZ_SITUAC)
        cValor  Opção selecionada no combo (Ex: 1)

@Return cValor   Valor referênte a opção selecionada (Ex: Em Andamento)

@author Jorge Luis Branco Martins Junior
@since 15/02/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JTrataCbox( cCampo, cValor )

Local aArea   := GetArea()
Local aAreaX3 := SX3->( GetArea() )
Local aX3CBox := {}
Local nOpc    :=  Val(cValor)

If nOpc > 0

	dbSelectArea("SX3")
	dbSetOrder(2)
	If dbSeek(cCampo)
	
		aX3CBox := Separa(SX3->X3_CBOX,";",.F.)
		
		If Len(aX3CBox) >= nOpc
			cValor := AllTrim(SubStr(aX3CBox[nOpc],3,Len(aX3CBox[nOpc])))
		EndIf
	
	EndIf

EndIf
RestArea(aArea)
RestArea(aAreaX3)

Return cValor

//-------------------------------------------------------------------
/*/{Protheus.doc} J95SQryEnv(cCajuri)
Gera a query do sub relatório de Concessões
 
Uso Geral. 

@param cCajuri = Código Interno do Assunto Jurídico

@Return Query para o referido sub relatório

@author Raphael Zei Cartaxo Silva
@since 13/12/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J95SConQry(cCajuri)
Local cQuery := ""

cQuery := " SELECT NWU001.NWU_CAJURI, NWU001.NWU_NUM, NWU001.NWU_ESTADO, NWU001.NWU_DTINIO, NWU001.NWU_DTVENO,"
cQuery += "        NWV001.NWV_DESC, NWX001.NWX_DESC, NWY001.NWY_DESC, CC2001.CC2_MUN"
cQuery += "   FROM " + RetSqlName("NWU") + " NWU001 "
cQuery += "   LEFT JOIN " + RetSqlName("NWV") + " NWV001 ON NWV001.NWV_COD = NWU001.NWU_CGENER AND NWV001.D_E_L_E_T_ = NWU001.D_E_L_E_T_"
cQuery += "   LEFT JOIN " + RetSqlName("NWX") + " NWX001 ON NWX001.NWX_COD = NWU001.NWU_CESPEC AND NWX001.D_E_L_E_T_ = NWU001.D_E_L_E_T_"
cQuery += "   LEFT JOIN " + RetSqlName("NWY") + " NWY001 ON NWY001.NWY_COD = NWU001.NWU_CAREA  AND NWY001.D_E_L_E_T_ = NWU001.D_E_L_E_T_"
cQuery += "   LEFT JOIN " + RetSqlName("CC2") + " CC2001 ON CC2001.CC2_EST = NWU001.NWU_ESTADO AND CC2001.CC2_CODMUN = NWU001.NWU_CMUNIC AND CC2001.D_E_L_E_T_ = NWU001.D_E_L_E_T_" 
cQuery += "  WHERE NWU001.NWU_CAJURI = '@#NSZ_COD#@' "
cQuery += "    AND NWU001.NWU_FILIAL = '@#NSZ_FILIAL#@' "
cQuery += "    AND NWU001.D_E_L_E_T_ = ' ' "
cQuery += "  ORDER BY NWU001.NWU_COD "
 
Return cQuery