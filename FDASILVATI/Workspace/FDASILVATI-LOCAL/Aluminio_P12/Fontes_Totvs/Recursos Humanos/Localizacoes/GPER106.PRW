#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPER106.CH"
#INCLUDE "REPORT.CH"

Static lPrinOn := .F.
Static cDAnt   := ""

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥GPER106   ∫Autor  ≥Tania Bronzeri         ∫ Data ≥ 14/11/2007   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Relatorio Folha de Pagamento                                   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ Folha de pagamento - Mexico                                    ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫            ATUALIZACOES SOFRIDAS DESDE A CONSTRUÄAO INICIAL.               ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Programador≥ Data     ≥ BOPS/FNC  | Motivo da Alteracao                    ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Valdeci L. | 05.05.08 ≥ ----      | Alteracao do relatorio para centro de  ∫±±
±±∫			  |          ≥           | custo movimento. Ordens 9 e 10 (aOrd)  ∫±±
±±∫Tania      ≥24/05/2008≥Proj.Mexico|Alteracao da rotina de busca das des-   ∫±±
±±∫           ≥          ≥           |cricoes das verbas, para otimizacao.    ∫±±
±±∫Erika      ≥02/06/2008≥-----------|Alteracao do nome do pergunte para inte ∫±±
±±∫           ≥          ≥           |gracao de dicionarios Mexico e R1.2.    ∫±±
±±∫Valdeci L. ≥25/08/2008≥00000151908|Alteracao da query que contem informac. ∫±±
±±∫           ≥          ≥           |dos funcionarios                        ∫±±
±±∫Valdeci L. ≥27/08/2008≥00000151273|Alteracao das traducoes dos perguntes   ∫±±
±±∫Valdeci L. ≥28/08/2008≥00000152856|Corrigido o erro na abertura do relator.∫±±
±±∫           ≥          ≥           |no modo sintetico                       ∫±±
±±∫Valdeci L. ≥08/09/2008≥00000153291|O relatorio agora considera a o paramet.∫±±
±±∫           ≥          ≥           |RV_IMPRIPD para impressao de bases      ∫±±
±±∫Valdeci L. ≥08/10/2008≥-----------|O relatorio agora imprime a lista de dif∫±±
±±∫           ≥          ≥           |de bases depois do total geral          ∫±±
±±∫Valdeci L. ≥11/11/2008≥006285/2008|As totalizacoes por filiais no relatorio∫±±
±±∫           ≥          ≥           |sintetico foi corrigida para ser consi- ∫±±
±±∫           ≥          ≥           |derada corretamente                     ∫±±
±±∫Valdeci L. ≥12/12/2008≥006401/2008|Comando SetNoSkip adicionado no relat.  ∫±±
±±∫           ≥          ≥           |sintetico para que nas quebras nao seja ∫±±
±±∫           ≥          ≥           |pulado o 1 registro apos a quebra       ∫±±
±±∫Mauricio T.≥27/04/2009≥009823/2009|Inclusao do Campo RCO_NREPAT na query do∫±±
±±∫           ≥          ≥           |cabecalho - Funcionario.                ∫±±
±±∫Rogerio R. ≥05/05/2009≥009887/2009|Remover campos Departamento, Centro de  ∫±±
±±∫           ≥          ≥           |Custo e Localidade de Pagamento quando  ∫±±
±±∫           ≥          ≥           |for sintÈtico e ordem "Matric.+Lctos."  ∫±±
±±∫           ≥          ≥           |ou "Nome+Lctos."                        ∫±±
±±∫Valdeci L. ≥25/05/2009≥012890/2009|Ajusta SX1 e SXB no pergunte para mat.  ∫±±
±±∫           ≥          ≥           |de funcionario alterado sra02 para sra  ∫±± 
±±∫Reginaldo.G≥20/10/2009≥025026/2009|ajuste para imprimir total de funcinario∫±±
±±∫           ≥          ≥           |impressos                               ∫±±    
±±∫Francisco  ≥28/12/2009≥0000030790 |Retirado atualizacao do grupo de pergun-∫±±
±±∫Junior     ≥          ≥           |tas 'gpe106r' do fonte, para Corporativo∫±±
±±∫Marcelo    ≥29/12/2009≥029160/2009|Inclusao de pergunta para permitir a    ∫±±
±±∫           ≥          ≥           |aglutinacao lanctos de verbas iguais.   ∫±±
±±∫Marcelo    ≥18/02/2009≥002136/2009|Ajuste na query para nao considerar os  ∫±±
±±∫           ≥          ≥           |registros deletados da tabela RCO.      ∫±±
±±∫Christiane ≥25/02/2010≥001625/2010|AdaptaÁ„o para tratamento de Item Conta-∫±±
±±∫           ≥          ≥           |bil e Classe de Valor                   ∫±±
±±∫Marcelo    ≥07/05/2010≥008228/2010≥Ajuste para imprimir os totalizadores no∫±±
±±∫           ≥          ≥           ≥formato sintetico.                      ∫±±
±±∫Tania      ≥04/08/2010≥16698/2010 ≥Inclusao FieldPos para o campo RA_DEPSF.∫±±
±±∫Jordan L.  ≥01/09/2010≥019081/2010≥Ajuste para imprimir as datas de admis- ∫±±
±±∫           ≥          ≥           ≥s„o, readmiss„o e reconhecimento como   ∫±±
±±∫           ≥          ≥           ≥DD/MM/AAAA e CriaÁ„o da rotina fCtrlDtRa∫±±
±±∫           ≥          ≥           ≥para controle de habilitaÁ„o e desab.   ∫±±
±±∫           ≥          ≥           ≥das celulas de data do funcion·rio 	  ∫±±
±±∫Alex Fagund≥01/03/2011≥004739/2011≥Alteracao do Alias passado no chamado da∫±±
±±∫           ≥          ≥           ≥Funcao: fBusHisFun.					  ∫±± 
±±∫Christiane ≥29/07/2011≥019028/2011≥DOM/COS-Verificar existencia de campos  ∫±±
±±∫Christiane ≥06/01/2012≥019028/2011≥DOM/COS-CorreÁıes na impress„o          ∫±± 
±±∫Mohanad    ≥10/02/2012≥002824/2012≥COS-CorreÁ„o de erro devido a campo     ∫±±
±±∫           ≥          ≥     TELUK5≥especÌfico da Costa Rica (RCO_POLRT)    ∫±±
±±∫           ≥          ≥           ≥e atribuiÁ„o do campo RA_FILIAL ‡ vari·_∫±±
±±∫           ≥          ≥           ≥vel cCpoMex para quando n„o for MÈxico  ∫±±
±±∫M. Silveira≥05/03/2011≥003694/2012≥Correcao na query utilizada na ordem de ∫±±
±±∫           ≥          ≥     TENKS7≥impressao 10.                           ∫±±
±±∫M. Silveira≥10/04/2012≥007046/2012≥Ajuste na query p/ corrigir a impressao ∫±±
±±∫           ≥          ≥     TERUNJ≥sintetica da ordem 11.                  ∫±±
±±∫Glaucia M. ≥19/09/2012≥021410/2012≥Troca do comando FWJoinFilail por rotina∫±±
±±∫           ≥          ≥     TFQ815≥fGR106join, pois clausula SUBSTRING no  ∫±±
±±∫           ≥          ≥           ≥INNER JOIN nao È tratado no embedded x  ∫±±
±±∫           ≥          ≥           ≥ORACLE. Retirei Filtro do parametro     ∫±±
±±∫           ≥          ≥           ≥Centro de Custo, pois sem efeito, apre- ∫±±
±±∫           ≥          ≥           ≥sentava erro ao escolher indice CC.     ∫±±
±±∫M. Silveira≥02/10/2012≥023838/2012≥Ajuste na fImprSint() p/ imprimir ou nao∫±±
±±∫           ≥          ≥     TFTYID≥codigos de base no formato sintetico.   ∫±±
±±∫M. Silveira≥11/10/2012≥026193/2012≥Ajuste p/ imprimir a collection em form.∫±±
±±∫           ≥          ≥     TFYGG9≥sint. somente ao gerar total por Filial.∫±±
±±∫Leandro Dr.≥18/10/2012≥           ≥Ajuste p/ imprimir corretamente quando  ∫±±
±±∫           ≥          ≥     TFWV56≥RA_DEPTO estiver vazio.                 ∫±±
±±∫M. Silveira≥22/11/2012≥     TGCPBR≥Ajuste p/ imprimir a collection em form.∫±±
±±∫           ≥          ≥           ≥analit. somente ao gerar total p/Filial.∫±±
±±∫M. Silveira≥03/01/2013≥     TGJOBM≥Ajuste na fGR106join p/ atribuir o alias∫±±
±±∫           ≥          ≥           ≥das tabelas CTT/CTD/CTH corretamente.   ∫±±
±±∫Ademar Jr. ≥17/11/2012≥Requisito: ≥BRA-Utilizacao do mv_par26 em cCodDepto ∫±±
±±∫           ≥          ≥RHU210     ≥ independente do MV_ORGCFG.             ∫±±
±±∫Mohanad    ≥22/07/2013≥Chamado:   ≥Correcao: Utilizacao do mv_par26 "Depto ∫±±
±±∫           ≥          ≥THNVRB     ≥por Visoes" relacionado pelo MV_ORGCFG  ∫±±
±±∫M. Silveira≥09/09/2013≥     THMTWJ≥Ajuste na impressao formato sintetico p/∫±±
±±∫           ≥          ≥           ≥nao considerar C.Custos deletados.      ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫M.Camargo  |20/09/2013≥ Req.239603| Se realizan cambios para localizaciÛn  ∫±±
±±∫           |          ≥           | de colombia.                           ∫±±
±±∫M.Camargo  |05/11/2013≥ THZWX4    | Se quita variable cCpoCol y se sustitu-∫±±
±±∫           |          ≥           | ye por cCpoMEx para colombia.          ∫±±
±±∫M.Camargo  |12/11/2013≥ Req.239603| Si ra_tipoproc=2 imprime ra_percir de  ∫±±
±±∫           |          ≥           | lo contrario, no imprime nada.         ∫±±
±±∫M. Silveira≥28/11/2013≥     THZAVR≥Ajuste na impressao formato sintetico p/∫±±
±±∫           ≥          ≥           ≥nao considerar Verbas deletadas.        ∫±±
±±∫Claudinei S≥11/02/2013≥     TIHEYG≥Ajuste na Section 6 para retornar o     ∫±±
±±∫           ≥          ≥           ≥departamento correto.                   ∫±±
±±∫Raul Ortiz ≥05/06/2014≥ TPMTHI    ≥Se incluye la pregunta 6 a cFiltro      ∫±±
±±∫           ≥          ≥           ≥                                        ∫±±
±±∫A. Medrano ≥01/10/2014≥Prj:M_RH008≥CHI - Se excluye celda RA_SALDIA.       ∫±±
±±∫           ≥          ≥Req:169821 ≥fGR106join() se valida mv_par05 vacÌo   ∫±±
±±∫A. Medrano ≥27/06/2015≥     TSHGEG≥Se incluyen Caja y Mutual. se excluyen  ∫±±
±±∫           ≥          ≥           ≥los campos RA_CURP, RA_TSIMSS,RA_CODRPAT∫±±
±±∫           ≥          ≥           ≥y RA_RG se agrega RA_AFP y RA_OBRASOC   ∫±±
±±∫           ≥          ≥           ≥Totaliza conceptos por Empresa. Chile   ∫±±
±±∫M. Silveira≥31/05/2016≥     TVGAQ2≥Ajuste para imprimir a descricao da Loc.∫±±
±±∫           ≥          ≥           ≥de Pago do historico corretamente.      ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function GPER106()               

Local	oReport
Local	aArea 		:= GetArea()
Private cCodFunc	:= ""
Private cDescFunc	:= ""
Private cPerg		:= "GPE106R"
Private dDataRef	:= CtoD("  /  /  ")
Private cMesAnoRef	:= CtoD("  /  /  ")
Private cAnoMesRef	:= CtoD("  /  /  ")
Private dDtPerIni	:= Ctod("  /  /  ")
Private dDtPerFim	:= Ctod("  /  /  ")
Private dDtPago		:= Ctod("  /  /  ")
Private cTitulo		:= OemToAnsi(STR0001)	//"Folha de Pagamento"
Private cMascCus  	:= GetMv("MV_MASCCUS")
Private cCalcInf  	:= GetMv("MV_CALCINF")
Private cQuebFun  	:= GetMv("MV_QUEBFUN",,"S") //quando for igual a nao, imprime funcionario sem quebrar pagina 
Private cIRefSem  	:= GetMv("MV_IREFSEM",,"S")
Private lAglutPd  	:=(GetMv("MV_AGLUTPD",,"1") == "1" ) // 1-Aglutina verbas   2-Nao Aglutina
Private lUsaArqui	:= Iif(GetMv("MV_ORGCFG",,"0")=="0",.F.,.T.)	// 0-Nao utiliza	1-Utiliza Postos e Deptos	2-Utiliza so Deptos.
Private lItemCLVL   := SuperGetMv( "MV_ITMCLVL", .F., "2" ) == "1"	// Verificar contabilizacao por item contabil e classe de valor 
Private lDifLiq		:= .F.
Private lSumaVerba	:= .F.
Private nOrdSra		:= 1
Private cMod1		:= "" 
Private aLanB		:= {} 
Private aLanP		:= {}
Private aLanD   	:= {}
Private aNomeFunc	:= {} 
Private aDifLiquidos:= {}
Private cPDLiq	  	:= fGetCodFol("0047")
Private oSectDifLiq
Private cDepto		:=	""  //utilizado p/ informaÁ„o historica
Private cDescDepto	:=	""
Private cCentroC	:=	""
Private cDescCC		:= 	""
Private cItemC		:=  ""
Private cDescItem	:=  ""
Private cCLVL		:=  ""
Private cDescCLVL	:=  ""
Private cLocPag		:=	""
Private cDescLPag	:=	""
Private nTotFunc	:= 0
Private lDepSf		:= Iif(SRA->(FieldPos("RA_DEPSF"))>0,.T.,.F.)   
Private lRaDtRec	:= .F.
Private lRaFecrei	:= .F.
Private lRaSalDia	:= .F.
Private lRaSalInt	:= .F.

If !lItemCLVL
	Private aOrd		:={	OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004)													,;	//1  - "MatrÌcula + LanÁamentos"	
							OemToAnsi(STR0003)+"+"+OemToAnsi(STR0004)													,;	//2  - "Nome + LanÁamentos"
							OemToAnsi(STR0005)+"+"+OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004)							,;	//3  - "C.Custo Cad. + MatrÌcula + LanÁamentos"
							OemToAnsi(STR0005)+"+"+OemToAnsi(STR0003)+"+"+OemToAnsi(STR0004)							,;	//4  - "C.Custo Cad. + Nome + LanÁamentos"
							OemToAnsi(STR0006)+"+"+OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004)							,;	//5  - "C.Custo Mov. + MatrÌcula + LanÁamentos"
							OemToAnsi(STR0006)+"+"+OemToAnsi(STR0003)+"+"+OemToAnsi(STR0004)							,;	//6  - "C.Custo Mov. + Nome + LanÁamentos"
							OemToAnsi(STR0007)+"+"+OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004)							,;	//7  - "Depto. + Matricula + LanÁamentos"
							OemToAnsi(STR0007)+"+"+OemToAnsi(STR0003)+"+"+OemToAnsi(STR0004) 							,; 	//8  - "Depto. + Nome + LanÁamentos"
							OemToAnsi(STR0006)+"+"+OemToAnsi(STR0007)+"+"+OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004)	,;	//9  - "C.Custo Mov. + Depto. + MatrÌcula + LanÁamentos"
							OemToAnsi(STR0006)+"+"+OemToAnsi(STR0007)+"+"+OemToAnsi(STR0003)+"+"+OemToAnsi(STR0004)	,;	//10 - "C.Custo Mov. + Depto. + Nome + LanÁamentos"
							OemToAnsi(STR0008)+"+"+OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004)							,;	//11 - "Loc.Pago + MatrÌcula + LanÁamentos"
							OemToAnsi(STR0008)+"+"+OemToAnsi(STR0003)+"+"+OemToAnsi(STR0004)							;	//12 - "Loc.Pago + Nome + LanÁamentos"
							}                                                                                   
Else
	Private aOrd		:={	OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004)													,;	//1  - "MatrÌcula + LanÁamentos"	
							OemToAnsi(STR0003)+"+"+OemToAnsi(STR0004)													,;	//2  - "Nome + LanÁamentos"
							OemToAnsi(STR0005)+"+"+OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004)							,;	//3  - "C.Custo Cad. + MatrÌcula + LanÁamentos"
							OemToAnsi(STR0005)+"+"+OemToAnsi(STR0003)+"+"+OemToAnsi(STR0004)							,;	//4  - "C.Custo Cad. + Nome + LanÁamentos"
							OemToAnsi(STR0006)+"+"+OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004)							,;	//5  - "C.Custo Mov. + MatrÌcula + LanÁamentos"
							OemToAnsi(STR0006)+"+"+OemToAnsi(STR0003)+"+"+OemToAnsi(STR0004)							,;	//6  - "C.Custo Mov. + Nome + LanÁamentos"
							OemToAnsi(STR0007)+"+"+OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004)							,;	//7  - "Depto. + Matricula + LanÁamentos"
							OemToAnsi(STR0007)+"+"+OemToAnsi(STR0003)+"+"+OemToAnsi(STR0004) 							,; 	//8  - "Depto. + Nome + LanÁamentos"
							OemToAnsi(STR0006)+"+"+OemToAnsi(STR0007)+"+"+OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004)	,;	//9  - "C.Custo Mov. + Depto. + MatrÌcula + LanÁamentos"
							OemToAnsi(STR0006)+"+"+OemToAnsi(STR0007)+"+"+OemToAnsi(STR0003)+"+"+OemToAnsi(STR0004)	,;	//10 - "C.Custo Mov. + Depto. + Nome + LanÁamentos"
							OemToAnsi(STR0008)+"+"+OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004)							,;	//11 - "Loc.Pago + MatrÌcula + LanÁamentos"
							OemToAnsi(STR0008)+"+"+OemToAnsi(STR0003)+"+"+OemToAnsi(STR0004)							,;	//12 - "Loc.Pago + Nome + LanÁamentos"
				            OemToAnsi(STR0006)+"+"+OemToAnsi(STR0057)+"+"+OemToAnsi(STR0058)+"+"+OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004) ;	//13  - "C.Custo Mov. + Item + CLVL + MatrÌcula + LanÁamentos"	
							}
Endif		
Private cCaja		:= ""					
Private cMutual		:= ""
Private cProcesso	:= ""
Private cPeriodo	:= ""
Private cPagamento	:= ""
Private cRoteiro	:= ""
Private cRot		:= ""
Private cAliasFun	:= ""
Private cAliasQry	:= ""
Private cAliasFunTT	:= "" 
Private nOrdem		:= 1
Private nAnaSin   	:= 0                                                                     
Private nTpContr	:= 0
Private aInfo 		:= Array(26)  
Private cCodFilial	:= "##"
Private lCorpManage	:= fIsCorpManage( FWGrpCompany() )	// Verifica se o cliente possui Gest„o Corporativa no Grupo Logado
Private lSint		:= .F. // vari·vel que informa se foi selecionado tipo sintÈtico para ordem 13

If cPaisLoc == "COL"
	Private cMoneda := ""
	Private cRemVar := ""
	Private cGrossup:= ""
	Private cSalEst := ""
	Private cPerRet := ""
	Private cValSal := ""
	Private cTpSal := ""
	Private cCatFun := ""
End IF

fValidaSX3()

If lCorpManage
	Private lUniNeg	  	:= !Empty(FWSM0Layout(cEmpAnt, 2)) // Verifica se possui tratamento para unidade de Negocios
	Private lEmpFil	  	:= !Empty(FWSM0Layout(cEmpAnt, 1)) // Verifica se possui tratamento para Empresa
	Private cLayoutGC 	:= FWSM0Layout(cEmpAnt)
	Private nStartEmp	:= At("E",cLayoutGC)
	Private nStartUnN	:= At("U",cLayoutGC)
	Private nEmpLength:= Len(FWSM0Layout(cEmpAnt, 1))
	Private nUnNLength:= Len(FWSM0Layout(cEmpAnt, 2))
EndIf

Pergunte(cPerg,.F.) 

cRot := MV_PAR02

oReport := ReportDef()
oReport:PrintDialog()

RestArea( aArea )

Return


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ ReportDef  ≥ Autor ≥ Tania Bronzeri        ≥ Data ≥20/11/2007≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Relatorio de Folha de Pagamento                              ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ GPER106                                                      ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function ReportDef()

Local oReport 
Local oSecMat 
Local oSecNom
Local oSecLan  
Local oSecCtc
Local oSecCtm
Local oSecSqb
Local oSecRgc 
Local oSecDifLiq
Local oSectionh  
Local cDesc1	:= OemToAnsi(STR0001) + OemToAnsi(STR0009)		//"Folha de Pagamento" ### "Imprime a Folha de pagamento, de acordo com os parametros solicitados pelo usu†rio."
Local oSecCont
Local oSecItem
Local oSecCLVL
Local nSize := 14
Local nSIZP:= 125
Local cTtlEmp := ""

Local bBlkEmp := { || If ( cCodFilial != (cAliasQry)->RA_FILIAL, Eval( { || fInfo(@aInfo,(cAliasQry)->RA_FILIAL), aInfo[3] } ), aInfo[3] ) }

If cPaisLoc == "COS"
	nSize := 16
Endif

MakeSqlExpr(cPerg) 
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥Criacao dos componentes de impressao                                    ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
DEFINE REPORT oReport NAME "GPER106" TITLE cTitulo PARAMETER cPerg ACTION {|oReport| R106Imp(oReport) } DESCRIPTION cDesc1	

	nAnaSin   	:= mv_par13						//Tipo Relatorio: 1=Analitico; 2=Sintetico

	oReport:SetTotalInLine(.F.)     // para totalizar em linhas
	If cPaisLoc == "COS"
		oReport:nFontBody	:= 6.5
	ElseIf cPaisLoc == "CHI"
		oReport:nFontBody	:= 7.9
		//oReport:cFontBody		:= "COURIER NEW" // tipo de letra
		//nSize := 16
	Else
		oReport:nFontBody	:= 7.5
	Endif
	oReport:SetDynamic()
	oReport:PageTotalBefore(.T.)

	
	//SECTION 01
	DEFINE SECTION oSectionh OF oReport TITLE OemToAnsi(STR0010) TABLE "SM0","SRA" ORDERS aOrd	PAGE HEADER		//Processo / Periodo

		DEFINE CELL NAME "EMPRESA"    OF oSectionh TITLE OemToAnsi(STR0011)	SIZE 30 BLOCK {|| Eval( bBlkEmp ) } 		//Empresa: 
		DEFINE CELL NAME "RA_FILIAL"  OF oSectionh TITLE OemToAnsi(STR0055)	SIZE  2 BLOCK {|| 	If(!Empty((cAliasQry)->RA_FILIAL),;
																									cCodFilial:= (cAliasQry)->RA_FILIAL,;
																									NIL),;
																								cCodFilial}	

		DEFINE CELL NAME "FILIAL" 	  OF oSectionh TITLE " - " 				SIZE 30 BLOCK {|| aInfo[1] }						//Filial
			
		DEFINE CELL NAME "TPCONTR"    OF oSectionh TITLE OemToAnsi(STR0012) SIZE  5 	;					//Tipo de Contrato:
			BLOCK {||Iif(nTpContr==1,OemToAnsi(STR0013),Iif(nTpContr==2,OemToAnsi(STR0014),OemToAnsi(STR0015)))}	//Indeterminado ## Determinado ## Ambos
		If cPaisLoc == "CHI" 
			DEFINE CELL NAME "CAJA"		OF oSectionh 	TITLE 	OemToAnsi(STR0095)	SIZE 	TAMSX3("RCJ_CCAF ")[1] 	+ TAMSX3("RCO_NOME")[1] + 4 	BLOCK {||cCaja	}  	//"Caja:" 
			DEFINE CELL NAME "MUTUAL"	OF oSectionh	TITLE OemToAnsi(STR0096)	SIZE  	TAMSX3("RCJ_MUTUAL ")[1]	+ TAMSX3("RCO_NOME")[1] + 30	BLOCK {||cMutual	}  	//"Mutual:" 
		EndIf
		DEFINE CELL NAME "PROCESSO"   OF oSectionh TITLE OemToAnsi(STR0016) SIZE  5 BLOCK {||cProcesso} 	//Processo: 
		DEFINE CELL NAME "DESCPROC"   OF oSectionh TITLE " - " SIZE 20 	;                 					//Desc.Processo
			BLOCK {||Substr(PosAlias("RCJ",cProcesso,xFilial("RCJ"),"RCJ_DESCRI"),1,20)} 
		DEFINE CELL NAME "PERIODO" 	  OF oSectionh TITLE OemToAnsi(STR0017) SIZE  6 BLOCK {||cPeriodo}		//Periodo: 
		DEFINE CELL NAME "PAGAMENTO"  OF oSectionh TITLE OemToAnsi(STR0018) SIZE  2 BLOCK {||cPagamento} 	//Pagamento:
		DEFINE CELL NAME "INIFIM"     OF oSectionh TITLE OemToAnsi(STR0019) SIZE 22 	;					//Dt.PerÌodo:
			BLOCK {||Dtoc(dDtPerIni)+"-"+Dtoc(dDtPerFim)} 
		DEFINE CELL NAME "DTPAGTO"    OF oSectionh TITLE OemToAnsi(STR0020) SIZE 10 BLOCK {||Dtoc(dDtPago)}	//Dt.Pagto:
    
		oSectionh:SetLineStyle()  
		oSectionh:SetCharSeparator("")
		If cPaisLoc == "URU" 
			oSectionh:Cell("TPCONTR"):Disable()
			oSectionh:Cell("FILIAL" ):SetCellBreak(.T.)
		Else
			oSectionh:Cell("TPCONTR"):SetCellBreak(.T.)
		EndIf


	//SECTION 02	
	DEFINE SECTION oSecMat OF oReport TITLE OemToAnsi(STR0036) TABLES "SRA","SQB","CTT","RCO","RGC" ORDERS aOrd	//"Filial / Funcion·rio"
                                             
		DEFINE CELL NAME "ESPACO"     OF oSecMat TITLE "" BLOCK {||" "}		//Recurso alternativo para que a section do funcion·rio n·o saia colada a collection. 
		DEFINE CELL NAME "RA_FILIAL"  OF oSecMat ALIAS "SRA"
		DEFINE CELL NAME "RA_MAT"     OF oSecMat ALIAS "SRA" 
		DEFINE CELL NAME "RA_NOME"    OF oSecMat ALIAS "SRA"
		DEFINE CELL NAME "CODFUNC"	  OF oSecMat TITLE OemToAnsi(STR0021) SIZE 5 BLOCK {||cCodFunc}			//"FunÁ„o"
		DEFINE CELL NAME "DESCFUNC"   OF oSecMat TITLE OemToAnsi(STR0028) SIZE 20 BLOCK {||Substr(cDescFunc,1,20)}
		
		IF cPaisLoc == "COL"
			DEFINE CELL NAME "RA_RG"		OF oSecMat TITLE OemToAnsi(STR0074) Size 20 BLOCK {|| SRA->RA_RG} 
		END IF		
	
		DEFINE CELL NAME "RA_CC"	  OF oSecMat TITLE  SIZE 9 BLOCK {|| cCentroC := IIf (nAnaSin == 1, fBusHisFun((cAliasFun)->RA_FILIAL,(cAliasFun)->RA_MAT,dDataRef,2,,.T.), fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,2,,.T.) )} //busca informaÁ„o historicas
		DEFINE CELL NAME "CTT_DESC01" OF oSecMat TITLE OemToAnsi(STR0028) SIZE 20 BLOCK {|| cDescCC := IIf (nAnaSin == 1, fBusHisFun((cAliasFun)->RA_FILIAL,(cAliasFun)->RA_MAT,dDataRef,2,2,.T.), fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,2,2,.T.) )}

		IF cPaisLoc == "COL"
			DEFINE CELL NAME "TPSAL" 		OF oSecMat TITLE OemToAnsi(STR0075) SIZE  20 BLOCK {|| ctpSal := IIF(SRA->RA_TIPOSAL=='1',UPPER(STR0063),IIF(SRA->RA_TIPOSAL=='2',UPPER(STR0064),IIF(SRA->RA_TIPOSAL=='3',UPPER(STR0065),UPPER(STR0066))))}	
		END IF

		DEFINE CELL NAME "RA_DEPTO"	  OF oSecMat TITLE OemToAnsi(STR0007) SIZE 9 BLOCK {|| cDepto := IIf (nAnaSin == 1, fBusHisFun((cAliasFun)->RA_FILIAL,(cAliasFun)->RA_MAT,dDataRef,3,,.T.), fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,3,,.T.) )}
		DEFINE CELL NAME "QB_DESCRIC" OF oSecMat TITLE OemToAnsi(STR0028)SIZE 20 BLOCK {|| cDescDepto := IIF( nAnaSin == 1, fBusHisFun((cAliasFun)->RA_FILIAL,(cAliasFun)->RA_MAT,dDataRef,3,2,.T.), fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,3,2,.T.) ) }
		

		IF cPaisLoc == "COL"
			DEFINE CELL NAME "CTO_DESC" 	OF oSecMat TITLE OemToAnsi(STR0076) SIZE	20 BLOCK {|| cMoneda := POSICIONE("CTO",1,XFILIAL("CTO")+SRA->RA_MOEDAPG,"CTO_DESC")}
		END IF
				
		DEFINE CELL NAME "RA_KEYLOC"  OF oSecMat TITLE  SIZE 5 BLOCK  {|| cLocPag:=	IIF( nAnaSin == 1, fBusHisFun((cAliasFun)->RA_FILIAL,(cAliasFun)->RA_MAT,dDtPerFim,6,,.T.),  fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDtPerFim,6,,.T.))}
		DEFINE CELL NAME "RGC_DESLOC" OF oSecMat TITLE  SIZE 20 BLOCK {|| cLocPag:=	IIF( nAnaSin == 1, fBusHisFun((cAliasFun)->RA_FILIAL,(cAliasFun)->RA_MAT,dDtPerFim,6,2,.T.), fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDtPerFim,6,2,.T.))}		
	
		DEFINE CELL NAME "RA_ADMISSA" OF oSecMat ALIAS "SRA" BLOCK {|| Dtoc(SRA->RA_ADMISSA) }
		
		IF cPaisLoc == "COL"
			DEFINE CELL NAME "RA_CATFUNC"		OF oSecMat TITLE OemToAnsi(STR0082) SIZE 20  BLOCK {|| cCatFun := SRA->RA_CATFUNC + " " + SUBSTR(POSICIONE("SX5",1,XFILIAL("SX5") + "28" + SRA->RA_CATFUNC ,"X5_DESCSPA"),1,20)  }
			DEFINE CELL NAME "VALSAL"	  	OF oSecMat TITLE( IIF(SRA->RA_TIPOSAL $"13",STR0072,STR0073)) SIZE 20 PICTURE "@E 99,999,999,999.99" BLOCK {|| SRA->RA_SALARIO}
				
			DEFINE CELL NAME "RA_REMVAR" 	OF oSecMat TITLE OemToAnsi(STR0077)	SIZE 10 BLOCK {|| cRemVar := IIF(SRA->RA_REMVAR == "1", STR0067, STR0068) } 
			DEFINE CELL NAME "RA_GROSSUP"	OF oSecMat TITLE OemToAnsi(STR0078) 	SIZE 20 BLOCK {|| cGrossUp:= IIF(SRA->RA_GROSSUP== "1",STR0069,IIF(SRA->RA_GROSSUP =="2",STR0070,STR0071))}
			DEFINE CELL NAME "RA_SALEST"	OF oSecMat TITLE OemToAnsi(STR0079)  	SIZE 20 BLOCK {|| cSalExt	:= IIF(SRA->RA_SALEST=="1",STR0067,STR0068)}
			
		ELSE
			DEFINE CELL NAME "RA_CATFUNC" OF oSecMat ALIAS "SRA" BLOCK {|| SRA->RA_CATFUNC  }
			DEFINE CELL NAME "VALSAL"	  OF oSecMat TITLE OemToAnsi(STR0022) SIZE 20 PICTURE "@E 99,999,999,999.99" ;	//"Sal.: "
			BLOCK {||fBuscaValSal()}			
		END IF
		
			
		If cPaisLoc != "COS"
			If cPaisLoc <>"COL" 
				DEFINE CELL NAME "RA_DEPIR"   OF oSecMat ALIAS "SRA"
				If lDepSf
					DEFINE CELL NAME "RA_DEPSF"   OF oSecMat ALIAS "SRA"
				EndIf
			End IF
			DEFINE CELL NAME "RA_HRSMES"  OF oSecMat ALIAS "SRA" 
			
			If cPaisLoc =="COL"
				DEFINE CELL NAME "RA_TIPOPRC"	OF oSecMat ALIAS "SRA" 
				DEFINE CELL NAME "PERRET"		OF oSecMat TITLE OemToAnsi(STR0081) SIZE 20 BLOCK {||cPerRet := IIF(SRA->RA_TIPOPRC=="2",STR(SRA->RA_PERCIR)+STR0083,"") }
			End IF
		Endif     
		
		DEFINE CELL NAME "PERCADT"    OF oSecMat TITLE OemToAnsi(STR0023)	SIZE 3 		//"Perc.Adto.: "
		DEFINE CELL NAME "RA_CIC"     OF oSecMat ALIAS "SRA"
		IF cPaisLoc != "CHI"
		 DEFINE CELL NAME "RA_CURP"    OF oSecMat ALIAS "SRA" 
		EndIf
		IF !(cPaisLoc $ "COL|CHI")
			DEFINE CELL NAME "RA_RG"      OF oSecMat ALIAS "SRA"
		End If
		IF cPaisLoc != "CHI"
			DEFINE CELL NAME "RA_TSIMSS"  OF oSecMat ALIAS "SRA" 
			DEFINE CELL NAME "RCO_NREPAT" OF oSecMat ALIAS "RCO" 
		EndIf
		
		If cPaisLoc == "COS"
           	DEFINE CELL NAME "RCO_POLRT" OF oSecMat ALIAS "RCO" 
		Endif

		If lRaDtrec
			DEFINE CELL NAME "RA_DTREC"   OF oSecMat ALIAS "SRA" BLOCK {|| Dtoc(SRA->RA_DTREC) }
		Endif
		If lRaFecrei
			DEFINE CELL NAME "RA_FECREI"  OF oSecMat ALIAS "SRA" BLOCK {|| Dtoc(SRA->RA_FECREI) } 
		Endif
		If lRaSalDia .AND. cPaisLoc <> "CHI"	
			DEFINE CELL NAME "RA_SALDIA"  OF oSecMat TITLE  SIZE 13 BLOCK {||cSaldia := IIF( nAnaSin == 1, fBusHisFun((cAliasFun)->RA_FILIAL,(cAliasFun)->RA_MAT,dDtPerFim,4), fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDtPerFim,4))} 
		Endif
		If lRaSalInt
			DEFINE CELL NAME "RA_SALINT"  OF oSecMat TITLE  SIZE 13 BLOCK {||cSaldii :=	IIF( nAnaSin == 1, fBusHisFun((cAliasFun)->RA_FILIAL,(cAliasFun)->RA_MAT,dDtPerFim,5), fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDtPerFim,5))} 
		EndIf 
		If cPaisLoc == "CHI"
			DEFINE CELL NAME "RA_AFP"		OF oSecMat ALIAS "SRA"
			DEFINE CELL NAME "DESCAFP"		OF oSecMat TITLE OemToAnsi(STR0028) SIZE TamSx3('RCO_NOME')[1] BLOCK {||ObtCaMu("1", SRA->RA_AFP)}
			DEFINE CELL NAME "RA_OBRASOC"  OF oSecMat ALIAS "SRA"
			DEFINE CELL NAME "DESCOBR"  	OF oSecMat TITLE OemToAnsi(STR0028) SIZE TamSx3('RCO_NOME')[1] BLOCK {||ObtCaMu("2", SRA->RA_OBRASOC)}
		EndIf		
		
		DEFINE CELL NAME "ESPACO2"    OF oSecMat TITLE "" BLOCK {||" "}		//Recurso alternativo para saltar linha. 
		DEFINE CELL NAME "PROVDESC"   OF oSecMat TITLE "" SIZE nSIZP 

		If lItemCLVL   
			DEFINE CELL NAME "RA_ITEM"	  OF oSecMat TITLE SIZE 9 BLOCK {|| cItemC:= IIF( nAnaSin == 1,	fBusHisFun((cAliasFun)->RA_FILIAL,(cAliasFun)->RA_MAT,dDataRef,7,,.T.), fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,7,,.T.))} //busca informaÁ„o historicas
			DEFINE CELL NAME "CTD_DESC01" OF oSecMat TITLE OemToAnsi(STR0057) SIZE 20 BLOCK {|| cDescItem := IIF(nAnaSin == 1, fBusHisFun(SRA->RA_FILIAL,(cAliasFun)->RA_MAT,dDataRef,7,2,.T.), fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,7,2,.T.))}
			DEFINE CELL NAME "RA_CLVL"	  OF oSecMat TITLE SIZE 9 BLOCK {|| cCLVL:= IIF(nAnaSin == 1, fBusHisFun((cAliasFun)->RA_FILIAL,(cAliasFun)->RA_MAT,dDataRef,8,,.T.), fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,8,,.T.))} //busca informaÁ„o historicas
			DEFINE CELL NAME "CTH_DESC01" OF oSecMat TITLE OemToAnsi(STR0058) SIZE 20 BLOCK {|| cDescCLVL := IIF(nAnaSin == 1, fBusHisFun((cAliasFun)->RA_FILIAL,(cAliasFun)->RA_MAT,dDataRef,8,2,.T.), fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,8,2,.T.))}		
		Endif
		oSecMat:SetLineStyle()                                                         	
		oSecMat:SetCols(3)
		oSecMat:SetTotalInLine(.F.)
		oSecMat:Cell("ESPACO"    ):SetCellBreak(.T.)
		oSecMat:Cell("RA_NOME"   ):SetCellBreak(.T.) 		
		
		If cPaisLoc == "COL" 
			oSecMat:Cell("RA_RG"):SetCellBreak(.T.)
			oSecMat:Cell("TPSAL"):SetCellBreak(.T.)
			oSecMat:Cell("CTO_DESC"):SetCellBreak(.T.)
		Else
			oSecMat:Cell("DESCFUNC"  ):SetCellBreak(.T.)
			oSecMat:Cell("CTT_DESC01"):SetCellBreak(.T.)
			oSecMat:Cell("QB_DESCRIC"):SetCellBreak(.T.)
		End IF		
		If cPaisLoc == "CHI"
			oSecMat:Cell("RA_CIC"  ):SetCellBreak(.T.)
			oSecMat:Cell("DESCAFP"  ):SetCellBreak(.T.)
			oSecMat:Cell("DESCOBR"  ):SetCellBreak(.T.)
		EndIf	
		oSecMat:Cell("ESPACO2"   ):SetCellBreak(.T.)
		If cPaisLoc == "MEX"  .OR. cPaisLoc == "CHI"
			oSecMat:Cell("RA_CATFUNC"):Disable()
			oSecMat:Cell("VALSAL"    ):Disable()
			oSecMat:Cell("RA_DEPIR"  ):Disable()
			oSecMat:Cell("RA_DEPSF"  ):Disable()
			oSecMat:Cell("PERCADT"   ):Disable()
			oSecMat:Cell("RA_HRSMES" ):Disable()
			
			IF  cPaisLoc == "MEX"
				oSecMat:Cell("RA_SALINT" ):SetCellBreak(.T.)
				oSecMat:Cell("RCO_NREPAT"):SetCellBreak(.T.)
			ENDIF	
		Else
			If cPaisLoc != "COS"
				oSecMat:Cell("RA_CIC"    ):Disable()
				If cPaisLoc != "CHI"
					oSecMat:Cell("RCO_NREPAT"):Disable()
				EndIf
				IF cPaisLoc == "COL"				
					oSecMat:Cell("PERRET" ):SetCellBreak(.T.)
				ELSE
					IF cPaisLoc != "CHI"	
						oSecMat:Cell("RA_RG"     ):Disable()
					EndIf
					oSecMat:Cell("RA_HRSMES" ):SetCellBreak(.T.)
				END IF				
			Else
				oSecMat:Cell("RCO_POLRT"):SetCellBreak(.T.)
			Endif
			IF cPaisLoc != "CHI"
				oSecMat:Cell("RA_CURP"   ):Disable()
				oSecMat:Cell("RA_TSIMSS" ):Disable()
			EndIf
			If lRaDtRec
				oSecMat:Cell("RA_DTREC"  ):Disable()
			Endif
			If lRaFecrei
				oSecMat:Cell("RA_FECREI" ):Disable()
			Endif
			If lRaSaldia .AND. cPaisLoc <> "CHI"
				oSecMat:Cell("RA_SALDIA" ):Disable()
			Endif
			If lRaSalint
				oSecMat:Cell("RA_SALINT" ):Disable()				
			Endif
			oSecMat:Cell("RA_KEYLOC" ):Disable()
		EndIf

		oSecMat:Disable()
		oSecMat:SetCharSeparator("")
		oSecMat:SetDynamicKey(OemToAnsi(STR0002))	//"MatrÌcula" 

		TRPosition():New(oSecMat,"SRA",nOrdSra,{|| If (nAnaSin == 1 , (cAliasQry)->RA_FILIAL+(cAliasQry)->RA_MAT, " ")},.T.)

	//SECTION 03
	DEFINE SECTION oSecLan OF oReport TITLE OemToAnsi(STR0026) TABLES "SRC", "SRD", "SRV", "SRA"	//Verbas do Funcion·rio

		DEFINE CELL NAME "RA_MAT" OF oSecLan ALIAS "SRA"
		DEFINE CELL NAME "PDP"    OF oSecLan TITLE OemToAnsi(STR0027) SIZE 03 PICTURE "@!"	 	//"Cod."
		DEFINE CELL NAME "DESCP"  OF oSecLan TITLE OemToAnsi(STR0028) SIZE 14 PICTURE "@!" 		//"DescriÁ„o"
		DEFINE CELL NAME "REFERP" OF oSecLan TITLE OemToAnsi(STR0029) SIZE  If(cPaisLoc == "CHI", 04,08) //"Ref."
		DEFINE CELL NAME "VALORP" OF oSecLan TITLE OemToAnsi(STR0030) SIZE nSize				//"Valor"
		DEFINE CELL NAME "PIPEP"  OF oSecLan TITLE "|"        BLOCK {||"|"}

		DEFINE CELL NAME "PDD"    OF oSecLan TITLE OemToAnsi(STR0027) SIZE 03 PICTURE "@!"	 	//"Cod."
		DEFINE CELL NAME "DESCD"  OF oSecLan TITLE OemToAnsi(STR0028) SIZE 14 PICTURE "@!" 		//"DescriÁ„o"
		DEFINE CELL NAME "REFERD" OF oSecLan TITLE OemToAnsi(STR0029) SIZE If(cPaisLoc == "CHI",04,08)  //"Ref."
		DEFINE CELL NAME "VALORD" OF oSecLan TITLE OemToAnsi(STR0030) SIZE nSize				//"Valor"
		DEFINE CELL NAME "PIPED"  OF oSecLan TITLE "|"        BLOCK {||"|"}

		DEFINE CELL NAME "PDB"    OF oSecLan TITLE OemToAnsi(STR0027) SIZE 03 PICTURE "@!"	 	//"Cod."
		DEFINE CELL NAME "DESCB"  OF oSecLan TITLE OemToAnsi(STR0028) SIZE 15 PICTURE "@!" 		//"DescriÁ„o"    
		If cPaisLoc == "COS"
			DEFINE CELL NAME "REFERB" OF oSecLan TITLE OemToAnsi(STR0029) SIZE 08 					//"Ref."    
			oSecLan:Cell("REFERB"):SetHeaderAlign("RIGHT")
		Endif
		DEFINE CELL NAME "VALORB" OF oSecLan TITLE OemToAnsi(STR0030) SIZE nSize 				//"Valor"
	
		oSecLan:SetName("LANCAMENTO")
		oSecLan:Cell("RA_MAT"):Disable()
		oSecLan:Cell("REFERP"):SetHeaderAlign("RIGHT")
		oSecLan:Cell("VALORP"):SetHeaderAlign("RIGHT")
		oSecLan:Cell("VALORP"):lAutoSize := .F.
		oSecLan:Cell("REFERD"):SetHeaderAlign("RIGHT")
		oSecLan:Cell("VALORD"):SetHeaderAlign("RIGHT")
		oSecLan:Cell("VALORB"):SetHeaderAlign("RIGHT")
		oSecLan:SetTotalInLine(.F.)
 		oSecLan:Disable()
		oSecLan:SetDynamicKey(OemToAnsi(STR0004))	//"LanÁamentos"
				

	//SECTION 04
	DEFINE SECTION oSecNom OF oReport TITLE OemToAnsi(STR0040) TABLES "SRA","SQB","CTT","RCO" ORDERS aOrd	//"Filial / Nome"

		DEFINE CELL NAME "ESPACO"     OF oSecNom TITLE "" BLOCK {||" "}		//Recurso alternativo para que a section do funcion·rio n·o saia colada a collection.
		DEFINE CELL NAME "RA_FILIAL"  OF oSecNom ALIAS "SRA"
		DEFINE CELL NAME "RA_NOME"    OF oSecNom ALIAS "SRA"
		DEFINE CELL NAME "RA_MAT"     OF oSecNom ALIAS "SRA"
		DEFINE CELL NAME "CODFUNC"	  OF oSecNom TITLE OemToAnsi(STR0021) SIZE 5 BLOCK {||cCodFunc}			//"FunÁ„o"
		DEFINE CELL NAME "DESCFUNC"   OF oSecNom TITLE OemToAnsi(STR0028) SIZE 15 BLOCK {||Substr(cDescFunc,1,15)}
        
		DEFINE CELL NAME "RA_CC"	  OF oSecNom TITLE  SIZE 9 BLOCK {|| cCentroC := IIf (nAnaSin == 1, fBusHisFun((cAliasFun)->RA_FILIAL,(cAliasFun)->RA_MAT,dDataRef,2,,.T.), fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,2,,.T.) )} //busca informaÁ„o historicas
		DEFINE CELL NAME "CTT_DESC01" OF oSecNom TITLE OemToAnsi(STR0028) SIZE 20 BLOCK {|| cDescCC := IIf (nAnaSin == 1, fBusHisFun((cAliasFun)->RA_FILIAL,(cAliasFun)->RA_MAT,dDataRef,2,2,.T.), fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,2,2,.T.) )}
		DEFINE CELL NAME "RA_DEPTO"	  OF oSecNom TITLE OemToAnsi(STR0007) SIZE 9 BLOCK {|| cDepto := IIf (nAnaSin == 1, fBusHisFun((cAliasFun)->RA_FILIAL,(cAliasFun)->RA_MAT,dDataRef,3,,.T.), fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,3,,.T.) )}
		DEFINE CELL NAME "QB_DESCRIC" OF oSecNom TITLE OemToAnsi(STR0028)SIZE 20 BLOCK {|| cDescDepto := IIF( nAnaSin == 1, fBusHisFun((cAliasFun)->RA_FILIAL,(cAliasFun)->RA_MAT,dDataRef,3,2,.T.), fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,3,2,.T.) ) }
		
		DEFINE CELL NAME "RA_ADMISSA" OF oSecNom ALIAS "SRA" BLOCK {|| Dtoc(SRA->RA_ADMISSA) }
		DEFINE CELL NAME "RA_CATFUNC" OF oSecNom ALIAS "SRA" BLOCK {|| SRA->RA_CATFUNC }
		DEFINE CELL NAME "VALSAL"	  OF oSecNom TITLE OemToAnsi(STR0022) SIZE 20 PICTURE "@E 99,999,999,999.99" ;	//"Sal.: "
			BLOCK {||fBuscaValSal()}
		If cPaisLoc != "COS" 
			DEFINE CELL NAME "RA_DEPIR"   OF oSecNom ALIAS "SRA"
			If lDepSf
				DEFINE CELL NAME "RA_DEPSF"   OF oSecNom ALIAS "SRA"
			EndIf
			DEFINE CELL NAME "RA_HRSMES"  OF oSecNom ALIAS "SRA" 
		Endif 
		
		DEFINE CELL NAME "PERCADT"    OF oSecNom TITLE OemToAnsi(STR0023)	SIZE 3 		//"Perc.Adto.: "
		DEFINE CELL NAME "RA_CIC"     OF oSecNom ALIAS "SRA"
		If cPaisLoc != "CHI"  
			DEFINE CELL NAME "RA_CURP"    OF oSecNom ALIAS "SRA" 
			DEFINE CELL NAME "RA_RG"      OF oSecNom ALIAS "SRA"
			DEFINE CELL NAME "RA_TSIMSS"  OF oSecNom ALIAS "SRA" 
			DEFINE CELL NAME "RCO_NREPAT" OF oSecNom ALIAS "RCO"
		EndIf
		If lItemCLVL
			DEFINE CELL NAME "RA_ITEM"	  OF oSecNom ALIAS "SRA"
			DEFINE CELL NAME "CTD_DESC01" OF oSecNom ALIAS "CTD"
			DEFINE CELL NAME "RA_CLVL"	  OF oSecNom ALIAS "SRA"
			DEFINE CELL NAME "CTH_DESC01" OF oSecNom ALIAS "CTH"
		Endif		
		
		If cPaisLoc == "COS"                                
			DEFINE CELL NAME "RCO_POLRT" OF oSecNom ALIAS "RCO"
		Endif

		If lRaDtrec
			DEFINE CELL NAME "RA_DTREC"   OF oSecNom ALIAS "SRA" BLOCK {|| Dtoc(SRA->RA_DTREC) }
		Endif
		If lRaFecrei
			DEFINE CELL NAME "RA_FECREI"  OF oSecNom ALIAS "SRA" BLOCK {|| Dtoc(SRA->RA_FECREI)}
		Endif
		If lRaSalDia 
			DEFINE CELL NAME "RA_SALDIA"  OF oSecNom ALIAS "SRA"
		Endif
		If lRaSalInt
			DEFINE CELL NAME "RA_SALINT"  OF oSecNom ALIAS "SRA"			
		Endif
		
		If cPaisLoc == "CHI"
			DEFINE CELL NAME "RA_AFP"		OF oSecNom ALIAS "SRA"
			DEFINE CELL NAME "DESCAFP"		OF oSecNom TITLE OemToAnsi(STR0028) SIZE TamSx3('RCO_NOME')[1] BLOCK {||ObtCaMu("1", SRA->RA_AFP)}
			DEFINE CELL NAME "RA_OBRASOC"  OF oSecNom ALIAS "SRA"
			DEFINE CELL NAME "DESCOBR"  	OF oSecNom TITLE OemToAnsi(STR0028) SIZE TamSx3('RCO_NOME')[1] BLOCK {||ObtCaMu("2", SRA->RA_OBRASOC)}
		EndIf		
		
		
		DEFINE CELL NAME "RA_KEYLOC"  OF oSecNom ALIAS "SRA" 
		DEFINE CELL NAME "RGC_DESLOC" OF oSecNom ALIAS "RGC"
		DEFINE CELL NAME "ESPACO2"    OF oSecNom TITLE "" BLOCK {||" "}		//Recurso alternativo para saltar linha. 
		DEFINE CELL NAME "PROVDESC"   OF oSecNom TITLE "" SIZE nSIZP 

		oSecNom:SetLineStyle()                                                         	
		oSecNom:SetCols(3)
		oSecNom:SetTotalInLine(.F.) 
		oSecNom:Cell("ESPACO"    ):SetCellBreak(.T.)
		oSecNom:Cell("RA_MAT"    ):SetCellBreak(.T.) 
		oSecNom:Cell("DESCFUNC"  ):SetCellBreak(.T.)
		oSecNom:Cell("QB_DESCRIC"):SetCellBreak(.T.)
		oSecNom:Cell("CTT_DESC01"):SetCellBreak(.T.)
		oSecNom:Cell("ESPACO2"   ):SetCellBreak(.T.)
		If cPaisLoc == "MEX"  .OR. cPaisLoc == "CHI"
			oSecNom:Cell("RA_CATFUNC"):Disable()
			oSecNom:Cell("VALSAL"    ):Disable()
			oSecNom:Cell("RA_DEPIR"  ):Disable()
			oSecNom:Cell("RA_DEPSF"  ):Disable()
			oSecNom:Cell("PERCADT"   ):Disable()
			oSecNom:Cell("RA_HRSMES" ):Disable()
			
			If cPaisLoc == "MEX"
				oSecNom:Cell("RCO_NREPAT"):SetCellBreak(.T.)
				oSecNom:Cell("RA_SALINT" ):SetCellBreak(.T.)
			ENDIF	
		Else
			If cPaisLoc != "COS"
				oSecNom:Cell("RA_CIC"    ):Disable()
				If cPaisLoc != "CHI"
					oSecNom:Cell("RCO_NREPAT"):Disable()
					oSecNom:Cell("RA_RG"     ):Disable() 
				EndIf
				oSecNom:Cell("RA_HRSMES" ):SetCellBreak(.T.)				
            Else
				oSecNom:Cell("RCO_POLRT"):SetCellBreak(.T.)
			Endif
			If cPaisLoc != "CHI"
				oSecNom:Cell("RA_CURP"   ):Disable()
				oSecNom:Cell("RA_TSIMSS" ):Disable()
			EndIf
			If lRaDtRec
				oSecNom:Cell("RA_DTREC"  ):Disable()
			Endif
			If lRaFeCrei
				oSecNom:Cell("RA_FECREI" ):Disable()
			Endif
			If lRaSalDia 
				oSecNom:Cell("RA_SALDIA" ):Disable()
			Endif
			If lRaSalInt
				oSecNom:Cell("RA_SALINT" ):Disable()				
			Endif
			oSecNom:Cell("RA_KEYLOC" ):Disable()
		EndIf

		oSecNom:Disable()
		oSecNom:SetCharSeparator("")
		oSecNom:SetDynamicKey(OemToAnsi(STR0003))	//"Nome" 
		TRPosition():New(oSecNom,"SRA",nOrdSra,{|| If (nAnaSin == 1 , (cAliasQry)->RA_FILIAL+(cAliasQry)->RA_MAT, " ")},.T.)

	//SECTION 05
	DEFINE SECTION oSecCtc OF oReport TABLES "CTT" ORDERS aOrd TITLE OemToAnsi(STR0041) TOTAL IN COLUMN  // "C.Custo Cadastro"
		
		DEFINE CELL NAME "CTT_FILIAL" 	OF oSecCtc ALIAS "CTT"
		DEFINE CELL NAME "CTT_CUSTO"   	OF oSecCtc ALIAS "CTT" 
		DEFINE CELL NAME "CTT_DESC01"	OF oSecCtc ALIAS "CTT"

		oSecCtc:SetLineStyle()                                                         	
		oSecCtc:Disable()
		oSecCtc:SetDynamicKey(OemToAnsi(STR0005))	//"C.Custo Cad."


	//SECTION 06
	DEFINE SECTION oSecSqb OF oReport TABLES "SQB", "CTT", "SRA" ORDERS aOrd TITLE OemToAnsi(STR0046) TOTAL IN COLUMN // "Departamento"
		
		DEFINE CELL NAME "QB_FILIAL"	OF oSecSqb ALIAS "SQB"                
		DEFINE CELL NAME "QB_DEPTO"		OF oSecSqb TITLE OemToAnsi(STR0007)	SIZE 09 BLOCK {|| cDepto	:= Iif (nAnaSin == 1,  fBusHisFun((cAliasQry)->RA_FILIAL,(cAliasQry)->RA_MAT,dDataRef,3,,.T.), fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,3,,.T.) )}  //busca funÁ„o historica
		DEFINE CELL NAME "QB_DESCRIC"	OF oSecSqb TITLE OemToAnsi(STR0028)	SIZE 15 BLOCK {|| cDescDepto:= Iif (nAnaSin == 1,  fBusHisFun((cAliasQry)->RA_FILIAL,(cAliasQry)->RA_MAT,dDataRef,3,2,.T.), fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,3,2,.T.) )}
		
		DEFINE CELL NAME "RA_CC"		OF oSecSqb TITLE 					SIZE 09 BLOCK {|| cCentroC	:= fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,2,,.T.) } 
		DEFINE CELL NAME "CTT_DESC01"	OF oSecSqb TITLE OemToAnsi(STR0028)	SIZE 15 BLOCK {|| cDescCC 	:= fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,2,,.T.) }

		oSecSqb:SetLineStyle()                                                         	
		oSecSqb:Cell("QB_FILIAL"):Disable()
		oSecSqb:Disable()
		oSecSqb:SetDynamicKey(OemToAnsi(STR0007))	//"Depto."


	//SECTION 07
	DEFINE SECTION oSecCtm OF oReport TABLES "CTT" ORDERS aOrd TITLE OemToAnsi(STR0048) TOTAL IN COLUMN // "C.Custo Movimento"
		
		DEFINE CELL NAME "CTT_FILIAL" 	OF oSecCtm ALIAS "CTT" 
		DEFINE CELL NAME "CTT_CUSTO"   	OF oSecCtm ALIAS "CTT" 
		DEFINE CELL NAME "CTT_DESC01"	OF oSecCtm ALIAS "CTT" 

		oSecCtm:SetLineStyle()                                                         	
		oSecCtm:Disable()
		oSecCtm:SetDynamicKey(OemToAnsi(STR0006))	//"C.Custo Mov."


	//SECTION 08
	DEFINE SECTION oSecRgc OF oReport TABLES "RGC" ORDERS aOrd TITLE OemToAnsi(STR0049) TOTAL IN COLUMN // "Localidade Pagamento"
		
		DEFINE CELL NAME "RGC_FILIAL" 	OF oSecRgc ALIAS "RGC"
		DEFINE CELL NAME "RGC_KEYLOC"  	OF oSecRgc ALIAS "RGC"
		DEFINE CELL NAME "RGC_DESLOC"	OF oSecRgc ALIAS "RGC"

		oSecRgc:SetLineStyle()                                                         	
		oSecRgc:Cell("RGC_FILIAL"):Disable()
		oSecRgc:Disable()
		oSecRgc:SetDynamicKey(OemToAnsi(STR0008))	//"Loc.Pago"

	//SECTION 09
	DEFINE SECTION oSecDifLiq OF oReport TITLE "" // "Dif de Liquidos"
	
	//SECTION 10	
	DEFINE SECTION oSecQtdFun OF oReport TITLE OemToAnsi(STR0036)
	   	DEFINE CELL NAME "TOTFUNC" 	OF oSecQtdFun TITLE "" SIZE 150 
	
	//SECTION 11
	DEFINE SECTION oSecItem OF oReport TABLES "CTD", "CTT", "SRA" ORDERS aOrd TITLE OemToAnsi(STR0057) TOTAL IN COLUMN BREAK HEADER// "Item Cont·bil"
		
		DEFINE CELL NAME "CTD_FILIAL" 	OF oSecItem ALIAS "CTD" 
		DEFINE CELL NAME "CTD_ITEM"   	OF oSecItem ALIAS "CTD" 
		DEFINE CELL NAME "CTD_DESC01"	OF oSecItem ALIAS "CTD" 

		oSecItem:SetLineStyle()                                                         	
		oSecItem:Cell("CTD_FILIAL"):Disable()
		oSecItem:Disable()
		oSecItem:SetDynamicKey(OemToAnsi(STR0057))	//"Item Cont·bil
		
	//SECTION 12
	DEFINE SECTION oSecClvl OF oReport TABLES "CTH", "CTT", "SRA" ORDERS aOrd TITLE OemToAnsi(STR0058) TOTAL IN COLUMN // "Classe de Valor
		
		DEFINE CELL NAME "CTH_FILIAL" 	OF oSecClvl ALIAS "CTH" 
		DEFINE CELL NAME "CTH_CLVL"   	OF oSecClvl ALIAS "CTH" 
		DEFINE CELL NAME "CTH_DESC01"	OF oSecClvl ALIAS "CTH" 

		oSecClvl:SetLineStyle()                                                         	
		oSecCLVL:Cell("CTH_FILIAL"):Disable()
		oSecClvl:Disable()
		oSecClvl:SetDynamicKey(OemToAnsi(STR0058))	//"Classe de Valor

Return(oReport)


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒ	ƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ R106Imp    ≥ Autor ≥ Tania Bronzeri        ≥ Data ≥30/11/2007≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Relatorio de Folha de Pagamento                              ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ GPER106                                                      ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function R106Imp(oReport)
Local oSectionh		:= oReport:Section(1)
Local oSectLanc  	:= oReport:Section(3)
Local oSectFunc     
Local oSectCttc 
Local oSectDept
Local oSectLocp
Local oSectItem
Local oSectCLVL
Local cFiltro 		:= ""   
Local cFiltroC 		:= ""   
Local cFiltroD 		:= ""   
Local cSitQuery		:= ""
Local cCatQuery		:= ""
Local cVerQuery		:= ""
Local cIndCond		:= ""
Local cOrdemFun		:= ""
Local cOrdemLan		:= ""
Local cDescrVerbas	:= ""
Local cTitFil		:= ""
Local cTitUnN		:= ""
Local cTitEFil		:= ""
Local cTitCC		:= ""
Local cTitDp		:= "" 
Local cTitLp		:= ""
Local cTitPd		:= ""
Local cTitFun		:= ""
Local cTitItem		:= ""
Local cTitCLVL		:= ""
Local cSinal		:= ""
Local cStatus		:= "" 
Local cBrFil		:= ""
Local cBrCc			:= ""
Local cBrDep		:= ""
Local cCpoAls		:= ""
Local cCpoAlsC		:= ""
Local cCpoAlsD		:= ""
Local cCpoView		:= ""
Local cCpoViewC		:= ""
Local cCpoViewD		:= ""
Local cCpoAdView	:= ""
Local cCpoDelim		:= "" 
Local cCpoDelimC	:= ""
Local cCpoDelimD	:= ""
Local cCpoAdic		:= ""
Local cCpoCcRc		:= ""
Local cCpoCcRd		:= ""
Local cJoin			:= ""
Local cJoinC		:= ""
Local cJoinD		:= ""
Local cJoinMex		:= ""
Local cCCpoQuebra	:= ""
Local cDCpoQuebra	:= ""
Local cJoinView		:= ""
Local cOrgJoin		:= ""
Local cNotDel		:= ""
Local cFilVerba		:= ""
Local cFilPd		:= ""
Local cCountQ		:= ""
Local cMes			:= ""
Local cAno			:= ""
Local cChaveArq		:= ""
Local cNumPg		:= Space(2)
Local cExtraC		:= "%%"                
Local cExtraD		:= "%%"
Local cGroupEC		:= "%%"               
Local cGroupED		:= "%%" 
Local nReg			:= 0
Local nCont			:= 0 
Local nExist		:= 0
Local nPos			:= 0
Local nQ			:= 0 
Local lQ			:= .T.     
Local lShar			:= .T.
Local bLancamentos  := {|oSelf|fImprimeLanca(oSelf)}
Local bLancSint		:= {|oSelf|fImprSint(oSelf)}
Local bBlock			:= {}
Local aChaveArq		:= array(2)
Local cCoalese		:= "" 
Local cDepenContr	:= ""  
Local cCpoMex		:= ""


Local cFilSRASRC:= fGR106join("SRA", "SRC","%")
Local cFilSRASRD:= fGR106join("SRA", "SRD","%")
Local cFilSRASQB:= fGR106join("SRA", "SQB","%")
Local cFilSRARCO:= fGR106join("SRA", "RCO","%")
Local cFilSRARGC:= fGR106join("SRA", "RGC","%")
Local cFilSRCSRV:= fGR106join("SRC", "SRV","%")
Local cFilSRDSRV:= fGR106join("SRD", "SRV","%")

Private aVerbas		:= {}
Private aVerbasRet	:= {}
Private aVerbasSin	:= {}
Private aPerAberto	:= {}
Private aPerFechado	:= {}
Private nHrsMes		:= 0
Private nSalario	:= 0 
Private cCpoQuebra	:= "" 
Private c2CpoQbr	:= "" 


nOrdSra 	:= RetOrdem("RA_FILIAL+RA_MAT")
nOrdem		:= oReport:GetOrder()
cCpoView	:= "%RAFILIAL RA_FILIAL"
cCpoAls		:= "%RA_FILIAL RAFILIAL"

If nOrdem == 1		//MatrÌcula
	oSectFunc 	:= oReport:Section(2)
ElseIf nOrdem == 2		//Nome
	oSectFunc 	:= oReport:Section(4)
ElseIf nOrdem == 3		//C.Custo Cadastro + MatrÌcula
	oSectCttc	:= oReport:Section(5)
	oSectFunc 	:= oReport:Section(2)
	If nAnaSin == 1	//AnalÌtico
		oSectFunc:Cell("RA_CC"     ):Disable()
		oSectFunc:Cell("CTT_DESC01"):Disable()  
	EndIf
ElseIf nOrdem == 4		//C.Custo Cadastro + Nome
	oSectCttc	:= oReport:Section(5)
	oSectFunc 	:= oReport:Section(4)
	If nAnaSin == 1	//AnalÌtico
		oSectFunc:Cell("RA_CC"     ):Disable()
		oSectFunc:Cell("CTT_DESC01"):Disable() 
	EndIf
ElseIf nOrdem == 5		//C.Custo Movimento + MatrÌcula
	oSectCttc	:= oReport:Section(7)
	oSectFunc 	:= oReport:Section(2)
	If nAnaSin == 1	//AnalÌtico
		oSectFunc:Cell("RA_CC"     ):Disable()
		oSectFunc:Cell("CTT_DESC01"):Disable() 
	EndIf
ElseIf nOrdem == 6		//C.Custo Movimento + Nome
	oSectCttc	:= oReport:Section(7)
	oSectFunc 	:= oReport:Section(4)
	If nAnaSin == 1	//AnalÌtico
		oSectFunc:Cell("RA_CC"     ):Disable()
		oSectFunc:Cell("CTT_DESC01"):Disable() 
	EndIf
ElseIf nOrdem == 7		//Depto + MatrÌcula
	oSectDept	:= oReport:Section(6)
	oSectFunc 	:= oReport:Section(2)
	oSectDept:Cell("QB_FILIAL" ):Enable()
	If nAnaSin == 1	//AnalÌtico
		oSectFunc:Cell("RA_DEPTO"  ):Disable()
		oSectFunc:Cell("QB_DESCRIC"):Disable()  
	EndIf
ElseIf nOrdem == 8		//Depto + Nome
	oSectDept	:= oReport:Section(6)
	oSectFunc 	:= oReport:Section(4)
	oSectDept:Cell("QB_FILIAL" ):Enable()
	If nAnaSin == 1	//AnalÌtico
		oSectFunc:Cell("RA_DEPTO"  ):Disable()
		oSectFunc:Cell("QB_DESCRIC"):Disable()  
	EndIf
ElseIf nOrdem == 9		//C.Custo Cadastro + Depto + MatrÌcula
	oSectCttc	:= oReport:Section(7)
	oSectDept	:= oReport:Section(6)
	oSectFunc 	:= oReport:Section(2)
	oSectFunc:Cell("RA_CC"     ):Disable()
	oSectFunc:Cell("CTT_DESC01"):Disable()  
ElseIf nOrdem == 10		//C.Custo Cadastro + Depto + Nome
	oSectCttc	:= oReport:Section(7)
	oSectDept	:= oReport:Section(6)
	oSectFunc 	:= oReport:Section(4)
	oSectFunc:Cell("RA_CC"     ):Disable()
	oSectFunc:Cell("CTT_DESC01"):Disable() 
ElseIf nOrdem == 11		//Loc.Pago + MatrÌcula
	oSectLocp	:= oReport:Section(8)
	oSectFunc 	:= oReport:Section(2)
	If nAnaSin == 1	//AnalÌtico
		oSectFunc:Cell("RA_KEYLOC" ):Disable() 
		oSectFunc:Cell("RGC_DESLOC"):Disable()	
	EndIf
ElseIf nOrdem == 12		//Loc.Pago + Nome
	oSectLocp	:= oReport:Section(8)
	oSectFunc 	:= oReport:Section(4)
	If nAnaSin == 1	//AnalÌtico
		oSectFunc:Cell("RA_KEYLOC" ):Disable()
		oSectFunc:Cell("RGC_DESLOC"):Disable()	
	EndIf
ElseIf nOrdem == 13		//C.Custo Movimento + Item + CLVL + MatrÌcula
	oSectCttc	:= oReport:Section(7)
	oSectCttc:lHeaderBreak := .T.
	
	oSectItem	:= oReport:Section(11)
	oSectItem:lHeaderBreak := .T.

	oSectCLVL	:= oReport:Section(12)
	oSectFunc 	:= oReport:Section(2)
	oSectFunc:lHeaderBreak := .T.
	
	If nAnaSin == 1	//AnalÌtico	
		oSectFunc:Cell("RA_CC"     ):Disable()
		oSectFunc:Cell("CTT_DESC01"):Disable() 
	Endif
EndIf

If lItemCLVL
	oSectFunc:Cell("RA_ITEM"     ):Disable()
	oSectFunc:Cell("CTD_DESC01"):Disable()			
	oSectFunc:Cell("RA_CLVL"     ):Disable()
	oSectFunc:Cell("CTH_DESC01"):Disable()	
Endif
	
oSectFunc:SetName("FUNCIONARIO")
oSectFunc:SetLineCondition( { || Eval(bBlock) } )

cProcesso	:= mv_par01
cRoteiro	:= mv_par02
cPeriodo	:= mv_par03
cPagamento	:= mv_par04
cSituacao   := mv_par10
cCategoria 	:= mv_par11
nTpContr 	:= mv_par12						//Tipo Contrato:  1=Indeterminado; 2=Determinado; 3=Ambos
nAnaSin   	:= mv_par13						//Tipo Relatorio: 1=Analitico; 2=Sintetico
lBrkCc		:= Iif(mv_par14 == 1 .And. mv_par13 == 1,.T.,.F.)	//Salta Pag. quebra C.Custo: 1=Sim; 2=Nao
lBrkDp		:= Iif(mv_par15 == 1 .And. mv_par13 == 1,.T.,.F.)	//Salta Pag. quebra Depto:   1=Sim; 2=Nao
lImpFil  	:= Iif(mv_par16 == 1,.T.,.F.)	//Imprime totais por Filial: 1=Sim; 2=Nao
lImpEmp  	:= Iif(mv_par17 == 1,.T.,.F.)	//Imprime totais por Empr.:  1=Sim; 2=Nao
lImpNiv		:= Iif(mv_par18 == 1,.T.,.F.)	//Imprime niveis CCusto:	 1=Sim; 2=Nao
lUnicNV  	:= Iif(mv_par19 == 1,.T.,.F.)	//Imprime apenas niveis:	 1=Sim; 2=Nao
nTipCC   	:= mv_par20						//Tipo Impressao C.Custo: 1=Codigo; 2=Descricao; 3=Ambos
nTipDp		:= mv_par21						//Tipo Impressao Depto:   1=Codigo; 2=Descricao; 3=Ambos
lImpBase    := Iif(mv_par22 == 1,.T.,.F.)	//Imprimir Bases: 		  1=Sim; 2=Nao

If cPaisLoc == "CHI"
	cCaja:=ObtCaMu("5")
	CMutual:=ObtCaMu("4")
EndIf

cTitulo := fDesc( "SRY" , cRoteiro, "RY_DESC" , , xFilial("SRY") , RetOrdem( "SRY","RY_FILIAL+RY_CALCULO" ) )
oReport:SetTitle(AllTrim(cTitulo))

If nOrdem == 13 .And. nAnaSin == 2
	lSint := .T.
	nAnaSin := 1
Else
	lSint := .F.
Endif

If ( nAnaSin == 1)
   bBlock := {|| dbSelectArea("SRA"), SRA->(dbSetOrder(1)), SRA->(MsSeek((cAliasQry)->RA_FILIAL+(cAliasQry)->RA_MAT)), fBuscaFunc(dDataRef, @cCodFunc, @cDescFunc),  fCtrlDtRA(oSectFunc)}
ElseIf( nAnaSin == 2 )
	bBlock := {|| .T. }
	oSectLanc:SetParentRecno()
	oSectLanc:SetNoSkip()
	
EndIf

If cPaisLoc == "MEX" //.OR. cPaisLoc == "CHI"
	lDifLiq		:= Iif(mv_par23 == 1,.T.,.F.)	//Imprime Difer.Liquidos: 1=Sim; 2=Nao
	lSumaVerba	:= Iif(mv_par24 == 1,.T.,.F.)	//Sumariza Verbas: 1=Sim; 2=Nao
Else
	lDifLiq 	:= .F.
	lSumaVerba  := IIf(cPaisLoc == "COS", lAglutPd, .F.)
EndIf

If lUsaArqui 	//Se uas Arquitetura Organizadional (SIGAORG)
	cCodVisao	:= mv_par25
	cCodDepto	:= mv_par26
Else
	cCodVisao	:= ""
	cCodDepto	:= ""
EndIf  

If !Empty(cCodVisao + cCodDepto)
	aChaveArq	:= fQueryVisao()
	cChaveArq	:= aChaveArq[2]
	lShar		:= Iif(Empty(aChaveArq[1]),.T.,.F.)
	cOrgJoin	:= " INNER JOIN (SELECT RD4.RD4_FILIDE, RD4.RD4_CODIDE, RD4.RD4_CHAVE "
	cOrgJoin	+= " FROM " + RetSqlName("RD4") + " RD4 "
	cOrgJoin	+= " WHERE RD4_CHAVE LIKE '" + AllTrim(cChaveArq) + "%' AND RD4.D_E_L_E_T_ <> '*' ) TVRD4 "
	cOrgJoin	+= " ON SRA.RA_DEPTO = TVRD4.RD4_CODIDE "
	If !lShar
		cOrgJoin+= " AND SRA.RA_FILIAL = TVRD4.RD4_FILIDE "
	EndIf
	
    oSectionh:Cell("DTPAGTO"):SetCellBreak(.T.)
	DEFINE CELL NAME "ARQORG"  OF oSectionh TITLE OemToAnsi(STR0051) SIZE 125	;	//"Arquitetura Organizacional - " 
				BLOCK {|| OemToAnsi(STR0052) + AllTrim(cCodVisao) + " / " + 	;	//"Vis„o: "
					      OemToAnsi(STR0007) + AllTrim(cCodDepto)}					//"Depto.: "  	

EndIf

If nTipCC == 1              	//-- Codigo C.Custo 
	oSectFunc:Cell("CTT_DESC01"):Disable()
ElseIf nTipCC == 2          	//-- Descricao C.Custo
	oSectFunc:Cell("RA_CC"     ):Disable()
EndIf

If nTipDp == 1              	//-- Codigo Depto.
	oSectFunc:Cell("QB_DESCRIC"):Disable()
ElseIf nTipDp == 2          	//-- Descricao Depto.
	oSectFunc:Cell("RA_DEPTO"  ):Disable()
EndIf

If (nAnaSin == 1 .And. !lSint)	//AnalÌtico

	oSectFunc:Cell("PROVDESC"):Enable()
	If lImpBase 
		oSectFunc:Cell("PROVDESC"  ):SetBlock({||OemToAnsi(STR0024)})
			//"        P R O V E N T O S                              D E S C O N T O S                              B A S E S"
	Else	
		oSectLanc:Cell("PDB"     ):SetTitle("")	
		oSectLanc:Cell("DESCB"     ):SetTitle("")	
		oSectLanc:Cell("VALORB"     ):SetTitle("")	
		
		oSectLanc:Cell("PDB"     ):Hide()
		oSectLanc:Cell("DESCB"   ):Hide()
		oSectLanc:Cell("VALORB"  ):Hide()
		oSectFunc:Cell("PROVDESC"):SetBlock({||OemToAnsi(STR0025)})
			//"        P R O V E N T O S                              D E S C O N T O S "
	EndIf 
Else 
	oSectFunc:Cell("PROVDESC"):Disable()
Endif

cNumPg := If (cPagamento == "99" , Nil , cPagamento)
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥Esta funÁ„o busca todos os periodos em aberto e fechado dos funcionarios.≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
RetPerAbertFech(cProcesso,cRoteiro,cPeriodo,cPagamento,,,@aPerAberto,@aPerFechado)

If Empty(aPerAberto) .And. Empty(aPerFechado)
   MsgAlert(STR0031,STR0032)	//admin"Nao foi encontrado nenhum periodo" ### "Verifique Par‚metros de Impress„o."
   Return
Endif          

If (nPos:=aScan(aPerAberto, {|x| x[1] == cPeriodo .And. x[2] == cNumPg})) > 0
	cMes		:= aPerAberto[nPos,3]
	cAno		:= aPerAberto[nPos,4]		
	dDtPerIni   := aPerAberto[nPos,5]
	dDtPerFim   := aPerAberto[nPos,6]
	dDtPago		:= aPerAberto[nPos,7]
Elseif (nPos:=aScan(aPerFechado, {|x| x[1] == cPeriodo .And. x[2] == cNumPg})) > 0
	cMes		:= aPerFechado[nPos,3]
	cAno		:= aPerFechado[nPos,4]		
	dDtPerIni   := aPerFechado[nPos,5]
	dDtPerFim   := aPerFechado[nPos,6]
	dDtPago		:= aPerFechado[nPos,7]
Endif 

//--Montagem do dDataRef sobre o Periodo
dDataRef	:= CtoD("01/" + cMes + "/" + cAno)
cMesAnoRef	:= StrZero(Month(dDataRef),2) + StrZero(Year(dDataRef),4)
cAnoMesRef	:= Right(cMesAnoRef,4) + Left(cMesAnoRef,2)

If cPagamento # "99"
	cTitulo += AllTrim(GR040RetPer( cPagamento, cPeriodo ))
Else
	cTitulo += " / "+Upper(MesExtenso(Month(dDataRef)))+OemToAnsi(STR0035)+STR(YEAR(dDataRef),4) 	//" DE "
EndIf

If nAnaSin	== 1 	//Analitico	
	If !lSint
		cTitulo += " - " + OemToAnsi(STR0033)	//AnalÌtico
	Else 
		cTitulo += " - " + OemToAnsi(STR0034)	//Sintetico
	Endif
	If nOrdem == 1
		cTitulo += " - " + OemToAnsi(STR0002)	//MatrÌcula
	ElseIf nOrdem == 2
		cTitulo += " - " + OemToAnsi(STR0003)	//Nome    
	Else
		oSectFunc:Cell("RA_FILIAL" ):Disable()
		If nOrdem == 9 .Or. nOrdem == 10
			oSectFunc:Cell("RA_DEPTO"  ):Disable()			
			oSectFunc:Cell("QB_DESCRIC"):Disable()
		EndIf
	EndIf
	oSectFunc:OnPrintLine(bLancamentos)
	oSectLanc:OnPrintLine(bLancamentos)
	
	If cPaisLoc <> "COL"		
		oSectFunc:Cell("RA_CATFUNC"):SetBlock({||(cAliasFun)->RA_CATFUNC})
	End If
	oSectFunc:Cell("PERCADT"   ):SetBlock({||StrZero((cAliasFun)->RA_PERCADT,3)})
	oSectFunc:Cell("RA_KEYLOC" ):SetBlock({||fBusHisFun((cAliasFun)->RA_FILIAL,(cAliasFun)->RA_MAT,dDtPerFim,6,,.T.)})
Else	//SintÈtico 
	cTitulo += " - " + OemToAnsi(STR0034)	//Sintetico 
	oSectFunc:OnPrintLine(bLancSint)  
	oSectLanc:OnPrintLine(bLancSint) 
	oSectFunc:Cell("ESPACO"	   ):Disable()
	oSectFunc:Cell("RA_FILIAL" ):Disable()
	oSectFunc:Cell("RA_MAT"    ):Disable()			
	oSectFunc:Cell("RA_NOME"   ):Disable()			
	oSectFunc:Cell("CODFUNC"   ):Disable()			
	oSectFunc:Cell("DESCFUNC"  ):Disable()			
	oSectFunc:Cell("RA_ADMISSA"):Disable()			
	oSectFunc:Cell("RA_CATFUNC"):Disable()			
	oSectFunc:Cell("VALSAL"    ):Disable()
	If cPaisLoc == "COS"     
		oSectFunc:Cell("RCO_POLRT"):Disable()
	Else			
		oSectFunc:Cell("RA_DEPIR"  ):Disable()			
		If lDepSf
			oSectFunc:Cell("RA_DEPSF"  ):Disable()			
		EndIf
		oSectFunc:Cell("RA_HRSMES" ):Disable()			
	Endif
	oSectFunc:Cell("PERCADT"   ):Disable()			
	oSectFunc:Cell("RA_CIC"    ):Disable()			
	If cPaisLoc != "CHI"
		oSectFunc:Cell("RA_CURP"   ):Disable()			
		oSectFunc:Cell("RA_RG"     ):Disable()			
		oSectFunc:Cell("RA_TSIMSS" ):Disable()			
		oSectFunc:Cell("RCO_NREPAT"):Disable()	
	Else	
		oSectFunc:Cell("RA_AFP"   ):Disable()			
		oSectFunc:Cell("DESCAFP"     ):Disable()			
		oSectFunc:Cell("RA_OBRASOC" ):Disable()			
		oSectFunc:Cell("DESCOBR"):Disable()		
	EndIf		
	If lRaDtRec
		oSectFunc:Cell("RA_DTREC"  ):Disable()			
	Endif
	If lRaFeCrei
		oSectFunc:Cell("RA_FECREI" ):Disable()			
	Endif
	If lRaSalDia .AND. cPaisLoc <> "CHI" 
		oSectFunc:Cell("RA_SALDIA" ):Disable()			
	Endif
	If lRaSalInt
		oSectFunc:Cell("RA_SALINT" ):Disable()					
	Endif

	If nOrdem == 1 .Or. nOrdem == 2
		oSectFunc:Cell("RA_DEPTO"):Disable()			
		oSectFunc:Cell("QB_DESCRIC"):Disable()			
		oSectFunc:Cell("RA_CC"):Disable()
		oSectFunc:Cell("CTT_DESC01"):Disable()
		oSectFunc:Cell("RA_KEYLOC" ):Disable()
		oSectFunc:Cell("RGC_DESLOC"):Disable()	
	EndIf

	If nOrdem == 3 .Or. nOrdem == 4 .Or. nOrdem == 5 .Or. nOrdem == 6	//C.Custo
		oSectFunc:Cell("RA_DEPTO"  ):Disable()
		oSectFunc:Cell("QB_DESCRIC"):Disable()			
		oSectFunc:Cell("RA_KEYLOC" ):Disable()
		oSectFunc:Cell("RGC_DESLOC"):Disable()			
	EndIf

	If nOrdem == 7 .Or. nOrdem == 8										//Depto.
		oSectFunc:Cell("RA_CC"     ):Disable()
		oSectFunc:Cell("CTT_DESC01"):Disable()                                 
		oSectDept:Cell("CTT_DESC01"):Disable()
		oSectFunc:Cell("RA_KEYLOC" ):Disable()			
		oSectFunc:Cell("RGC_DESLOC"):Disable()			
	EndIf     

	If nOrdem == 9 .Or. nOrdem == 10          							//C.Custo + Depto.
		oSectDept:Cell("QB_DEPTO"  ):Disable()
		oSectDept:Cell("QB_DESCRIC"):Disable() 
		oSectFunc:Cell("RA_FILIAL" ):Disable()
		oSectFunc:Cell("RA_KEYLOC" ):Disable()
		oSectFunc:Cell("RGC_DESLOC"):Disable()			
	EndIf			

	If nOrdem == 11 .Or. nOrdem == 12
		oSectFunc:Cell("RA_DEPTO"  ):Disable()			
		oSectFunc:Cell("QB_DESCRIC"):Disable()			
		oSectFunc:Cell("RA_CC"     ):Disable()
		oSectFunc:Cell("CTT_DESC01"):Disable()                                 
	EndIf      
	
	If nOrdem == 13 // C.Custo + Item + CLVL
		oSectItem:Hide()										
		oSectCLVL:Hide()										
		oSectFunc:Hide()										
		oSectLanc:Hide()										
	Endif
EndIf

If nOrdem == 3 .Or. nOrdem == 4
	cTitulo += " - " + OemToAnsi(STR0041)	//"C.Custo Cadastro"
ElseIf nOrdem == 5 .Or. nOrdem == 6 
	cTitulo += " - " + OemToAnsi(STR0048)	//"C.Custo Movimento"
ElseIf nOrdem == 7 .Or. nOrdem == 8
	cTitulo += " - " + OemToAnsi(STR0046)	//"Departamento"
ElseIf nOrdem == 9 .Or. nOrdem == 10
	cTitulo += " - " + OemToAnsi(STR0048) + " + " + OemToAnsi(STR0046)	//"C.Custo Movimento"##"Departamento"
ElseIf nOrdem == 11 .Or. nOrdem == 12
	cTitulo += " - " + OemToAnsi(STR0049)	//"Localidade Pagamento"   
ElseIf nOrdem == 13
	cTitulo += " - " + OemToAnsi(STR0048) + " - " + OemToAnsi(STR0057) + " - " + OemToAnsi(STR0058)	//"C.Custo Movimento + Item + Classe Valor"   
EndIf  

//imprime total de funcinarios impressos
If (nAnaSin == 1 .And. !lSint)    //analitico
   	DEFINE BREAK oBreakQtdFun OF oSectFunc   WHEN {||(cAliasFun)->RA_FILIAL} 		
	DEFINE FUNCTION NAME "UQTDFUN"    FROM oSectFunc:Cell("PROVDESC") FUNCTION ONPRINT BREAK oBreakQtdFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0053) PICTURE "@!" FORMULA {|| fCountTotFunc()}
   		
	oBreakQtdFun:OnBreak({|x,y|cTitFun:=OemToAnsi(STR0002)})	
    oBreakQtdFun:SetTotalText({||cTitFun})
    oBreakQtdFun:SetTotalInLine(.F.)   
EndIf


If ( lDifLiq .and. ( nAnaSin == 1 .And. !lSint) )
	oSectDifLiq	:= oReport:Section(9)	 		
	DEFINE CELL NAME "DIFLIQ" 	OF oSectDifLiq TITLE "" SIZE 150 
	oSectDifLiq:SetLineStyle()
	
   	DEFINE BREAK oBreakDifLiq OF oSectFunc   WHEN {||(cAliasFun)->RA_FILIAL+(cAliasFun)->RA_MAT} 		
	DEFINE FUNCTION NAME "UDIFLIQ"    FROM oSectFunc:Cell("PROVDESC") FUNCTION ONPRINT BREAK oBreakDifLiq NO END SECTION NO END REPORT TITLE OemToAnsi(STR0053) PICTURE "@!" FORMULA {|| fCalcDifLiq(oSectLanc:GetFunction("ULIQVALOR"):GetLastValue())}
   		
	oBreakDifLiq:OnBreak({|x,y|cTitFun:=OemToAnsi(STR0054)})	
    oBreakDifLiq:SetTotalText({||cTitFun})
    oBreakDifLiq:SetTotalInLine(.F.)   
EndIf    

If nAnaSin == 1 .And. !lSint	//AnalÌtico
	DEFINE BREAK oBreakFun OF oSectFunc   WHEN {||(cAliasFun)->RA_FILIAL+(cAliasFun)->RA_MAT} 
	DEFINE FUNCTION NAME "UTOTREFERP" FROM oSectLanc:Cell("REFERP") FUNCTION SUM     BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99"        	//"Ref."
	DEFINE FUNCTION NAME "UTOTVALORP" FROM oSectLanc:Cell("VALORP") FUNCTION SUM     BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"	//"Valor"
	DEFINE FUNCTION NAME "UTOTREFERD" FROM oSectLanc:Cell("REFERD") FUNCTION SUM     BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99"  		//"Ref."
	DEFINE FUNCTION NAME "UTOTVALORD" FROM oSectLanc:Cell("VALORD") FUNCTION SUM     BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"  	//"Valor"
	DEFINE FUNCTION NAME "ULIQDESC"   FROM oSectLanc:Cell("DESCB" ) FUNCTION ONPRINT BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@!"     FORMULA {|| OemToAnsi(STR0039) } 	//"Liquido:"
	DEFINE FUNCTION NAME "ULIQVALOR"  FROM oSectLanc:Cell("VALORB") FUNCTION ONPRINT BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("UTOTVALORP"):GetLastValue() - oSectLanc:GetFunction("UTOTVALORD"):GetLastValue()) } 	//"Liquido:"
			
	oBreakFun:OnBreak({|x,y|cTitFun:=OemToAnsi(STR0037)+" "+Subs(x,3,Len(x)-2)})	//"Totais Funcion·rio "
   	oBreakFun:SetTotalText({||cTitFun})
   	oBreakFun:SetTotalInLine(.F.)  
EndIf 
  	                                                      
If nOrdem == 7 .Or. nOrdem == 8	 .Or. nOrdem == 9 .Or. nOrdem == 10	//Departamento
	If nAnaSin == 1	//AnalÌtico
		DEFINE BREAK oBreakDp  OF oSectDept WHEN  oSectDept:Cell("QB_DEPTO" ) 
		oBreakDp:lPageBreak := lBrkDp

		If nOrdem == 7 .Or. nOrdem == 8
			DEFINE BREAK oBreakFil OF oReport   WHEN  oSectDept:Cell("QB_FILIAL")
			If lCorpManage
				If lUniNeg
					DEFINE BREAK oBreakUnN OF oReport   WHEN  { || Substr(SQB->QB_FILIAL, nStartUnN, nUnNLength) }
				EndIf
				If lEmpFil
					DEFINE BREAK oBreakEFil OF oReport   WHEN  { || Substr(SQB->QB_FILIAL, nStartEmp, nEmpLength) }
				EndIf
			EndIf
		EndIf
	Else			//SintÈtico   
		oSectFunc:Cell("RA_DEPTO"):SetBlock({||(cAliasQry)->RA_DEPTO})
		oSectFunc:Cell("QB_DESCRIC"):SetBlock({||(cAliasQry)->QB_DESCRIC})
		If nOrdem == 7 .Or. nOrdem == 8
			cCpoQuebra	:= "RA_DEPTO"
			cCpoAls		+= ", RA_DEPTO RADEPTO"
			cCpoView	+= ", RADEPTO RA_DEPTO"                                      
			DEFINE BREAK oBreakDp  OF oReport WHEN  oSectFunc:Cell("RA_DEPTO" ) TITLE OemToAnsi(STR0047) //"Total do Departamento"
			oBreakDp:lPageBreak := lBrkDp

		   	DEFINE BREAK oBreakFil OF oReport WHEN  oSectFunc:Cell("RA_FILIAL") TITLE OemToAnsi(STR0030) //"Total da Filial "
			If lCorpManage
				If lUniNeg
					DEFINE BREAK oBreakUnN OF oReport   WHEN  { || Substr((cAliasFun)->RA_FILIAL, nStartUnN, nUnNLength) } TITLE OemToAnsi(STR0030) //"Total da Filial "
				EndIf
				If lEmpFil
					DEFINE BREAK oBreakEFil OF oReport   WHEN  { || Substr((cAliasFun)->RA_FILIAL, nStartEmp, nEmpLength) }
				EndIf
			EndIf   
		Else	//nOrdem == 9 .Or. nOrdem == 10
			cCpoQuebra	:= "RA_DEPTO"
			c2CpoQbr	:= "RA_CC"
			cCpoAls		+= ", RA_CC RACC, RA_DEPTO RADEPTO"
			cCpoView	+= ", RACC RA_CC, RADEPTO RA_DEPTO"                                      
			
			DEFINE BREAK oBreakDp  OF oSectFunc WHEN  oSectFunc:Cell("RA_DEPTO" ) TITLE OemToAnsi(STR0047) //"Total do Departamento"
			oBreakDp:lPageBreak := lBrkDp
		EndIf
	EndIf
	DEFINE FUNCTION NAME "DTOTREFERP" FROM oSectLanc:Cell("REFERP") FUNCTION SUM     BREAK oBreakDp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99"         	//"Ref."
	DEFINE FUNCTION NAME "DTOTVALORP" FROM oSectLanc:Cell("VALORP") FUNCTION SUM     BREAK oBreakDp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"   	//"Valor"
	DEFINE FUNCTION NAME "DTOTREFERD" FROM oSectLanc:Cell("REFERD") FUNCTION SUM     BREAK oBreakDp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99" 			//"Ref."
	DEFINE FUNCTION NAME "DTOTVALORD" FROM oSectLanc:Cell("VALORD") FUNCTION SUM     BREAK oBreakDp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"  	//"Valor"
	DEFINE FUNCTION NAME "DLIQDESC"   FROM oSectLanc:Cell("DESCB" ) FUNCTION ONPRINT BREAK oBreakDp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@!"     FORMULA {|| OemToAnsi(STR0039) } 	//"Liquido:"
	DEFINE FUNCTION NAME "DLIQVALOR"  FROM oSectLanc:Cell("VALORB") FUNCTION ONPRINT BREAK oBreakDp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("DTOTVALORP"):GetLastValue() - oSectLanc:GetFunction("DTOTVALORD"):GetLastValue()) } 	//"Liquido:"

	oBreakDp:OnBreak({|x,y|cTitDp:=OemToAnsi(STR0047)+" "+x})	//"Total Departamento "
   	oBreakDp:SetTotalText({||cTitDp})
   	oBreakDp:SetTotalInLine(.F.)                                                                
			
	If nAnaSin == 1 
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText() + " " + oSectLanc:Cell("DESCP"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERP"):GetValue(.T.)}	BREAK oBreakDp TITLE OemToAnsi(STR0043) PICTURE "@E 99,999.99"			NO END SECTION	NO END REPORT	//"Proventos"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText()} CONTENT {|| oSectLanc:Cell("VALORP"):GetValue(.T.)} BREAK oBreakDp TITLE OemToAnsi(STR0030) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Valor"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText() + " " + oSectLanc:Cell("DESCD"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERD"):GetValue(.T.)}	BREAK oBreakDp TITLE OemToAnsi(STR0044) PICTURE "@E 99,999.99"			NO END SECTION	NO END REPORT	//"Descontos"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText()} CONTENT {|| oSectLanc:Cell("VALORD"):GetValue(.T.)}	BREAK oBreakDp TITLE OemToAnsi(STR0030) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Valor"

		If lImpBase
			If cPaisLoc == "COS"
				DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDB"):GetText() + " " + oSectLanc:Cell("DESCB"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERB"):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0045) PICTURE "@E 99,999.99"			NO END SECTION NO END REPORT	//"Descontos"
				DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDB"):GetText()} CONTENT {|| oSectLanc:Cell("VALORB"):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"	NO END SECTION NO END REPORT	//"Valor"		
			Else		
				DEFINE COLLECTION OF oSectLanc FUNCTION SUM FORMULA {|| oSectLanc:Cell("PDB"):GetText() + " " + oSectLanc:Cell("DESCB"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("VALORB"):GetValue(.T.)} BREAK oBreakDp TITLE OemToAnsi(STR0045) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Bases"
			Endif
		EndIf
	EndIf
EndIf

If nOrdem == 3 .Or. nOrdem == 4 .Or. nOrdem == 5 .Or. nOrdem == 6 .Or. nOrdem == 9 .Or. nOrdem == 10 .Or. nOrdem == 13		//Centro de Custo
	If nAnaSin == 1	//AnalÌtico
		If nOrdem == 13	//Item Cont·bil e Classe de Valor
			DEFINE BREAK oBreakCLVL OF oReport   WHEN  {||((cAliasFun)->CTH_FILIAL+(cAliasFun)->CTT_CUSTO+(cAliasFun)->CTD_ITEM+(cAliasFun)->CTH_CLVL)} 			
			DEFINE BREAK oBreakItem OF oReport   WHEN  {||((cAliasFun)->CTD_FILIAL+(cAliasFun)->CTT_CUSTO+(cAliasFun)->CTD_ITEM)} 		
		Endif
		DEFINE BREAK oBreakCc   OF oReport   WHEN  {||((cAliasFun)->CTT_FILIAL+(cAliasFun)->CTT_CUSTO)} 
		oBreakCc:lPageBreak := lBrkCc

		DEFINE BREAK oBreakFil  OF oReport   WHEN  {||((cAliasFun)->CTT_FILIAL)}                            
		If lCorpManage
			If lUniNeg
				DEFINE BREAK oBreakUnN OF oReport   WHEN  { || Substr((cAliasFun)->CTT_FILIAL, nStartUnN, nUnNLength) }
			EndIf
			If lEmpFil
				DEFINE BREAK oBreakEFil OF oReport   WHEN  { || Substr((cAliasFun)->CTT_FILIAL, nStartEmp, nEmpLength) }
			EndIf
		EndIf   
	Else			//SintÈtico
		If nOrdem == 3 .Or. nOrdem == 4 .Or. nOrdem == 5 .Or. nOrdem == 6 .Or. nOrdem == 13
			oSectFunc:Cell("CTT_DESC01"):SetBlock({||(cAliasQry)->CTT_DESC01})       
		Else	//nOrdem == 9 .Or. nOrdem == 10
			oSectDept:Cell("CTT_DESC01"):SetBlock({||(cAliasQry)->CTT_DESC01})  
		EndIf
		If nOrdem == 3 .Or. nOrdem == 4 
			oSectFunc:Cell("RA_CC"     ):SetBlock({||(cAliasQry)->RA_CC})
			cCpoQuebra	:= "RA_CC"
			cCpoAls		+= ", RA_CC RACC"
			cCpoView	+= ", RACC RA_CC"                                      
			DEFINE BREAK oBreakCc  OF oReport   WHEN  oSectFunc:Cell("RA_CC") 
			oBreakCc:lPageBreak := lBrkCc
			
		Elseif nOrdem == 5 .Or. nOrdem == 6 
			oSectFunc:Cell("RA_CC"     ):SetBlock({||(cAliasQry)->RCDCC})
			cCpoQuebra	:= "RCDCC"
			cCCpoQuebra	:= "RC_CC"
			cCpoAlsC	:= cCpoAls + ", RC_CC RCDCC"
			cCpoViewC	+= ", RCDCC RC_CC"                                      
			cDCpoQuebra	:= "RD_CC"
			cCpoAlsD	:= cCpoAls + ", RD_CC RCDCC"
			cCpoViewD	+= ", RCDCC RD_CC"                                      
			DEFINE BREAK oBreakCc  OF oSectFunc   WHEN {||((cAliasQry)->FILIAL+(cAliasQry)->RCDCC)} 
			oBreakCc:lPageBreak := lBrkCc
			
		ElseIf nOrdem == 13                                                                         
			oSectFunc:Cell("RA_CC"):SetBlock({||(cAliasQry)->RCDCC})
			oSectFunc:Cell("RA_ITEM"):SetBlock({||(cAliasQry)->RCDITEM})
			oSectFunc:Cell("RA_CLVL"):SetBlock({||(cAliasQry)->RCDCLVL})

			oSectCttc:Cell("CTT_FILIAL"):SetBlock({||(cAliasQry)->FILIAL})
			oSectCttc:Cell("CTT_CUSTO"):SetBlock({||(cAliasQry)->RCDCC})

			oSectClvl:Cell("CTH_FILIAL"):SetBlock({||(cAliasQry)->FILIAL})
			oSectClvl:Cell("CTH_CLVL"):SetBlock({||(cAliasQry)->RCDCLVL})

			oSectItem:Cell("CTD_FILIAL"):SetBlock({||(cAliasQry)->FILIAL})
			oSectItem:Cell("CTD_ITEM"):SetBlock({||(cAliasQry)->RCDITEM})

			cCpoQuebra	:= "RCDCC, RCDITEM, RCDCLVL"
			cCCpoQuebra	:= "RC_CC, RC_ITEM, RC_CLVL"
			cCpoAlsC	:= cCpoAls + ", RC_CC RCDCC, RC_ITEM RCDITEM, RC_CLVL RCDCLVL"
			cCpoViewC	+= ", RCDCC RC_CC, RCDITEM RC_ITEM, RCDCLVL RC_CLVL"                                      
			cDCpoQuebra	:= "RD_CC, RD_ITEM, RD_CLVL"
			cCpoAlsD	:= cCpoAls + ", RD_CC RCDCC, RD_ITEM RCDITEM, RD_CLVL RCDCLVL"
			cCpoViewD	+= ", RCDCC RD_CC, RCDITEM RD_ITEM, RCDCLVL RD_CLVL"                                      
			DEFINE BREAK oBreakCLVL OF oSectCLVL WHEN  {||((cAliasQry)->FILIAL+(cAliasQry)->RCDCC+(cAliasQry)->RCDITEM+(cAliasQry)->RCDCLVL)} TITLE OemToAnsi(STR0062) // "Total da Classe de Valor"      			
			DEFINE BREAK oBreakItem OF oSectCttc WHEN  {||((cAliasQry)->FILIAL+(cAliasQry)->RCDCC+(cAliasQry)->RCDITEM)} TITLE OemToAnsi(STR0061) //"Total do Item Cont·bil"      
			DEFINE BREAK oBreakCc   OF oSectCttc WHEN  {||((cAliasQry)->FILIAL+(cAliasQry)->RCDCC)} 					
			oBreakCc:lPageBreak := lBrkCc
			
		Else	//nOrdem == 9 .Or. nOrdem == 10                                                                                                                                                                             
			cCpoQuebra	:= "RA_CC, " + cCpoQuebra
			DEFINE BREAK oBreakCc  OF oReport   WHEN  oSectDept:Cell("RA_CC") 
			oBreakCc:lPageBreak := lBrkCc
		EndIf
		DEFINE BREAK oBreakFil OF oReport   WHEN  oSectFunc:Cell("RA_FILIAL") 
		If lCorpManage
			If lUniNeg
				DEFINE BREAK oBreakUnN OF oReport   WHEN  { || Substr((cAliasFun)->RA_FILIAL, nStartUnN, nUnNLength) }
			EndIf
			If lEmpFil
				DEFINE BREAK oBreakEFil OF oReport   WHEN  { || Substr((cAliasFun)->RA_FILIAL, nStartEmp, nEmpLength) }
			EndIf
		EndIf 
	EndIf
	DEFINE FUNCTION NAME "CTOTREFERP" FROM oSectLanc:Cell("REFERP") FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99"         	//"Ref." 
	DEFINE FUNCTION NAME "CTOTVALORP" FROM oSectLanc:Cell("VALORP") FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"   	//"Valor"
	DEFINE FUNCTION NAME "CTOTREFERD" FROM oSectLanc:Cell("REFERD") FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99" 			//"Ref."
	DEFINE FUNCTION NAME "CTOTVALORD" FROM oSectLanc:Cell("VALORD") FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"  	//"Valor"
	DEFINE FUNCTION NAME "CLIQDESC"   FROM oSectLanc:Cell("DESCB" ) FUNCTION ONPRINT BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@!"     FORMULA {|| OemToAnsi(STR0039) } 	//"Liquido:" 
	DEFINE FUNCTION NAME "CLIQVALOR"  FROM oSectLanc:Cell("VALORB") FUNCTION ONPRINT BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("CTOTVALORP"):GetLastValue() - oSectLanc:GetFunction("CTOTVALORD"):GetLastValue()) } 	//"Liquido:" 

	oBreakCc:OnBreak({|x,y|cTitCC:=OemToAnsi(STR0042)+" "+x})	//"Total C.Custo"
   	oBreakCc:SetTotalText({||cTitCC})
   	oBreakCc:SetTotalInLine(.F.)   
   	
   	If nOrdem == 13
		DEFINE FUNCTION NAME "CTOTREFERCP" FROM oSectLanc:Cell("REFERP") FUNCTION SUM     BREAK oBreakCLVL NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99"         	//"Ref." 
		DEFINE FUNCTION NAME "CTOTVALORCP" FROM oSectLanc:Cell("VALORP") FUNCTION SUM     BREAK oBreakCLVL NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"   	//"Valor"
		DEFINE FUNCTION NAME "CTOTREFERCD" FROM oSectLanc:Cell("REFERD") FUNCTION SUM     BREAK oBreakCLVL NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99" 			//"Ref."
		DEFINE FUNCTION NAME "CTOTVALORCD" FROM oSectLanc:Cell("VALORD") FUNCTION SUM     BREAK oBreakCLVL NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"  	//"Valor"
		DEFINE FUNCTION NAME "CLIQDESCC"   FROM oSectLanc:Cell("DESCB" ) FUNCTION ONPRINT BREAK oBreakCLVL NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@!"     FORMULA {|| OemToAnsi(STR0039) } 	//"Liquido:"
		DEFINE FUNCTION NAME "CLIQVALORC"  FROM oSectLanc:Cell("VALORB") FUNCTION ONPRINT BREAK oBreakCLVL NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("CTOTVALORCP"):GetLastValue() - oSectLanc:GetFunction("CTOTVALORCD"):GetLastValue()) } 	//"Liquido:"
	
		oBreakCLVL:OnBreak({|x,y|cTitCLVL:=OemToAnsi(STR0062)+" "+x})	//"Total Classe de Valor"
	   	oBreakCLVL:SetTotalText({||cTitCLVL})
	   	oBreakCLVL:SetTotalInLine(.F.)      	

		DEFINE FUNCTION NAME "CTOTREFERIP" FROM oSectLanc:Cell("REFERP") FUNCTION SUM     BREAK oBreakItem NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99"         	//"Ref."
		DEFINE FUNCTION NAME "CTOTVALORIP" FROM oSectLanc:Cell("VALORP") FUNCTION SUM     BREAK oBreakItem NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"   	//"Valor"
		DEFINE FUNCTION NAME "CTOTREFERID" FROM oSectLanc:Cell("REFERD") FUNCTION SUM     BREAK oBreakItem NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99" 			//"Ref."
		DEFINE FUNCTION NAME "CTOTVALORID" FROM oSectLanc:Cell("VALORD") FUNCTION SUM     BREAK oBreakItem NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"  	//"Valor"
		DEFINE FUNCTION NAME "CLIQDESCI"   FROM oSectLanc:Cell("DESCB" ) FUNCTION ONPRINT BREAK oBreakItem NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@!"     FORMULA {|| OemToAnsi(STR0039) } 	//"Liquido:"
		DEFINE FUNCTION NAME "CLIQVALORI"  FROM oSectLanc:Cell("VALORB") FUNCTION ONPRINT BREAK oBreakItem NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("CTOTVALORIP"):GetLastValue() - oSectLanc:GetFunction("CTOTVALORID"):GetLastValue()) } 	//"Liquido:"
	
		oBreakItem:OnBreak({|x,y|cTitItem:=OemToAnsi(STR0061)+" "+x})	//"Total Item Cont·bil"
	   	oBreakItem:SetTotalText({||cTitItem})
	   	oBreakItem:SetTotalInLine(.F.)   
	Endif   	
	
	If nAnaSin == 1 .Or. nOrdem == 9 .Or. nOrdem == 10 .Or. nOrdem == 13
		If nOrdem == 13 //Item Contabil e Classe de Valor
		   	DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText() + " " + oSectLanc:Cell("DESCP"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERP"):GetValue(.T.)}	BREAK oBreakCLVL TITLE OemToAnsi(STR0043) PICTURE "@E 99,999.99"			NO END SECTION	NO END REPORT	//"Proventos"
			DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText()} CONTENT {|| oSectLanc:Cell("VALORP"):GetValue(.T.)} BREAK oBreakCLVL TITLE OemToAnsi(STR0030) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Valor"
			DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText() + " " + oSectLanc:Cell("DESCD"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERD"):GetValue(.T.)}	BREAK oBreakCLVL TITLE OemToAnsi(STR0044) PICTURE "@E 99,999.99"			NO END SECTION	NO END REPORT	//"Descontos"
			DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText()} CONTENT {|| oSectLanc:Cell("VALORD"):GetValue(.T.)} BREAK oBreakCLVL TITLE OemToAnsi(STR0030) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Valor"

 			DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText() + " " + oSectLanc:Cell("DESCP"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERP"):GetValue(.T.)}	BREAK oBreakItem TITLE OemToAnsi(STR0043) PICTURE "@E 99,999.99"			NO END SECTION	NO END REPORT	//"Proventos"
			DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText()} CONTENT {|| oSectLanc:Cell("VALORP"):GetValue(.T.)} BREAK oBreakItem TITLE OemToAnsi(STR0030) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Valor"
			DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText() + " " + oSectLanc:Cell("DESCD"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERD"):GetValue(.T.)}	BREAK oBreakItem TITLE OemToAnsi(STR0044) PICTURE "@E 99,999.99"			NO END SECTION	NO END REPORT	//"Descontos"
			DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText()} CONTENT {|| oSectLanc:Cell("VALORD"):GetValue(.T.)} BREAK oBreakItem TITLE OemToAnsi(STR0030) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Valor"
		Endif

		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText() + " " + oSectLanc:Cell("DESCP"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERP"):GetValue(.T.)}	BREAK oBreakCc TITLE OemToAnsi(STR0043) PICTURE "@E 99,999.99"			NO END SECTION	NO END REPORT	//"Proventos"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText()} CONTENT {|| oSectLanc:Cell("VALORP"):GetValue(.T.)} BREAK oBreakCc TITLE OemToAnsi(STR0030) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Valor"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText() + " " + oSectLanc:Cell("DESCD"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERD"):GetValue(.T.)}	BREAK oBreakCc TITLE OemToAnsi(STR0044) PICTURE "@E 99,999.99"			NO END SECTION	NO END REPORT	//"Descontos"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText()} CONTENT {|| oSectLanc:Cell("VALORD"):GetValue(.T.)}	BREAK oBreakCc TITLE OemToAnsi(STR0030) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Valor"
		
		If lImpBase
			If cPaisLoc == "COS"
				DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDB"):GetText() + " " + oSectLanc:Cell("DESCB"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERB"):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0045) PICTURE "@E 99,999.99"			NO END SECTION NO END REPORT	//"Descontos"
				DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDB"):GetText()} CONTENT {|| oSectLanc:Cell("VALORB"):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"	NO END SECTION NO END REPORT	//"Valor"		
			Else		
				DEFINE COLLECTION OF oSectLanc FUNCTION SUM FORMULA {|| oSectLanc:Cell("PDB"):GetText() + " " + oSectLanc:Cell("DESCB"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("VALORB"):GetValue(.T.)} BREAK oBreakCc TITLE OemToAnsi(STR0045) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Bases"
			Endif
		EndIf

	EndIf
EndIf

If nOrdem == 11 .Or. nOrdem == 12	//Localidade Pago

	If nAnaSin == 1
		oSectFunc:Cell("RA_KEYLOC" ):SetBlock({|| fBusHisFun((cAliasQry)->RA_FILIAL,(cAliasQry)->RA_MAT,dDtPerFim,6,,.T.) })
		oSectFunc:Cell("RGC_DESLOC"):SetBlock({|| fBusHisFun((cAliasQry)->RA_FILIAL,(cAliasQry)->RA_MAT,dDtPerFim,6,2,.T.) })
		If lCorpManage
			If lUniNeg
				DEFINE BREAK oBreakUnN OF oReport   WHEN  { || Substr(RGC->RGC_FILIAL, nStartUnN, nUnNLength) }
			EndIf
			If lEmpFil
				DEFINE BREAK oBreakEFil OF oReport   WHEN  { || Substr(RGC->RGC_FILIAL, nStartEmp, nEmpLength) }				
			EndIf
		EndIf 
	Else
		oSectFunc:Cell("RA_KEYLOC" ):SetBlock({|| (cAliasQry)->RA_KEYLOC })
		oSectFunc:Cell("RGC_DESLOC"):SetBlock({|| (cAliasQry)->RGC_DESLOC })
		cCpoQuebra	:= "RA_KEYLOC"
		cCpoAls		+= ", RA_KEYLOC RAKEYLOC "
		cCpoView	+= ", RAKEYLOC RA_KEYLOC "
		If lCorpManage
			If lUniNeg
				DEFINE BREAK oBreakUnN OF oReport   WHEN  { || Substr((cAliasFun)->RA_FILIAL, nStartUnN, nUnNLength) }
			EndIf
			If lEmpFil
				DEFINE BREAK oBreakEFil OF oReport   WHEN  { || Substr((cAliasFun)->RA_FILIAL, nStartEmp, nEmpLength) }
			EndIf
		EndIf
	EndIf
	
	DEFINE BREAK oBreakLp  OF oSectFunc WHEN  oSectFunc:Cell("RA_KEYLOC" )	TITLE OemToAnsi(STR0050) //"Total Local. Pagamento"
	DEFINE BREAK oBreakFil OF oReport   WHEN  oSectLocp:Cell("RGC_FILIAL") 	TITLE OemToAnsi(STR0030) //"Total da Filial "
	
	DEFINE FUNCTION NAME "LTOTREFERP" FROM oSectLanc:Cell("REFERP") FUNCTION SUM     BREAK oBreakLp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99"         	//"Ref."
	DEFINE FUNCTION NAME "LTOTVALORP" FROM oSectLanc:Cell("VALORP") FUNCTION SUM     BREAK oBreakLp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"   	//"Valor"
	DEFINE FUNCTION NAME "LTOTREFERD" FROM oSectLanc:Cell("REFERD") FUNCTION SUM     BREAK oBreakLp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99" 			//"Ref."
	DEFINE FUNCTION NAME "LTOTVALORD" FROM oSectLanc:Cell("VALORD") FUNCTION SUM     BREAK oBreakLp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"  	//"Valor"
	DEFINE FUNCTION NAME "LLIQDESC"   FROM oSectLanc:Cell("DESCB" ) FUNCTION ONPRINT BREAK oBreakLp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@!"     FORMULA {|| OemToAnsi(STR0039) } 	//"Liquido:"
	DEFINE FUNCTION NAME "LLIQVALOR"  FROM oSectLanc:Cell("VALORB") FUNCTION ONPRINT BREAK oBreakLp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("LTOTVALORP"):GetLastValue() - oSectLanc:GetFunction("LTOTVALORD"):GetLastValue()) } 	//"Liquido:"

	oBreakLp:OnBreak({|x,y|cTitLp:=OemToAnsi(STR0050)+" "+x})	//"Total Local. Pagamento "
   	oBreakLp:SetTotalText({||cTitLp})
   	oBreakLp:SetTotalInLine(.F.)                                                                
			
	If nAnaSin == 1
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText() + " " + oSectLanc:Cell("DESCP"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERP"):GetValue(.T.)}	BREAK oBreakLp TITLE OemToAnsi(STR0043) PICTURE "@E 99,999.99"			NO END SECTION	NO END REPORT	//"Proventos"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText()} CONTENT {|| oSectLanc:Cell("VALORP"):GetValue(.T.)} BREAK oBreakLp TITLE OemToAnsi(STR0030) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Valor"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText() + " " + oSectLanc:Cell("DESCD"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERD"):GetValue(.T.)}	BREAK oBreakLp TITLE OemToAnsi(STR0044) PICTURE "@E 99,999.99"			NO END SECTION	NO END REPORT	//"Descontos"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText()} CONTENT {|| oSectLanc:Cell("VALORD"):GetValue(.T.)}	BREAK oBreakLp TITLE OemToAnsi(STR0030) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Valor"
		If lImpBase                                                                                                                                                                                                                                                                                                  
			If cPaisLoc == "COS"
				DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDB"):GetText() + " " + oSectLanc:Cell("DESCB"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERB"):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0045) PICTURE "@E 99,999.99"			NO END SECTION NO END REPORT	//"Descontos"
				DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDB"):GetText()} CONTENT {|| oSectLanc:Cell("VALORB"):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"	NO END SECTION NO END REPORT	//"Valor"		
			Else		
				DEFINE COLLECTION OF oSectLanc FUNCTION SUM FORMULA {|| oSectLanc:Cell("PDB"):GetText() + " " + oSectLanc:Cell("DESCB"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("VALORB"):GetValue(.T.)} BREAK oBreakLp TITLE OemToAnsi(STR0045) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Bases"
			Endif
		EndIf
	EndIf
EndIf                  

If nOrdem == 1 .Or. nOrdem == 2
   	DEFINE BREAK oBreakFil OF oReport WHEN  oSectFunc:Cell("RA_FILIAL")

	If lCorpManage
		If lUniNeg               
			If nAnaSin == 1 .And. !lSint	//AnalÌtico
				DEFINE BREAK oBreakUnN OF oReport   WHEN  { || Substr((cAliasFun)->RA_FILIAL, nStartUnN, nUnNLength) }   
			Else // SintÈtico
				DEFINE BREAK oBreakUnN OF oReport   WHEN  { || Substr(SRA->RA_FILIAL, nStartUnN, nUnNLength) }
			Endif
		EndIf		
		If lEmpFil   
			If nAnaSin == 1 .And. !lSint	//AnalÌtico
				DEFINE BREAK oBreakEFil OF oReport   WHEN  { || Substr((cAliasFun)->RA_FILIAL, nStartEmp, nEmpLength) }
			Else //SintÈtico
				DEFINE BREAK oBreakEFil OF oReport   WHEN  { || Substr(SRA->RA_FILIAL, nStartEmp, nEmpLength) }			
			Endif
		EndIf
	EndIf 
EndIf   

If lImpFil .Or. !lPrinOn

   	DEFINE FUNCTION NAME "FTOTREFERP" FROM oSectLanc:Cell("REFERP") FUNCTION SUM     BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99"        	//"Ref."
	DEFINE FUNCTION NAME "FTOTVALORP" FROM oSectLanc:Cell("VALORP") FUNCTION SUM     BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"	//"Valor"
	DEFINE FUNCTION NAME "FTOTREFERD" FROM oSectLanc:Cell("REFERD") FUNCTION SUM     BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99"  		//"Ref."
	DEFINE FUNCTION NAME "FTOTVALORD" FROM oSectLanc:Cell("VALORD") FUNCTION SUM     BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"  	//"Valor"
	DEFINE FUNCTION NAME "FLIQDESC"   FROM oSectLanc:Cell("DESCB" ) FUNCTION ONPRINT BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0039) PICTURE "@!"     FORMULA {|| OemToAnsi(STR0039) } 	//"Liquido:"
	DEFINE FUNCTION NAME "FLIQVALOR"  FROM oSectLanc:Cell("VALORB") FUNCTION ONPRINT BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0039) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("FTOTVALORP"):GetLastValue() - oSectLanc:GetFunction("FTOTVALORD"):GetLastValue()) } 	//"Liquido:"

	If lImpFil
		oBreakFil:OnBreak({|x,y|cTitFil:=OemToAnsi(STR0038)+" "+x,oReport:ThinLine()})	//"Total Filial"
		oBreakFil:SetTotalText({||cTitFil})
		oBreakFil:SetTotalInLine(.F.)
	EndIf
	  
   	If lCorpManage
		If lUniNeg
			DEFINE FUNCTION NAME "FTUNNREFP"  FROM oSectLanc:Cell("REFERP") FUNCTION SUM     BREAK oBreakUnN NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99"        	//"Ref."
			DEFINE FUNCTION NAME "FTUNNVALP"  FROM oSectLanc:Cell("VALORP") FUNCTION SUM     BREAK oBreakUnN NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"	//"Valor"
			DEFINE FUNCTION NAME "FTUNNREFD"  FROM oSectLanc:Cell("REFERD") FUNCTION SUM     BREAK oBreakUnN NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99"  		//"Ref."
			DEFINE FUNCTION NAME "FTUNNVALD"  FROM oSectLanc:Cell("VALORD") FUNCTION SUM     BREAK oBreakUnN NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"  	//"Valor"
			DEFINE FUNCTION NAME "FLUNNDESCB" FROM oSectLanc:Cell("DESCB" ) FUNCTION ONPRINT BREAK oBreakUnN NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@!"     FORMULA {|| OemToAnsi(STR0039) } 	//"Liquido:"
			DEFINE FUNCTION NAME "FLUNNVALB"  FROM oSectLanc:Cell("VALORB") FUNCTION ONPRINT BREAK oBreakUnN NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("FTUNNVALP"):GetLastValue() - oSectLanc:GetFunction("FTUNNVALD"):GetLastValue()) } 	//"Liquido:"
			
			oBreakUnN:OnBreak({ |x, y| cTitUnN := OemToAnsi(STR0059) + " " + x, oReport:ThinLine()})	//"Total Unidade de Negocios:"
			oBreakUnN:SetTotalText({ || cTitUnN })
			oBreakUnN:SetTotalInLine(.F.)
		EndIf   	 
		If lEmpFil 
		
			DEFINE FUNCTION NAME "FTEFLREFP"  FROM oSectLanc:Cell("REFERP") FUNCTION SUM     BREAK oBreakEFil NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99"        	//"Ref."
			DEFINE FUNCTION NAME "FTEFLVALP"  FROM oSectLanc:Cell("VALORP") FUNCTION SUM     BREAK oBreakEFil NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"	//"Valor"
			DEFINE FUNCTION NAME "FTEFLREFD"  FROM oSectLanc:Cell("REFERD") FUNCTION SUM     BREAK oBreakEFil NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99"  		//"Ref."
			DEFINE FUNCTION NAME "FTEFLVALD"  FROM oSectLanc:Cell("VALORD") FUNCTION SUM     BREAK oBreakEFil NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99" 	//"Valor"
			DEFINE FUNCTION NAME "FLEFLDESCB" FROM oSectLanc:Cell("DESCB" ) FUNCTION ONPRINT BREAK oBreakEFil NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@!"     FORMULA {|| OemToAnsi(STR0039) } 	//"Liquido:"
			DEFINE FUNCTION NAME "FLEFLVALB"  FROM oSectLanc:Cell("VALORB") FUNCTION ONPRINT BREAK oBreakEFil NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("FTEFLVALP"):GetLastValue() - oSectLanc:GetFunction("FTEFLVALD"):GetLastValue()) } 	//"Liquido:"
			
			oBreakEFil:OnBreak({ |x,y| cTitEFil := OemToAnsi(STR0060) + " " + x, oReport:ThinLine()})	//"Total Empresa"
			oBreakEFil:SetTotalText({ || cTitEFil })
			oBreakEFil:SetTotalInLine(.F.)
		EndIf   
	EndIf

	//Imprime a Collection apenas se solicitado Total por Filial
	If lImpFil
		
		//Totaliza conceptos por Empresa / General 
		If  nAnaSin == 2
				
			If !lCorpManage
				DEFINE BREAK oBreakEFil OF oReport   WHEN  { || Substr(SRA->RA_FILIAL, 1, 2) }	

				oBreakEFil:OnBreak({ |x,y| cTitEFil := OemToAnsi(STR0097)  + " " + x, oReport:ThinLine()})	//"Total General Concepto"
				oBreakEFil:SetTotalText({ || cTitEFil })
				oBreakEFil:SetTotalInLine(.F.)
				
			EndIF
			
			DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText() + " " + oSectLanc:Cell("DESCP"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERP"):GetValue(.T.)}	BREAK oBreakEFil TITLE OemToAnsi(STR0043) PICTURE "@E 99,999.99"			NO END SECTION NO END REPORT	//"Proventos"
			DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText()} CONTENT {|| oSectLanc:Cell("VALORP"):GetValue(.T.)} BREAK oBreakEFil TITLE OemToAnsi(STR0030)  PICTURE "@E 99,999,999,999.99"	NO END SECTION NO END REPORT	//"Valor"
			DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText() + " " + oSectLanc:Cell("DESCD"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERD"):GetValue(.T.)}	BREAK oBreakEFil TITLE OemToAnsi(STR0044) PICTURE "@E 99,999.99"			NO END SECTION NO END REPORT	//"Descontos"
			DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText()} CONTENT {|| oSectLanc:Cell("VALORD"):GetValue(.T.)}	BREAK oBreakEFil TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"	NO END SECTION NO END REPORT	//"Valor"
			If lImpBase
					DEFINE COLLECTION OF oSectLanc FUNCTION SUM FORMULA {|| oSectLanc:Cell("PDB"):GetText() + " " + oSectLanc:Cell("DESCB"):GetValue(.T.)} CONTENT {||oSectLanc:Cell("VALORB"):GetValue(.T.)} BREAK oBreakEFil TITLE OemToAnsi(STR0045) PICTURE "@E 99,999,999,999.99"	NO END SECTION NO END REPORT	//"Bases"
			EndIf
			
		Else 
		
			DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText() + " " + oSectLanc:Cell("DESCP"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERP"):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0043) PICTURE "@E 99,999.99"			NO END SECTION NO END REPORT	//"Proventos"
			DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText()} CONTENT {|| oSectLanc:Cell("VALORP"):GetValue(.T.)} BREAK oBreakFil TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"	NO END SECTION NO END REPORT	//"Valor"
			DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText() + " " + oSectLanc:Cell("DESCD"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERD"):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0044) PICTURE "@E 99,999.99"			NO END SECTION NO END REPORT	//"Descontos"
			DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText()} CONTENT {|| oSectLanc:Cell("VALORD"):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"	NO END SECTION NO END REPORT	//"Valor"
			If lImpBase
				If cPaisLoc == "COS"
					DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDB"):GetText() + " " + oSectLanc:Cell("DESCB"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERB"):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0045) PICTURE "@E 99,999.99"			NO END SECTION NO END REPORT	//"Descontos"
					DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDB"):GetText()} CONTENT {|| oSectLanc:Cell("VALORB"):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"	NO END SECTION NO END REPORT	//"Valor"		
				Else
					DEFINE COLLECTION OF oSectLanc FUNCTION SUM FORMULA {|| oSectLanc:Cell("PDB"):GetText() + " " + oSectLanc:Cell("DESCB"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("VALORB"):GetValue(.T.)} BREAK oBreakFil TITLE OemToAnsi(STR0045) PICTURE "@E 99,999,999,999.99"	NO END SECTION NO END REPORT	//"Bases"
				Endif
			EndIf 	
	
		EndIf

	EndIf

EndIf




                                                                  
/*
⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
≥ aNiveis -  Armazena as chaves de quebra.                     ≥
¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ*/
If lImpNiv

	aNiveis:= MontaMasc(cMascCus)

	//--Criar os Arrays com os Niveis de Quebras
	For nQ = 1 to Len(aNiveis)
		cQ := STR(NQ,1)
		Private aCcP&cQ := {}    // Centro de Custo
		Private aCcD&cQ := {}
		Private aCcB&cQ := {}
		cCcAnt&cQ       := ""    //Variaveis c.custo dos niveis de quebra

		//--Totais dos Funcionarios dos Niveis de quebra
		nCnor&cQ := nCafa&cQ := nCdem&cQ := nCfer&cQ := 0
		nCexc&cQ := nCtra&cQ := nCadm&cQ := nCtot&cQ := 0
	Next nQ
EndIf

cSitQuery	:= ""
For nReg:=1 to Len(cSituacao)
	cSitQuery += "'"+Subs(cSituacao,nReg,1)+"'"
	If ( nReg+1 ) <= Len(cSituacao)
		cSitQuery += "," 
	Endif
Next nReg     

cCatQuery	:= ""
For nReg:=1 to Len(cCategoria)
	cCatQuery += "'"+Subs(cCategoria,nReg,1)+"'"
	If ( nReg+1 ) <= Len(cCategoria)
		cCatQuery += "," 
	Endif
Next nReg

//-- Altera o titulo do relatorio
oReport:SetTitle(cTitulo)

MakeSqlExpr(cPerg)    

If nAnaSin == 1		//Analitico
	If nOrdem == 1
		cOrdemFun := "%RA_FILIAL,RA_MAT%"
		cOrdemLan := "%RA_FILIAL,RA_MAT,PD,SEQ%"
	ElseIf nOrdem == 2
		cOrdemFun := "%RA_FILIAL,RA_NOME,RA_MAT%"
		cOrdemLan := "%RA_FILIAL,RA_NOME,RA_MAT,PD,SEQ%"
	ElseIf nOrdem == 3
		cOrdemFun := "%RA_FILIAL,RA_CC,RA_MAT%"    
		cOrdemLan := "%RA_FILIAL,RA_CC,RA_MAT,PD,SEQ%" 
	ElseIf nOrdem == 4
		cOrdemFun := "%RA_FILIAL,RA_CC,RA_NOME,RA_MAT%"  
		cOrdemLan := "%RA_FILIAL,RA_CC,RA_NOME,RA_MAT,PD,SEQ%" 
	ElseIf nOrdem == 5
		cOrdemFun := "%FILIAL,CCUSTO,RA_MAT%"    
		cOrdemLan := "%FILIAL,CCUSTO,RA_MAT,PD,SEQ%" 
	ElseIf nOrdem == 6
		cOrdemFun := "%FILIAL,CCUSTO,RA_NOME,RA_MAT%"  
		cOrdemLan := "%FILIAL,CCUSTO,RA_NOME,RA_MAT,PD,SEQ%" 
	ElseIf nOrdem == 7
		cOrdemFun := "%RA_FILIAL,RA_DEPTO,RA_MAT%"    
		cOrdemLan := "%RA_FILIAL,RA_DEPTO,RA_MAT,PD,SEQ%"    
	ElseIf nOrdem == 8
		cOrdemFun := "%RA_FILIAL,RA_DEPTO,RA_NOME,RA_MAT%"  
		cOrdemLan := "%RA_FILIAL,RA_DEPTO,RA_NOME,RA_MAT,PD,SEQ%" 
	ElseIf nOrdem == 9
		cOrdemFun := "%RA_FILIAL,CCUSTO,RA_DEPTO,RA_MAT%"    
		cOrdemLan := "%RA_FILIAL,CCUSTO,RA_DEPTO,RA_MAT,PD,SEQ%" 
	ElseIf nOrdem == 10
		cOrdemFun := "%RA_FILIAL,CCUSTO,RA_DEPTO,RA_NOME,RA_MAT%"  
		cOrdemLan := "%RA_FILIAL,CCUSTO,RA_DEPTO,RA_NOME,RA_MAT,PD,SEQ%" 
	ElseIf nOrdem == 11
		cOrdemFun := "%RA_FILIAL,RA_KEYLOC,RA_MAT%"    
		cOrdemLan := "%RA_FILIAL,RA_KEYLOC,RA_MAT,PD,SEQ%"    
	ElseIf nOrdem == 12
		cOrdemFun := "%RA_FILIAL,RA_KEYLOC,RA_NOME,RA_MAT%"  
		cOrdemLan := "%RA_FILIAL,RA_KEYLOC,RA_NOME,RA_MAT,PD,SEQ%" 
	ElseIf nOrdem == 13
		cOrdemFun := "%FILIAL,CCUSTO,ITEM,CLVL,RA_MAT%"  
		cOrdemLan := "%FILIAL,CCUSTO,ITEM,CLVL,RA_MAT,PD,SEQ%" 	
	Endif
EndIf
	
cSitQuery	:= "%" + cSitQuery + "%"
cCatQuery	:= "%" + cCatQuery + "%"
cAliasQry	:= GetNextAlias()
cAliasFun	:= GetNextAlias()
cAliasFunTT	:=	GetNextAlias()

//-- Filial
If !Empty(mv_par05)
	cFiltro += mv_par05
EndIf

//-- Centro de costos
If !Empty(mv_par06)
	cFiltro += Iif(!Empty(cFiltro)," AND ","")
	cFiltro += mv_par06
EndIf

//-- Departamento
If !Empty(mv_par07)
	cFiltro += Iif(!Empty(cFiltro)," AND ","")
	cFiltro += mv_par07
EndIf

//=== Matricula   
If !Empty(mv_par08)
	cFiltro += Iif(!Empty(cFiltro)," AND ","")
	cFiltro	+= mv_par08
EndIf

//=== Nome   
If !Empty(mv_par09)
	cFiltro += Iif(!Empty(cFiltro)," AND ","")
	cFiltro += mv_par09
EndIf

If !Empty(cFiltro)
	cFiltroC	+= Iif(!Empty(cFiltroC)," AND "+cFiltro,cFiltro)
	cFiltroD	+= Iif(!Empty(cFiltroD)," AND "+cFiltro,cFiltro)
	cFiltro		:= Iif(!Empty(cFiltro ),cFiltro,"")
EndIf

SRA->( dbCloseArea() ) //Fecha o SRA para uso da Query
If fIsCorpManage( FWGrpCompany() )
	cFilPd	:= Iif(xFilial("SRV") == "  ", "%'  '%", fGR106join("SRA", "SRV","%"))
Else 
	cFilPd	:= Iif(xFilial("SRV") == "  ", "%SRV.RV_FILIAL = '  '%","%SRV.RV_FILIAL = SRA.RA_FILIAL%")
Endif

If nAnaSin == 1 	//Analitico

	If !( TcGetDb() == "INFORMIX" )
		cCoalese := "%AND COALESCE(RGC.D_E_L_E_T_,'') <> '*' AND COALESCE(SQB.D_E_L_E_T_,'') <> '*'%"
	Else
		cCoalese := "%AND DECODE(RGC.D_E_L_E_T_,NULL,'','') <> '*' AND DECODE(SQB.D_E_L_E_T_,NULL,'','') <> '*'%"
	EndIf
		
	If nOrdem == 3 .Or. nOrdem == 5 .Or. nOrdem == 7 .Or. nOrdem == 9 .Or. nOrdem == 13
		cTitulo += " + " + OemToAnsi(STR0002)	//MatrÌcula
	ElseIf nOrdem == 4 .Or. nOrdem == 6 .Or. nOrdem == 8 .Or. nOrdem == 10
		cTitulo += " + " + OemToAnsi(STR0003)	//Nome
	EndIf
	
	cFilSRASQB:= fGR106join("SRA", "SQB","%")
	cFilSRARGC:= fGR106join("SRA", "RGC","%")
	
	Sx2ChkModo( "CTT", NIL, .F., @cMod1, NIL )
	cJoin := "% INNER JOIN " + RetSqlName("CTT") + " CTT ON SRA.RA_CC = CTT.CTT_CUSTO AND " + fGR106join("SRA", "CTT") + "%"

	If !(nOrdem == 1 .Or. nOrdem == 2)
		cCpoCcRc		:= " SRA.RA_CC, SRC.RC_CC CCUSTO "
		cCpoCcRd		:= " SRA.RA_CC, SRD.RD_CC CCUSTO "
	EndIf

	If nOrdem == 1 .Or. nOrdem == 2
		cCpoAdic	:= " CTT.CTT_DESC01 " 
		cNotDel		:= "% AND CTT.D_E_L_E_T_= ' ' %"
		BEGIN REPORT QUERY oSectFunc
	ElseIf nOrdem == 3 .Or. nOrdem == 4
		cCpoAdic	:= " CTT.CTT_FILIAL, CTT.CTT_CUSTO, CTT.CTT_DESC01 "
		cNotDel		:= "% AND CTT.D_E_L_E_T_= ' ' %"
		BEGIN REPORT QUERY oSectCttc
	ElseIf nOrdem == 5 .Or. nOrdem == 6
		cCpoAdic	:= " CTT.CTT_FILIAL, CTT.CTT_CUSTO, CTT.CTT_DESC01 "  
		cJoinC		:= "% INNER JOIN " + RetSqlName("CTT") + " CTT ON SRC.RC_CC = CTT.CTT_CUSTO AND " + fGR106join("SRC", "CTT") + "%"
		cJoinD 		:= "% INNER JOIN " + RetSqlName("CTT") + " CTT ON SRD.RD_CC = CTT.CTT_CUSTO AND " + fGR106join("SRD", "CTT") + "%"		
		cJoin 		:= "%%"
		cNotDel		:= "% AND CTT.D_E_L_E_T_= ' ' %"
		BEGIN REPORT QUERY oSectCttc
	ElseIf nOrdem == 7 .Or. nOrdem == 8
		cCpoAdic	:= " SQB.QB_FILIAL, SQB.QB_DEPTO, CTT.CTT_DESC01 "
		cNotDel		:= "% AND CTT.D_E_L_E_T_= ' ' %"
		BEGIN REPORT QUERY oSectDept
	ElseIf nOrdem == 9 .Or. nOrdem == 10
		cCpoAdic	:= " CTT.CTT_FILIAL, CTT.CTT_CUSTO, CTT.CTT_DESC01 "
		cCpoAdic	+= "  , SQB.QB_FILIAL, SQB.QB_DEPTO "
		cJoin		:= "% INNER JOIN " + RetSqlName("CTT") + " CTT ON SRC.RC_CC = CTT.CTT_CUSTO AND " + fGR106join("SRC", "CTT") + "%"
		cNotDel		:= "% AND CTT.D_E_L_E_T_= ' ' %"
		BEGIN REPORT QUERY oSectCttc
	ElseIf nOrdem == 11 .Or. nOrdem == 12
		cCpoAdic	:= " RGC.RGC_FILIAL, RGC.RGC_KEYLOC, RGC.RGC_DESLOC, CTT.CTT_DESC01 "
		cNotDel		:= "% AND CTT.D_E_L_E_T_= ' ' %"
		BEGIN REPORT QUERY oSectLocp         
	ElseIf nOrdem == 13 
		cCpoAdic	:= " SRA.RA_ITEM ITEM, SRA.RA_CLVL CLVL, CTT.CTT_FILIAL, CTT.CTT_CUSTO, CTT.CTT_DESC01, CTD.CTD_FILIAL, CTD.CTD_ITEM, CTD.CTD_DESC01, CTH.CTH_FILIAL, CTH.CTH_CLVL, CTH.CTH_DESC01 "  
		
		cJoinC	:= "% INNER JOIN " + RetSqlName("CTT") + " CTT ON SRC.RC_CC = CTT.CTT_CUSTO AND "  + fGR106join("SRC", "CTT") + " "
		cJoinC	+= "  INNER JOIN " + RetSqlName("CTD") + " CTD ON SRC.RC_ITEM = CTD.CTD_ITEM AND " + fGR106join("SRC", "CTD") + " "
		cJoinC	+= "  INNER JOIN " + RetSqlName("CTH") + " CTH ON SRC.RC_CLVL = CTH.CTH_CLVL AND " + fGR106join("SRC", "CTH") + "%"
		
		cJoinD 	:= "% INNER JOIN " + RetSqlName("CTT") + " CTT ON SRD.RD_CC = CTT.CTT_CUSTO AND "  + fGR106join("SRD", "CTT") + " "
		cJoinD	+= "  INNER JOIN " + RetSqlName("CTD") + " CTD ON SRD.RD_ITEM = CTD.CTD_ITEM AND " + fGR106join("SRD", "CTD") + " "
		cJoinD	+= "  INNER JOIN " + RetSqlName("CTH") + " CTH ON SRD.RD_CLVL = CTH.CTH_CLVL AND " + fGR106join("SRD", "CTH") + "%"

		cJoin 		:= "%%"
		cNotDel		:= "% AND CTT.D_E_L_E_T_= ' ' %"
		BEGIN REPORT QUERY oSectCttc
	EndIf
	cJoinC		:= Iif(Empty(cJoinC),cJoin,cJoinC)
	cJoinD		:= Iif(Empty(cJoinD),cJoin,cJoinD) 
	cJoinD		:= strTran(cJoinD, "SRC", "SRD")
	cJoinD		:= strTran(cJoinD, "RC_", "RD_")
	cJoinC		:= Iif(Empty(cOrgJoin),cJoinC,Left(AllTrim(cJoinC),Len(AllTrim(cJoinC))-1)+cOrgJoin+"%")
	cJoinD		:= Iif(Empty(cOrgJoin),cJoinD,Left(AllTrim(cJoinD),Len(AllTrim(cJoinD))-1)+cOrgJoin+"%")
	cFiltroC	:= Iif(Empty(cFiltroC),"%%","% AND "+cFiltroC+"%")
	cFiltroD	:= Iif(Empty(cFiltroD),"%%","% AND "+cFiltroD+"%")
	cFiltro		:= Iif(Empty(cFiltro ),"%%","% AND "+cFiltro +"%")

	cCpoCcRc	:= If( !Empty(cCpoCcRc), "% , " + cCpoCcRc + ", ", "% , " ) + cCpoAdic + " %"
	cCpoCcRd	:= If( !Empty(cCpoCcRd), "% , " + cCpoCcRd + ", ", "% , " ) + cCpoAdic + " %"

	If lDepSf
		cDepenContr	:= "% SRA.RA_DEPIR, SRA.RA_DEPSF %"
	Else
		cDepenContr	:= "% SRA.RA_DEPIR %"
	EndIf

	If cPaisLoc == "MEX" //.OR. cPaisLoc == "CHI"
		cCpoMex := "% SRA.RA_DTREC, SRA.RA_FECREI, SRA.RA_CODRPAT, SRA.RA_CURP, SRA.RA_TSIMSS, SRA.RA_SALDIA, SRA.RA_SALINT, RCO.RCO_NREPAT %"
		cJoinMex:= "% INNER JOIN " + RetSqlName("RCO") + " RCO ON SRA.RA_CODRPAT = RCO.RCO_CODIGO AND " + fGR106join("SRA", "RCO") + "%"
		cNotDel	:= SUBSTR(cNotDel, 1, len(cNotDel)-1 ) + " AND RCO.D_E_L_E_T_= ' ' %" 
	ElseIf cPaisLoc == "COS"
		cCpoMex := "% SRA.RA_CODRPAT, RCO.RCO_NREPAT, RCO.RCO_POLRT %"
		cJoinMex:= "% INNER JOIN " + RetSqlName("RCO") + " RCO ON SRA.RA_CODRPAT = RCO.RCO_CODIGO AND " + fGR106join("SRA", "RCO") + "%"
		cNotDel	:= SUBSTR(cNotDel, 1, len(cNotDel)-1 ) + " AND RCO.D_E_L_E_T_= ' ' %" 	
	ElseIf cPaisLoc == "COL"
			cCpoMex := "% SRA.RA_RG,SRA.RA_TIPOSAL, SRA.RA_MOEDAPG,SRA.RA_REMVAR,SRA.RA_GROSSUP,SRA.RA_SALEST,RA_TIPOPRC, SRA.RA_FILIAL as CpoVisual%"
			cJoinMex:= "%%"
	ElseIf cPaisLoc == "CHI"
		cCpoMex := "%SRA.RA_FILIAL as CpoVisual, SRA.RA_AFP, SRA.RA_OBRASOC%" // Se n„o for MÈxico atribui o campo RA_FILIAL com um alias para n„o ficar vaz		
		cJoinMex:= "%%"
	Else
		cCpoMex := "%SRA.RA_FILIAL as CpoVisual%"
		cJoinMex:= "%%"
	Endif

	BeginSql alias cAliasFun

		SELECT SRA.RA_FILIAL,			SRA.RA_MAT,			SRA.RA_NOME,            
				SRA.RA_DEPTO,			SRA.RA_HRSMES,		SRA.RA_SALARIO,		SRA.RA_SITFOLH,  
				SRA.RA_CATFUNC,			SRA.RA_PERCADT,		SRA.RA_KEYLOC,		SRA.RA_ADMISSA,       
				%exp:cDepenContr%,		SRA.RA_CIC,	SRA.RA_RG,		 %exp:cCpoMex%,
				SRC.RC_FILIAL FILIAL	%exp:cCpoCcRc%,		RGC.RGC_DESLOC, 		
				SQB.QB_DESCRIC
		FROM %table:SRA% SRA    

		INNER JOIN  %table:SRC% SRC 
		ON 	    SRA.RA_FILIAL = SRC.RC_FILIAL	AND
				SRA.RA_MAT    = SRC.RC_MAT	   %exp:cJoinMex%  
		LEFT JOIN %table:SQB% SQB 
		ON 		SRA.RA_DEPTO = SQB.QB_DEPTO   
				AND %exp:cFilSRASQB% 
		LEFT JOIN %table:RGC% RGC 
		ON 		SRA.RA_KEYLOC = RGC.RGC_KEYLOC   
				AND (%exp:cFilSRARGC% OR RGC.RGC_FILIAL IS NULL)
		%exp:cJoinC%    
		WHERE	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND
		   		SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND
		   		SRC.RC_PROCES  =   %exp:Upper(cProcesso)%  AND
		   		SRC.RC_PERIODO =   %exp:Upper(cPeriodo)%   AND  
		   		SRC.RC_ROTEIR  =   %exp:Upper(cRoteiro)%   AND
		   		SRC.RC_SEMANA  =   %exp:Upper(cPagamento)% AND
				SRA.%notDel% %exp:cFiltroC% AND SRC.%notDel% %exp:cNotDel% AND SRC.%notDel% %exp:cCoalese% 
		UNION

		(SELECT SRA.RA_FILIAL,			SRA.RA_MAT,			SRA.RA_NOME,            
				SRA.RA_DEPTO,			SRA.RA_HRSMES,		SRA.RA_SALARIO,		SRA.RA_SITFOLH,  
				SRA.RA_CATFUNC,			SRA.RA_PERCADT,		SRA.RA_KEYLOC,		SRA.RA_ADMISSA, 		 
				%exp:cDepenContr%,		SRA.RA_CIC,	SRA.RA_RG, %exp:cCpoMex%, 
				SRD.RD_FILIAL FILIAL	%exp:cCpoCcRd%,		RGC.RGC_DESLOC, 	
				SQB.QB_DESCRIC
		FROM %table:SRA% SRA    

		INNER JOIN  %table:SRD% SRD
		ON 	    SRA.RA_FILIAL = SRD.RD_FILIAL	AND
				SRA.RA_MAT    = SRD.RD_MAT 		%exp:cJoinMex%
		LEFT JOIN %table:SQB% SQB 
		ON 		SRA.RA_DEPTO = SQB.QB_DEPTO  
				AND %exp:cFilSRASQB%	
		LEFT JOIN %table:RGC% RGC 
		ON 		SRA.RA_KEYLOC = RGC.RGC_KEYLOC  
				AND (%exp:cFilSRARGC% OR RGC.RGC_FILIAL IS NULL)		 
		%exp:cJoinD%
		WHERE	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND
		   		SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND
		   		SRD.RD_PROCES  =   %exp:Upper(cProcesso)%  AND
		   		SRD.RD_PERIODO =   %exp:Upper(cPeriodo)%   AND  
		   		SRD.RD_ROTEIR  =   %exp:Upper(cRoteiro)%   AND
		   		SRD.RD_SEMANA  =   %exp:Upper(cPagamento)% AND
				SRA.%notDel% %exp:cFiltroD% AND SRD.%notDel% %exp:cNotDel% AND SRD.%notDel% %exp:cCoalese%)
		ORDER BY %exp:cOrdemFun%

	EndSql

	If nOrdem == 1 .Or. nOrdem == 2
		END REPORT QUERY oSectFunc
	ElseIf nOrdem == 3 .Or. nOrdem == 4 .Or. nOrdem == 5 .Or. nOrdem == 6 .Or. nOrdem == 9 .Or. nOrdem == 10  .Or. nOrdem == 13
		END REPORT QUERY oSectCttc
	ElseIf nOrdem == 7 .Or. nOrdem == 8
		END REPORT QUERY oSectDept  
	ElseIf nOrdem == 11 .Or. nOrdem == 12
		END REPORT QUERY oSectLocp
	EndIf

	cCpoAdic := "% , " +  cCpoAdic + " %"

	If cPaisLoc == "MEX"  //.OR. cPaisLoc == "CHI"
		cCpoMex := "% SRA.RA_DTREC, SRA.RA_FECREI, SRA.RA_CODRPAT %"
		cJoinMex:= "% INNER JOIN " + RetSqlName("RCO") + " RCO ON SRA.RA_CODRPAT IN ( RCO.RCO_CODIGO, ' ' )  %"
	ElseIf cPaisLoc == "COS"
		cCpoMex := "% SRA.RA_CODRPAT, RCO.RCO_POLRT %"
		cJoinMex:= "% INNER JOIN " + RetSqlName("RCO") + " RCO ON SRA.RA_CODRPAT IN ( RCO.RCO_CODIGO, ' ' )  %"	
	ElseIf cPaisLoc == "CHI"
		cCpoMex := "%SRA.RA_FILIAL as CpoVisual, SRA.RA_AFP, SRA.RA_OBRASOC%" //
	Else
		cCpoMex := "%SRA.RA_FILIAL as CpoVisual%"
	Endif
	
	BEGIN REPORT QUERY oSectLanc

	BeginSql alias cAliasQry

		SELECT 	SRA.RA_FILIAL,          SRA.RA_MAT,           SRA.RA_CC,              SRA.RA_NOME,            
				SRA.RA_DEPTO,           SRA.RA_HRSMES,        SRA.RA_SALARIO,         SRA.RA_SITFOLH,  
				SRA.RA_CATFUNC,			SRA.RA_PERCADT,       SRA.RA_KEYLOC,		  %exp:cCpoMex%,	
				SRC.RC_FILIAL FILIAL,   SRC.RC_MAT MAT,       SRC.RC_CC CCUSTO,       SRC.RC_PD PD,   
				SRC.RC_TIPO1 TIPO1,     SRC.RC_QTDSEM QTDSEM, SRC.RC_HORINFO HORINFO, SRC.RC_HORAS HORAS, 
				SRC.RC_VALINFO VALINFO, SRC.RC_VALOR VALOR,   SRC.RC_VNAOAPL VNAOAPL, SRC.RC_DATA DATPGT, 
				SRC.RC_DTREF DTREF,     SRC.RC_SEMANA SEMANA, SRC.RC_PARCELA PARCELA, SRC.RC_TIPO2 TIPO2, 
				SRC.RC_SEQ SEQ,         SRC.RC_PROCES PROCES, SRC.RC_PERIODO PERIODO, SRC.RC_POSTO POSTO, 
				SRC.RC_NUMID NUMID,     SRC.RC_ROTEIR ROTEIR, SRV.RV_TIPOCOD,         SRV.RV_DESC, SRV.RV_IMPRIPD
				%exp:cCpoAdic%
		FROM %table:SRA% SRA    INNER JOIN      %table:SRC% SRC 
		ON 	    SRA.RA_FILIAL = SRC.RC_FILIAL	AND
				SRA.RA_MAT    = SRC.RC_MAT	%exp:cJoinMex%
		INNER JOIN 	%table:SRV% SRV
		ON		%exp:cFilPd%	AND
				SRV.RV_COD    = SRC.RC_PD	   
		LEFT JOIN %table:SQB% SQB 
		ON 		SRA.RA_DEPTO = SQB.QB_DEPTO  
				AND %exp:cFilSRASQB% 
		LEFT JOIN %table:RGC% RGC 
		ON 		SRA.RA_KEYLOC = RGC.RGC_KEYLOC   
		%exp:cJoinC%
		WHERE	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND
		   		SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND
		   		SRC.RC_PROCES  =   %exp:Upper(cProcesso)%  AND
		   		SRC.RC_PERIODO =   %exp:Upper(cPeriodo)%   AND  
		   		SRC.RC_ROTEIR  =   %exp:Upper(cRoteiro)%   AND
		   		SRC.RC_SEMANA  =   %exp:Upper(cPagamento)% AND
				SRA.%notDel% %exp:cFiltroC% AND SRV.%notDel% %exp:cNotDel% AND SRC.%notDel% %exp:cCoalese%   
		UNION

		(SELECT SRA.RA_FILIAL,          SRA.RA_MAT,           SRA.RA_CC,              SRA.RA_NOME,
				SRA.RA_DEPTO,           SRA.RA_HRSMES,        SRA.RA_SALARIO,         SRA.RA_SITFOLH,
				SRA.RA_CATFUNC,			SRA.RA_PERCADT,       SRA.RA_KEYLOC,	  	  %exp:cCpoMex%,
				SRD.RD_FILIAL FILIAL,   SRD.RD_MAT MAT,       SRD.RD_CC CCUSTO,       SRD.RD_PD PD,         
				SRD.RD_TIPO1 TIPO1,     SRD.RD_QTDSEM QTDSEM, SRD.RD_HORINFO HORINFO, SRD.RD_HORAS HORAS,   
				SRD.RD_VALINFO VALINFO, SRD.RD_VALOR VALOR,   SRD.RD_VNAOAPL VNAOAPL, SRD.RD_DATPGT DATPGT, 
				SRD.RD_DTREF DTREF,     SRD.RD_SEMANA SEMANA, 0 PARCELA,              SRD.RD_TIPO2 TIPO2,   
				SRD.RD_SEQ SEQ,         SRD.RD_PROCES PROCES, SRD.RD_PERIODO PERIODO, SRD.RD_POSTO POSTO,   
				SRD.RD_NUMID NUMID,     SRD.RD_ROTEIR ROTEIR, SRV.RV_TIPOCOD,         SRV.RV_DESC, SRV.RV_IMPRIPD 
				%exp:cCpoAdic%
		FROM %table:SRA% SRA    INNER JOIN      %table:SRD% SRD 
		ON 	    SRA.RA_FILIAL = SRD.RD_FILIAL	AND
				SRA.RA_MAT    = SRD.RD_MAT	%exp:cJoinMex%
		INNER JOIN 	%table:SRV% SRV
		ON		%exp:cFilPd%	AND
				SRV.RV_COD    = SRD.RD_PD	   
		LEFT JOIN %table:SQB% SQB 
		ON 		SRA.RA_DEPTO = SQB.QB_DEPTO   
				AND %exp:cFilSRASQB% 				
		LEFT JOIN %table:RGC% RGC 
		ON 		SRA.RA_KEYLOC = RGC.RGC_KEYLOC   
		%exp:cJoinD%
		WHERE	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND
		   		SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND
		   		SRD.RD_PROCES  =   %exp:Upper(cProcesso)%  AND
		   		SRD.RD_PERIODO =   %exp:Upper(cPeriodo)%   AND  
		   		SRD.RD_ROTEIR  =   %exp:Upper(cRoteiro)%   AND
		   		SRD.RD_SEMANA  =   %exp:Upper(cPagamento)% AND
				SRA.%notDel% %exp:cFiltroD% AND SRV.%notDel% %exp:cNotDel% AND SRD.%notDel% %exp:cCoalese% )
		ORDER BY %exp:cOrdemLan%                                                    					
	 
	ENDSQL  

	END REPORT QUERY oSectLanc
	If nOrdem == 1 .Or. nOrdem == 2
		//-- MatrÌcula x LanÁamentos
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->MAT == cParam},{||(cAliasFun)->RA_FILIAL+(cAliasFun)->RA_MAT})
	ElseIf nOrdem == 3 .Or. nOrdem == 4 
		If cMod1 == "E" 
			//-- C.Custo x MatrÌcula
			oSectFunc:SetParentFilter({|cParam|(cAliasFun)->RA_FILIAL+(cAliasFun)->RA_CC==cParam},{||(cAliasQry)->CTT_FILIAL+(cAliasQry)->CTT_CUSTO})
		Else
			//-- C.Custo x MatrÌcula
			oSectFunc:SetParentFilter({|cParam|(cAliasFun)->RA_CC==cParam},{||(cAliasQry)->CTT_CUSTO})
		EndIf                                                                                         
		//-- MatrÌcula x LanÁamentos
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->MAT == cParam},{||(cAliasFun)->RA_FILIAL+(cAliasFun)->RA_MAT})	
	ElseIf nOrdem == 5 .Or. nOrdem == 6
		If cMod1 == "E" 
			//-- C.Custo x MatrÌcula
			oSectFunc:SetParentFilter({|cParam|(cAliasFun)->FILIAL+(cAliasFun)->CCUSTO==cParam},{||(cAliasQry)->CTT_FILIAL+(cAliasQry)->CTT_CUSTO})
		Else
			//-- C.Custo x MatrÌcula
			oSectFunc:SetParentFilter({|cParam|(cAliasFun)->CCUSTO==cParam},{||(cAliasQry)->CTT_CUSTO})
		EndIf                                                                                          
		//-- MatrÌcula x LanÁamentos
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->MAT == cParam},{||(cAliasFun)->RA_FILIAL+(cAliasFun)->RA_MAT})		
	ElseIf nOrdem == 7 .Or. nOrdem == 8
		//-- Depto x MatrÌcula
		oSectFunc:SetParentFilter({|cParam|(cAliasFun)->RA_DEPTO==cParam},{||(cAliasQry)->QB_DEPTO})
		//-- MatrÌcula x LanÁamentos
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->MAT==cParam},{||(cAliasFun)->RA_FILIAL+(cAliasFun)->RA_MAT})
	ElseIf nOrdem == 9 .Or. nOrdem == 10  
		oSectDept:SetParentQuery()
		oSectFunc:SetParentQuery()
		If cMod1 == "E" 
			//-- C.Custo x Depto  
			oSectDept:SetParentFilter({|cParam|(cAliasFun)->FILIAL+(cAliasFun)->CCUSTO==cParam},{||(cAliasFun)->CTT_FILIAL+(cAliasFun)->CTT_CUSTO})
			//-- Depto x MatrÌcula
			oSectFunc:SetParentFilter({|cParam|(cAliasFun)->FILIAL+(cAliasFun)->RA_DEPTO==cParam},{||(cAliasFun)->CTT_FILIAL+(cAliasFun)->QB_DEPTO})
		Else
			//-- C.Custo x Depto  
			oSectDept:SetParentFilter({|cParam|(cAliasFun)->CCUSTO==cParam},{||(cAliasFun)->CTT_CUSTO})
			//-- Depto x MatrÌcula
			oSectFunc:SetParentFilter({|cParam|(cAliasFun)->RA_DEPTO==cParam},{||(cAliasFun)->QB_DEPTO})		
		EndIf
		//-- MatrÌcula x LanÁamentos
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->MAT == cParam},{||(cAliasFun)->RA_FILIAL+(cAliasFun)->RA_MAT})
	ElseIf nOrdem == 11 .Or. nOrdem == 12
		oSectFunc:SetParentQuery()
		//-- Loc.Pago x MatrÌcula
		oSectFunc:SetParentFilter({|cParam|(cAliasFun)->RA_KEYLOC==cParam},{||(cAliasQry)->RGC_KEYLOC})
		//-- MatrÌcula x LanÁamentos
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->MAT==cParam},{||(cAliasFun)->RA_FILIAL+(cAliasFun)->RA_MAT})
	ElseIf nOrdem == 13
		oSectFunc:SetParentQuery()
		If cMod1 == "E" 
			//-- C.Custo x Item cont·bil X Classe de Valor
			oSectFunc:SetParentFilter({|cParam|(cAliasFun)->FILIAL+(cAliasFun)->CCUSTO+(cAliasFun)->ITEM+(cAliasFun)->CLVL==cParam},{||(cAliasQry)->CTT_FILIAL+(cAliasQry)->CTT_CUSTO+(cAliasQry)->CTD_ITEM+(cAliasQry)->CTH_CLVL})
		Else
			//-- C.Custo x Item cont·bil X Classe de Valor
			oSectFunc:SetParentFilter({|cParam|(cAliasFun)->CCUSTO+(cAliasFun)->ITEM+(cAliasFun)->CLVL==cParam},{||(cAliasQry)->CTT_CUSTO+(cAliasQry)->CTD_ITEM+(cAliasQry)->CTH_CLVL})   		
		EndIf                                                                                          
		//-- MatrÌcula x LanÁamentos
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->MAT == cParam},{||(cAliasFun)->RA_FILIAL+(cAliasFun)->RA_MAT})			
	EndIf
	
Else	//Sintetico                

	cCpoDelim	:= "%RA_FILIAL"
	cCpoDelimC	:= Iif(!Empty(cCCpoQuebra),							;
						cCpoDelim+","+AllTrim(cCCpoQuebra)+"%",		;
						Iif(!Empty(cCpoQuebra ),					;
							cCpoDelim+","+AllTrim(cCpoQuebra)+"%",	;
							cCpoDelim+"%"							;
							)										;
						)
						
	cCpoDelimD	:= Iif(!Empty(cDCpoQuebra),							;
						cCpoDelim+","+AllTrim(cDCpoQuebra)+"%",		;
						Iif(!Empty(cCpoQuebra ),					;
							cCpoDelim+","+AllTrim(cCpoQuebra)+"%",	;
							cCpoDelim+"%"							;
							)										;
						)
						
	cCpoDelim	+= Iif(!Empty(cCpoQuebra ),","+AllTrim(cCpoQuebra)+"%","%")
	cCpoView	+= "%"
	cCpoAls		+= "%"
	
	cFiltro		:= Iif(Empty(cFiltro ),"%%","% AND "+cFiltro +"%") 
	cCpoAlsC	:= Iif(Empty(cCpoAlsC),cCpoAls,cCpoAlsC+"%")
	cCpoAlsD	:= Iif(Empty(cCpoAlsD),cCpoAls,cCpoAlsD+"%")

	cJoinC		:= "% AND SRA.RA_MAT = SRC.RC_MAT "                           
	cJoinD		:= "% AND SRA.RA_MAT = SRD.RD_MAT "
	cJoinC		:= Iif(Empty(cOrgJoin),	cJoinC+"%",cJoinC+cOrgJoin+"%")
	cJoinD		:= Iif(Empty(cOrgJoin),cJoinD+"%",cJoinD+cOrgJoin+"%")
	
	Sx2ChkModo( "CTT", NIL, .F., @cMod1, NIL )

	If nOrdem == 1 .Or. nOrdem == 2
		cJoinView	:= "%%"
		cCpoAdView	:= "%%"
		cExtraC		:= "%%"                
		cExtraD		:= "%%"
		cGroupEC	:= "%%"               
		cGroupED	:= "%%"  
		BEGIN REPORT QUERY oSectFunc
	ElseIf nOrdem == 3 .Or. nOrdem == 4
		cExtraC		:= "% , SRA.RA_CC RCCC %"                
		cExtraD		:= "% , SRA.RA_CC RDCC %"
		cGroupEC	:= "% , RA_CC %"                
		cGroupED	:= "% , RA_CC %"                
		cJoinView	:= "% INNER JOIN " + RetSqlName("CTT") + " CTTA ON CTTA.CTT_CUSTO = tView.RACC WHERE CTTA.D_E_L_E_T_ = ' ' %"
		cCpoAdView	:= "% CTTA.CTT_DESC01, %"  
		BEGIN REPORT QUERY oSectCttc
	ElseIf nOrdem == 5 .Or. nOrdem == 6                      
		cExtraC		:= "% , SRC.RC_CC RCCC %"                
		cExtraD		:= "% , SRD.RD_CC RDCC %"  
		cGroupEC	:= "% , RC_CC %"                
		cGroupED	:= "% , RD_CC %"                  
		If cMod1 == "E"
			cJoinView	:= "% INNER JOIN " + RetSqlName("CTT") + " CTTA ON CTTA.CTT_CUSTO = tView.RCDCC AND CTTA.CTT_FILIAL = tView.RAFILIAL WHERE CTTA.D_E_L_E_T_ = ' ' %"		
		Else		
			cJoinView	:= "% INNER JOIN " + RetSqlName("CTT") + " CTTA ON CTTA.CTT_CUSTO = tView.RCDCC WHERE CTTA.D_E_L_E_T_ = ' ' %"
		Endif
		cCpoAdView	:= "% CTTA.CTT_DESC01, tView.RCDCC, %"  
		BEGIN REPORT QUERY oSectCttc
	ElseIf nOrdem == 7 .Or. nOrdem == 8
		cJoinView	:= "% INNER JOIN " + RetSqlName("SQB") + " SQBA ON SQBA.QB_DEPTO = tView.RADEPTO %"
		cCpoAdView	:= "% SQBA.QB_DESCRIC, %"
		cExtraC		:= "%%"                
		cExtraD		:= "%%"
		cGroupEC	:= "%%"               
		cGroupED	:= "%%"   
		BEGIN REPORT QUERY oSectDept 
	ElseIf nOrdem == 9 .Or. nOrdem == 10
		cExtraC		:= "% , SRC.RC_CC RCCC %"                
		cExtraD		:= "% , SRD.RD_CC RDCC %"       
		cGroupEC	:= "% , RC_CC %"                
		cGroupED	:= "% , RD_CC %"             
		cJoinView	:= "% INNER JOIN " + RetSqlName("CTT") + " CTTA ON CTTA.CTT_CUSTO = tView.RCCC WHERE CTTA.D_E_L_E_T_ = ' ' "
		cJoinView	+= "  INNER JOIN " + RetSqlName("SQB") + " SQBA ON SQBA.QB_DEPTO = tView.RADEPTO %"
		cCpoAdView	:= "% CTTA.CTT_DESC01, SQBA.QB_DESCRIC, RCCC RC_CC,%"  
		BEGIN REPORT QUERY oSectCttc 
	ElseIf nOrdem == 11 .Or. nOrdem == 12
		cJoinView	:= "% INNER JOIN " + RetSqlName("RGC") + " RGC ON RGC.RGC_KEYLOC = tView.RAKEYLOC %"
		cCpoAdView	:= "% RGC.RGC_DESLOC, %" 
		cExtraC		:= "%%"                
		cExtraD		:= "%%"
		cGroupEC	:= "%%"               
		cGroupED	:= "%%"  
		BEGIN REPORT QUERY oSectLocp
	ElseIf nOrdem == 13
		cExtraC		:= "% , SRC.RC_CC RCCC, SRC.RC_ITEM RCITEM, SRC.RC_CLVL RCCLVL %"                
		cExtraD		:= "% , SRD.RD_CC RDCC, SRD.RD_ITEM RDITEM, SRD.RD_ITEM RDCLVL %"       
		cGroupEC	:= "% , RC_CC, RC_ITEM, RC_CLVL %"                
		cGroupED	:= "% , RD_CC, RD_ITEM, RD_CLVL %" 
		If cMod1 == "E"
			cJoinView	:= "% INNER JOIN " + RetSqlName("CTT") + " CTTA ON CTTA.CTT_CUSTO = tView.RCDCC  AND tView.RAFILIAL = CTTA.CTT_FILIAL WHERE CTTA.D_E_L_E_T_ = ' ' "
			cJoinView	+= "  INNER JOIN " + RetSqlName("CTD") + " CTDA ON CTDA.CTD_ITEM = tView.RCDITEM AND tView.RAFILIAL = CTDA.CTD_FILIAL "
			cJoinView	+= "  INNER JOIN " + RetSqlName("CTH") + " CTHA ON CTHA.CTH_CLVL = tView.RCDCLVL AND tView.RAFILIAL = CTHA.CTH_FILIAL %"
		Else
			cJoinView	:= "% INNER JOIN " + RetSqlName("CTT") + " CTTA ON CTTA.CTT_CUSTO = tView.RCDCC  WHERE CTTA.D_E_L_E_T_ = ' ' "
			cJoinView	+= "  INNER JOIN " + RetSqlName("CTD") + " CTDA ON CTDA.CTD_ITEM = tView.RCDITEM  "
			cJoinView	+= "  INNER JOIN " + RetSqlName("CTH") + " CTHA ON CTHA.CTH_CLVL = tView.RCDCLVL %"		
		Endif            
		cCpoAdView	:= "% CTTA.CTT_DESC01, CTDA.CTD_DESC01, CTHA.CTH_DESC01, tView.RCDCC, tView.RCDITEM, tView.RCDCLVL, %" 
		BEGIN REPORT QUERY oSectCttc 	
	EndIf
    
	If At("WHERE",Upper(cJoinView)) > 0 .and. At("%",Upper(cJoinView),2) > 0
		cJoinView := Substr(cJoinView,1,(At("%",Upper(cJoinView),2)-1))
		cJoinView += " AND SRVA.D_E_L_E_T_ = ' ' %"
	ElseIf At("%",Upper(cJoinView),2) > 0
		cJoinView := Substr(cJoinView,1,(At("%",Upper(cJoinView),2)-1))
		cJoinView += " WHERE SRVA.D_E_L_E_T_ = ' ' %"
	Endif 
	
	
	BeginSql alias cAliasQry
	
		SELECT	tView.SALARIO, tView.PD,        tView.HORAS,  tView.VALOR,     tView.PROCES, 
				tView.PERIODO, tView.ROTEIR,    tView.FILIAL, SRVA.RV_TIPOCOD, %exp:cCpoAdView%
				SRVA.RV_DESC,  tView.%exp:cCpoView%             
		FROM
		(
			SELECT 	SUM(SRA.RA_SALARIO) SALARIO, SRC.RC_PD PD,         SUM(SRC.RC_HORAS) HORAS, 
					SUM(SRC.RC_VALOR) VALOR,     SRC.RC_PROCES PROCES, SRC.RC_PERIODO PERIODO,  
					SRC.RC_ROTEIR ROTEIR,        SRC.RC_FILIAL FILIAL	%exp:cExtraC%, 
					SRA.%exp:cCpoAlsC%
			FROM  %table:SRA% SRA	
			INNER JOIN %table:SRC% SRC 
			ON 		SRA.RA_FILIAL = SRC.RC_FILIAL %exp:cJoinC%
			WHERE 	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND 
					SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND 
					SRC.RC_PROCES  =   %exp:Upper(cProcesso)%  AND 
					SRC.RC_PERIODO =   %exp:Upper(cPeriodo)%   AND 
					SRC.RC_ROTEIR  =   %exp:Upper(cRoteiro)%   AND 
					SRC.RC_SEMANA =    %exp:Upper(cPagamento)% AND 
					SRA.%notDel% %exp:Upper(cFiltro)% AND SRC.%notDel% 
			GROUP BY RC_PROCES, RC_PERIODO, RC_ROTEIR, %exp:cCpoDelimC%, RC_PD, RC_FILIAL %exp:cGroupEC%
			
			UNION
			
			(SELECT SUM(SRA.RA_SALARIO) SALARIO, SRD.RD_PD PD,         SUM(SRD.RD_HORAS) HORAS, 
					SUM(SRD.RD_VALOR) VALOR,     SRD.RD_PROCES PROCES, SRD.RD_PERIODO PERIODO,  
					SRD.RD_ROTEIR ROTEIR,        SRD.RD_FILIAL FILIAL	%exp:cExtraD%,
					SRA.%exp:cCpoAlsD%
			FROM  %table:SRA% SRA	
			INNER JOIN %table:SRD% SRD 
			ON 		SRA.RA_FILIAL = SRD.RD_FILIAL %exp:cJoinD%
			WHERE 	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND 
					SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND 
					SRD.RD_PROCES  =   %exp:Upper(cProcesso)%  AND 
					SRD.RD_PERIODO =   %exp:Upper(cPeriodo)%   AND 
					SRD.RD_ROTEIR  =   %exp:Upper(cRoteiro)%   AND 
					SRD.RD_SEMANA =    %exp:Upper(cPagamento)% AND 
					SRA.%notDel% %exp:Upper(cFiltro)% AND SRD.%notDel% 
			GROUP BY RD_PROCES, RD_PERIODO, RD_ROTEIR, %exp:cCpoDelimD%, RD_PD, RD_FILIAL %exp:cGroupED%)
		) tView
		INNER JOIN	%table:SRV% SRVA
		ON			SRVA.RV_COD = tView.PD %exp:cJoinView%

		ORDER BY %exp:cCpoDelim%, PD 
    EndSql
    
	If nOrdem == 1 .Or. nOrdem == 2
		END REPORT QUERY oSectFunc
		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL == cParam},{||(cAliasQry)->RA_FILIAL})
	ElseIf nOrdem == 3 .Or. nOrdem == 4
		END REPORT QUERY oSectCttc
		oSectFunc:SetParentQuery()
		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->RA_CC == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_CC})
	ElseIf nOrdem == 5 .Or. nOrdem == 6
		END REPORT QUERY oSectCttc
		oSectFunc:SetParentQuery()
		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->RCDCC == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RCDCC})
	ElseIf nOrdem == 7 .Or. nOrdem == 8
		END REPORT QUERY oSectDept
		oSectFunc:SetParentQuery()
		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->RA_DEPTO == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_DEPTO})
	ElseIf nOrdem == 9 .Or. nOrdem == 10
		END REPORT QUERY oSectCttc
		oSectDept:SetParentQuery()
		oSectFunc:SetParentQuery()
		//oSectFunc:SetParentFilter({|cParam|(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_CC == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_CC})
		oSectFunc:SetParentFilter({|cParam|(cAliasQry)->RA_FILIAL+(cAliasQry)->RC_CC == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RC_CC})
		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->RA_DEPTO == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_DEPTO})
	ElseIf nOrdem == 11 .Or. nOrdem == 12
		END REPORT QUERY oSectLocp
		oSectFunc:SetParentQuery()
		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->RA_KEYLOC == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_KEYLOC})
	Elseif nOrdem == 13
		END REPORT QUERY oSectCttc
		
		oSectCLVL:SetParentQuery()		
		oSectCLVL:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->RCDCC+(cAliasQry)->RCDITEM+(cAliasQry)->RCDCLVL == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RCDCC+(cAliasQry)->RCDITEM+(cAliasQry)->RCDCLVL})
		
		oSectItem:SetParentQuery()
		oSectItem:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->RCDCC+(cAliasQry)->RCDITEM == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RCDCC+(cAliasQry)->RCDITEM})		
		
		oSectFunc:SetParentQuery()
		oSectFunc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->RCDCC+(cAliasQry)->RCDITEM+(cAliasQry)->RCDCLVL == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RCDCC+(cAliasQry)->RCDITEM+(cAliasQry)->RCDCLVL})

		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->RCDCC+(cAliasQry)->RCDITEM+(cAliasQry)->RCDCLVL == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RCDCC+(cAliasQry)->RCDITEM+(cAliasQry)->RCDCLVL})
	EndIf
	cAliasFun	:= cAliasQry
	
	//Contagem de funcionarios
	fContFunc(cJoinC,cJoinD,cSitQuery,cCatQuery,cProcesso,cPeriodo,cRoteiro,cPagamento,cFiltro)
	          
EndIf

//-- Seleciona tabela de funcionarios  
dbSelectArea( "SM0" )     
dbSelectArea( cAliasQry )
(cAliasQry)->(DbGoTop())
                                 
//-- Define o total da regua da tela de processamento do relatorio
oReport:SetMeter(LastRec())        
      
If (cAliasQry)->(Eof())
	oSectionh:Disable()
EndIf
oSectionh:SetLineCondition({||	If(cCodFilial != (cAliasQry)->RA_FILIAL,;
									fInfo(@aInfo, (cAliasQry)->RA_FILIAL),;
									NIL),;
								.T.	}	)

oReport:OnPageBreak({|| oSectionh:Init(), oSectionh:PrintLine(), oSectionh:Finish(), oReport:ThinLine() })

//-- Altera o titulo do relatorio
oReport:SetTitle(cTitulo)

If nOrdem == 1 .Or. nOrdem == 2
	oSectFunc:Print()
ElseIf nOrdem == 3 .Or. nOrdem == 4 .Or. nOrdem == 5 .Or. nOrdem == 6 
	If nAnaSin	== 1	//AnalÌtico
		oSectCttc:Print()
	Else				//SintÈtico
		oSectFunc:Print()
	EndIf
ElseIf nOrdem == 7 .Or. nOrdem == 8  
	If nAnaSin	== 1	//AnalÌtico
		oSectDept:Print()
	Else				//SintÈtico
		oSectFunc:Print()
	EndIf 
ElseIf nOrdem == 9 .Or. nOrdem == 10
	If nAnaSin	== 1	//AnalÌtico
		oSectCttc:Print()     
	Else				//SintÈtico
		oSectDept:Print()
	EndIf
ElseIf nOrdem == 11 .Or. nOrdem == 12  
	If nAnaSin	== 1	//AnalÌtico
		oSectLocp:Print()
	Else				//SintÈtico
		oSectFunc:Print()
	EndIf
ElseIf nOrdem == 13
	If lSint
		oSectItem:Hide()										
		oSectCLVL:Hide()										
		oSectFunc:Hide()										
		oSectLanc:Hide()										
	Endif
	oSectCttc:Print()
EndIf

If lDifLiq .AND. nAnaSin == 1	//AnalÌtico
	//IMPRIME AS DIFERENCAS DE LIQUIDOS
	fImprDifLiq(oReport)
	
	//FINALIZA O RELATORIO PARA IMPRESSAO DAS DIFERENCAS DE LIQUIDOS
	oReport:Finish() 
	oReport:aBreak := {}
	oReport:aCollection := {}
	oReport:aFunction := {}                                         
EndIf

//imprime total de funcionarios gerados.
oReport:SkipLine()
oReport:PrintText(OemToAnsi(STR0056) + Str(nTotFunc))

If nAnaSin == 1
	oReport:ThinLine()
	oReport:SkipLine()
EndIf

If nOrdem == 13
	oReport:aBreak := {}
	oReport:aCollection := {}
	oReport:aFunction := {}
EndIf
  
Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ fBuscaValSal  ≥ Autor ≥ Tania Bronzeri   ≥ Data ≥28/11/2007≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Encontra o salario a imprimir no relatorio                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Folha Mexico                                               ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function fBuscaValSal()
Local nValSal	:= 0

nValSal := fBuscaSal(dDataRef,,,.F.)
If nValSal ==0 
	If nAnaSin == 1
		nValSal := (cAliasQry)->RA_SALARIO
	ElseIf nAnaSin == 2
		nValSal := (cAliasQry)->SALARIO	
	EndIf
EndIf

Return nValSal

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ fImprimeLanca ≥ Autor ≥ Tania Bronzeri        ≥ Data ≥06/12/2007≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Imprime os lancamentos da Folha de Pagamento                    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ GPER106                                                         ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function fImprimeLanca(oSelf) 

Local aArea	:= GetArea()
Local cPDB	:= ""	//Horas / Dias / Valores
Local nMax	:= 0	//Controle maximo de verbas por tipo
Local nMaxP := 0
Local nMaxD := 0
Local nMaxB := 0
Local nCta	:= 0
Local nCtaB	:= 0
Local lImprLine 

If oSelf:cName == "FUNCIONARIO"
	oSelf:oReport:SkipLine()
	If oSelf:lVisible == .T.
		oSelf:oReport:FatLine()
	ElseIf lSint
		nTotFunc++
	Endif
	lPrinOn	:= .T. 
ElseIf oSelf:cName == "LANCAMENTO"
	If lPrinOn
		oSelf:SetLineStyle(.F.)
		aLanP	:= {}
		aLanD  	:= {}
		aLanB 	:= {}
		
		While (cAliasQry)->(!Eof()) .And. ;
				(cAliasQry)->FILIAL == (cAliasFun)->RA_FILIAL .And. ;
				(cAliasQry)->MAT == (cAliasFun)->RA_MAT
		
			cPDB:=(cAliasQry)->RV_TIPOCOD
			aNomeFunc := { (cAliasQry)->RA_FILIAL, (cAliasQry)->RA_MAT, (cAliasQry)->RA_NOME }
			
			If cPDB == "1"
				nPos := Ascan(aLanP,{ |x| x[1] = (cAliasQry)->PD })
				If nPos > 0 .And. lSumaVerba
					aLanP[nPos,3] += (cAliasQry)->HORAS
					aLanP[nPos,4] += (cAliasQry)->VALOR
				Else
					aAdd(aLanP,{					 ;
								(cAliasQry)->PD		,;
								Left((cAliasQry)->RV_DESC,15)	,;
								(cAliasQry)->HORAS	,;
								(cAliasQry)->VALOR	,;
								(cAliasQry)->SEQ	,;
								})
				EndIf
			ElseIf cPDB == "2"
				nPos := Ascan(aLanD,{ |x| x[1] = (cAliasQry)->PD })
				If nPos > 0 .And. lSumaVerba
					aLanD[nPos,3] += (cAliasQry)->HORAS
					aLanD[nPos,4] += (cAliasQry)->VALOR
				Else
					aAdd(aLanD,{					 ;
								(cAliasQry)->PD		,;
								Left ((cAliasQry)->RV_DESC,15)	,;
								(cAliasQry)->HORAS	,;
								(cAliasQry)->VALOR	,;
								(cAliasQry)->SEQ	,;
								})
				EndIf
			ElseIf cPDB $ "3/4" 
				nPos := Ascan(aLanB,{ |x| x[1] = (cAliasQry)->PD })
				If nPos > 0 .And. lSumaVerba
					aLanB[nPos,3] += (cAliasQry)->HORAS
					aLanB[nPos,4] += (cAliasQry)->VALOR
				Else
					aAdd(aLanB,{					 ;
								(cAliasQry)->PD 	,;
								Left ((cAliasQry)->RV_DESC,15)	,;
								(cAliasQry)->HORAS	,;
								(cAliasQry)->VALOR	,;
								(cAliasQry)->SEQ	,;
								(cAliasQry)->RV_IMPRIPD;
								})
				EndIf
			EndIf
		    
			(cAliasQry)->(DbSkip())     
		EndDo 
					
		nMaxP	:= Len(aLanP)
		nMaxD 	:= Len(aLanD)
		nMaxB 	:= Len(aLanB)
		nMax	:= MAX(MAX(nMaxP,nMaxD),nMaxB)                  
		
	   	aSort(aLanB,,,{ |x,y| x[6]+x[1] < y[6]+y[1]})
		lPrinOn := .F.
		nCtaB := 1		
		oSelf:Init()
		For nCta :=1 to nMax
		    
			lImprLine := .F.
			If nCta > nMaxP  
				oSelf:Cell("REFERP"):Hide()
				oSelf:Cell("VALORP"):Hide()
				oSelf:Cell("PDP"   ):Hide()
				oSelf:Cell("DESCP" ):Hide()
				oSelf:Cell("PIPEP"):Hide()
			
				oSelf:Cell("REFERP"):SetPicture("")
				oSelf:Cell("VALORP"):SetPicture("")
				oSelf:Cell("PDP"   ):SetValue("")	//"Cod."
				oSelf:Cell("DESCP" ):SetValue("")	//"DescriÁ„o"
				oSelf:Cell("REFERP"):SetValue("")	//"Ref."
				oSelf:Cell("VALORP"):SetValue("")	//"Valor" 
				
				lImprLine := lImprLine .OR. .F.
			Else
				oSelf:Cell("REFERP"):Show()
				oSelf:Cell("VALORP"):Show()
				oSelf:Cell("PDP"   ):Show()
				oSelf:Cell("DESCP" ):Show()
				oSelf:Cell("PIPEP"):Show()
				
				oSelf:Cell("REFERP"):SetPicture("@E 999,999.99")
				oSelf:Cell("VALORP"):SetPicture("@E 99,999,999,999.99")
				oSelf:Cell("PDP"   ):SetValue(aLanP[nCta,1])	//"Cod."
				oSelf:Cell("DESCP" ):SetValue(aLanP[nCta,2])	//"DescriÁ„o"
				oSelf:Cell("REFERP"):SetValue(aLanP[nCta,3])	//"Ref."
				oSelf:Cell("VALORP"):SetValue(aLanP[nCta,4])	//"Valor" 
				lImprLine := lImprLine .OR. .T.
			EndIf
		
			If nCta > nMaxD
				oSelf:Cell("REFERD"):Hide()
				oSelf:Cell("VALORD"):Hide()
				oSelf:Cell("PDD"   ):Hide()
				oSelf:Cell("DESCD" ):Hide()
				oSelf:Cell("PIPED"):Hide()
				
				oSelf:Cell("REFERD"):SetPicture("")
				oSelf:Cell("VALORD"):SetPicture("")
				oSelf:Cell("PDD"   ):SetValue("")	//"Cod."
				oSelf:Cell("DESCD" ):SetValue("")	//"DescriÁ„o"
				oSelf:Cell("REFERD"):SetValue("")	//"Ref."
				oSelf:Cell("VALORD"):SetValue("")	//"Valor" 
				lImprLine := lImprLine .OR. .F.
			Else
				oSelf:Cell("REFERD"):Show()
				oSelf:Cell("VALORD"):Show()
				oSelf:Cell("PDD"   ):Show()
				oSelf:Cell("DESCD" ):Show()
				oSelf:Cell("PIPED"):Show()   
				
				oSelf:Cell("REFERD"):SetPicture("@E 999,999.99")
				oSelf:Cell("VALORD"):SetPicture("@E 99,999,999,999.99")
				oSelf:Cell("PDD"   ):SetValue(aLanD[nCta,1])	//"Cod."
				oSelf:Cell("DESCD" ):SetValue(aLanD[nCta,2])	//"DescriÁ„o"
				oSelf:Cell("REFERD"):SetValue(aLanD[nCta,3])	//"Ref."
				oSelf:Cell("VALORD"):SetValue(aLanD[nCta,4])	//"Valor"     
				lImprLine := lImprLine .OR. .T.
			EndIf
		
			If nCta > nMaxB .OR. nCtaB > nMaxB
				oSelf:Cell("VALORB"):SetPicture("")
				oSelf:Cell("PDB"   ):SetValue("")	//"Cod."
				oSelf:Cell("DESCB" ):SetValue("")	//"DescriÁ„o"
				If cPaisLoc == "COS"    
					oSelf:Cell("REFERB"):Hide()
					oSelf:Cell("REFERB"):SetPicture("")
					oSelf:Cell("REFERB"):SetValue(aLanD[nCta,3])	//"Ref."					
				Endif
				oSelf:Cell("VALORB"):SetValue("")	//"Valor"
				lImprLine := lImprLine .OR. .F.
			Else                                        
            	If nCta > nMaxB  
					oSelf:Cell("VALORB"):Hide()
					oSelf:Cell("PDB"   ):Hide()
					oSelf:Cell("DESCB" ):Hide()
					lImprLine := lImprLine .OR. .F.
					
					oSelf:Cell("VALORB"):SetPicture("")
					oSelf:Cell("PDB"   ):SetValue("")	//"Cod."
					oSelf:Cell("DESCB" ):SetValue("")	//"DescriÁ„o"
					oSelf:Cell("VALORB"):SetValue("")	//"Valor"    
					If cPaisLoc == "COS"    
						oSelf:Cell("REFERB"):Hide()
						oSelf:Cell("REFERB"):SetPicture("")
						oSelf:Cell("REFERB"):SetValue(aLanD[nCta,3])	//"Ref."					
					Endif					
				Else  
				   	If aLanB[nCta,6] == "2" .OR. !lImpBase 
						oSelf:Cell("VALORB"):Hide()
						oSelf:Cell("PDB"   ):Hide()
						oSelf:Cell("DESCB" ):Hide() 
						If cPaisLoc == "COS"    
							oSelf:Cell("REFERB"):Hide()						
						Endif
						lImprLine := lImprLine .OR. .F. 
					Else          
						oSelf:Cell("VALORB"):Show()
						oSelf:Cell("PDB"   ):Show()
						oSelf:Cell("DESCB" ):Show()
						If cPaisLoc == "COS"    
							oSelf:Cell("REFERB"):Show()						
						Endif						
						lImprLine := lImprLine .OR. .T.
					EndIf	  
					oSelf:Cell("VALORB"):SetPicture("@E 99,999,999,999.99")
					oSelf:Cell("PDB"   ):SetValue(aLanB[nCta,1])	//"Cod."
					oSelf:Cell("DESCB" ):SetValue(Substr(aLanB[nCta,2],1,15))	//"DescriÁ„o" 
					If cPaisLoc == "COS" 
						oSelf:Cell("REFERB"):SetPicture("@E 999,999.99")
						oSelf:Cell("REFERB"):SetValue(aLanB[nCta,3])	//"Ref."
					Endif
					oSelf:Cell("VALORB"):SetValue(aLanB[nCta,4])	//"Valor"   
				EndIf		
			EndIf

			If nCta < nMax 
				If lImprLine 
					oSelf:PrintLine()
				Endif
			EndIf
				     
		Next nCta
		
		oSelf:Finish()
	EndIf
EndIf

RestArea( aArea )

Return .T.


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ fImprSint     ≥ Autor ≥ Tania Bronzeri        ≥ Data ≥27/02/2008≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Imprime os lancamentos da Folha de Pagamento Sintetica          ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ GPER106                                                         ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function fImprSint(oSelf) 

Local aArea	:= GetArea()
Local cPDB	:= ""	//Horas / Dias / Valores
Local nMax	:= 0	//Controle maximo de verbas por tipo
Local nMaxP := 0
Local nMaxD := 0
Local nMaxB := 0
Local nCta	:= 0
Local aLanP	:= {}
Local aLanD := {}
Local aLanB := {}
Local cCpoQbr	:= (cAliasQry)->(&(cCpoQuebra))
cDAnt := (cAliasQry)->FILIAL + IIf(Empty(cCpoQbr), "", cCpoQbr) 

If oSelf:cName != "LANCAMENTO"  
	oSelf:oReport:SkipLine()
	oSelf:oReport:FatLine()
	lPrinOn	:= .T.           
Else
	If lPrinOn          
		oSelf:lVisible := .T.
		oSelf:SetLineStyle(.F.)
		aLanP	:= {}
		aLanD  	:= {}
		aLanB 	:= {}
		
		While (cAliasQry)->(!Eof()) .And. ;
			cDAnt == (cAliasQry)->FILIAL + IIf(Empty((cAliasQry)->(&(cCpoQuebra))), "", (cAliasQry)->(&(cCpoQuebra))) 

			cPDB:=(cAliasQry)->RV_TIPOCOD
			If cPDB == "1"
				aAdd(aLanP,{						 ;
							(cAliasQry)->PD			,;
							(cAliasQry)->RV_DESC	,;
							(cAliasQry)->HORAS		,;
							(cAliasQry)->VALOR		,;
							})
			ElseIf cPDB == "2"
				aAdd(aLanD,{						 ;
							(cAliasQry)->PD			,;
							(cAliasQry)->RV_DESC	,;
							(cAliasQry)->HORAS		,;
							(cAliasQry)->VALOR		,;
							})
			ElseIf cPDB $ "3/4" 
				aAdd(aLanB,{						 ;
							(cAliasQry)->PD 		,;
							(cAliasQry)->RV_DESC	,;
							(cAliasQry)->HORAS		,;
							(cAliasQry)->VALOR		,;
							})
			EndIf
		
			(cAliasQry)->(DbSkip())     
		EndDo 
					
		nMaxP	:= Len(aLanP)
		nMaxD 	:= Len(aLanD)
		nMaxB 	:= Len(aLanB)
		nMax	:= MAX(MAX(nMaxP,nMaxD),nMaxB) 
		lPrinOn := .F.
		
		oSelf:Init()   

		For nCta :=1 to nMax
		
			If nCta > nMaxP
				oSelf:Cell("REFERP"):SetPicture("")
				oSelf:Cell("VALORP"):SetPicture("")
				oSelf:Cell("PDP"   ):SetValue("")	//"Cod."
				oSelf:Cell("DESCP" ):SetValue("")	//"DescriÁ„o"
				oSelf:Cell("REFERP"):SetValue("")	//"Ref."
				oSelf:Cell("VALORP"):SetValue("")	//"Valor"
			Else
				oSelf:Cell("REFERP"):SetPicture("@E 999,999.99")
				oSelf:Cell("VALORP"):SetPicture("@E 99,999,999,999.99")
				oSelf:Cell("PDP"   ):SetValue(aLanP[nCta,1])	//"Cod."
				oSelf:Cell("DESCP" ):SetValue(Substr(aLanP[nCta,2],1,14))	//"DescriÁ„o"
				oSelf:Cell("REFERP"):SetValue(aLanP[nCta,3])	//"Ref."
				oSelf:Cell("VALORP"):SetValue(aLanP[nCta,4])	//"Valor"
			EndIf
		
			If nCta > nMaxD
				oSelf:Cell("REFERD"):SetPicture("")
				oSelf:Cell("VALORD"):SetPicture("")
				oSelf:Cell("PDD"   ):SetValue("")	//"Cod."
				oSelf:Cell("DESCD" ):SetValue("")	//"DescriÁ„o"
				oSelf:Cell("REFERD"):SetValue("")	//"Ref."
				oSelf:Cell("VALORD"):SetValue("")	//"Valor"
			Else
				oSelf:Cell("REFERD"):SetPicture("@E 999,999.99")
				oSelf:Cell("VALORD"):SetPicture("@E 99,999,999,999.99")
				oSelf:Cell("PDD"   ):SetValue(aLanD[nCta,1])	//"Cod."
				oSelf:Cell("DESCD" ):SetValue(Substr(aLanD[nCta,2],1,14))	//"DescriÁ„o"
				oSelf:Cell("REFERD"):SetValue(aLanD[nCta,3])	//"Ref."
				oSelf:Cell("VALORD"):SetValue(aLanD[nCta,4])	//"Valor"
			EndIf
		
			If nCta > nMaxB
				oSelf:Cell("VALORB"):SetPicture("")
				oSelf:Cell("PDB"   ):SetValue("")	//"Cod."
				oSelf:Cell("DESCB" ):SetValue("")	//"DescriÁ„o"
				oSelf:Cell("VALORB"):SetValue("")	//"Valor"    
				If cPaisLoc == "COS"    
					oSelf:Cell("REFERB"):SetPicture("")
					oSelf:Cell("REFERB"):SetValue(aLanD[nCta,3])	//"Ref."					
				Endif					
			Else 
			   	If !lImpBase 
					oSelf:Cell("VALORB"):Hide()
					oSelf:Cell("PDB"   ):Hide()
					oSelf:Cell("DESCB" ):Hide() 
				EndIf			
				oSelf:Cell("VALORB"):SetPicture("@E 99,999,999,999.99")
				oSelf:Cell("PDB"   ):SetValue(aLanB[nCta,1])	//"Cod."
				oSelf:Cell("DESCB" ):SetValue(Substr(aLanB[nCta,2],1,15))	//"DescriÁ„o"
				If cPaisLoc == "COS" 
					oSelf:Cell("REFERB"):SetPicture("@E 999,999.99")
					oSelf:Cell("REFERB"):SetValue(aLanB[nCta,3])	//"Ref."
				Endif				
				oSelf:Cell("VALORB"):SetValue(aLanB[nCta,4])	//"Valor"
			EndIf
		
			If nCta < nMax
				oSelf:PrintLine()
			EndIf
				     
		Next nCta
		
		oSelf:Finish() 
	Else
		If nAnaSin == 1
			oSelf:lVisible := .F.
		EndIf
	EndIf
EndIf

RestArea( aArea )

Return .T.


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ fQueryVisao   ≥ Autor ≥ Tania Bronzeri        ≥ Data ≥10/03/2008≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Pesquisa Visao / Departamento para a Arquitetura Organizacional.≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ GPER106                                                         ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function fQueryVisao()

Local aArea		:= GetArea()
Local aChave	:= array(2)
Local cQuery 	:= ""
Local cQryAlias	:= GetNextAlias()

dbSelectArea("RD4")
dbCloseArea()               
cQuery := "SELECT RD4.RD4_CHAVE, RD4.RD4_FILIDE FROM " + RetSqlName("RD4") + " RD4 "
cQuery += "INNER JOIN " + RetSqlName("RDK") + " RDK "
cQuery += "ON RD4_CODIGO = RDK_CODIGO AND RD4_FILIAL = RDK_FILIAL "
cQuery += "WHERE RD4_CODIDE = '" + cCodDepto + "' AND RDK_HIERAR = '1' AND RDK_CODIGO = '" + cCodVisao + "' "
cQuery += "AND RD4.D_E_L_E_T_ <> '*' AND RDK.D_E_L_E_T_ <> '*' "
cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQryAlias,.T.,.T.)

aChave[1]	:= (cQryAlias)->RD4_FILIDE
aChave[2]	:= (cQryAlias)->RD4_CHAVE

(cQryAlias)->(DbCloseArea())

RestArea( aArea )

Return aChave

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥GPER106   ∫Autor  ≥Microsiga           ∫ Data ≥  09/11/08   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥                                                            ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function fCalcDifLiq( nValDif )

Local nCont 		:= 0
Local nProc 		:= aScan( aLanB, { |x| x[1] == cPdLiq})
Local nValLiq		:= 0
Local nTotVal		:= 0
Local nValPro		:= 0
Local nValDes		:= 0

Local cRet	:= ""

	//Soma os Proventos
	For nCont := 1 To Len(aLanP)
		//nValPro := nValPro+ If ( aLanP[ nCont, 4 ] < 0 , ( -1*aLanP[ nCont, 4 ] ),  aLanP[ nCont, 4 ] )
		nValPro := nValPro + aLanP[ nCont, 4 ] 
	Next
	
	//Soma os Descontos
	For nCont := 1 To Len(aLanD)
		//nValDes := nValDes+ If ( aLanD[ nCont, 4 ] < 0, (-1*aLanD[ nCont, 4 ] ), aLanD[ nCont, 4 ] )
		nValDes := nValDes+ aLanD[ nCont, 4 ] 
	Next
	
	If ( nProc > 0 )
		nValLiq	:= aLanB[ nProc, 4 ]
	Else
		nValLiq := 0
	EndIf  
			
	If 	( ( nTotVal := ( nValLiq - ( nValPro - nValDes ) )  ) != 0 )
	
		cRet := " "+OemToAnsi(STR0055)+" " 	+ AllTrim(aNomeFunc[1]) 
		cRet += Space(15-Len(cRet)) + "|"
		cRet += " "+OemToAnsi(STR0002)+" " + AllTrim(aNomeFunc[2]) 
		cRet += Space(35-Len(cRet)) + "|"
		cRet += " "+OemToAnsi(STR0003)+" " + Substr(AllTrim(aNomeFunc[3]), 1, 25) 
		cRet += Space(70-Len(cRet)) + "|"
		cRet += " "+OemToAnsi(STR0027)+" " + AllTrim(cPdLiq)
 		cRet += " | "+OemToAnsi(STR0053)+" " + AllTrim(Str(nTotVal))
 		//Adiciona resultado no array que sera impresso no final 
 		//do relatorio com todas as diferencas de liquidos
		aAdd(aDifLiquidos, cRet)
					
		cRet := " "+OemToAnsi(STR0053)+" " + AllTrim(Str(nTotVal))		
	Else
		cRet := " "+OemToAnsi(STR0039)+" 0.00" 
	EndIf

                                  
Return cRet

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥GPER106   ∫Autor  ≥Microsiga           ∫ Data ≥  09/12/08   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥                                                            ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function fImprDifLiq( oReport )

Local nCont		:= 0
Local nTamADif 	:= Len(aDifLiquidos)

oSectDifLiq:Init()
oSectDifLiq:cell("DIFLIQ"):SetValue( OemToAnsi(STR0053) ) 
oSectDifLiq:PrintLine()
oReport:ThinLine()     
oReport:SkipLine()

If ( nTamADif > 0 )
	For nCont := 1 To nTamADif 
		oSectDifLiq:cell("DIFLIQ"):SetValue( aDifLiquidos[ nCont ] )
   		oSectDifLiq:PrintLine()
	Next
EndIf             

oReport:SkipLine()

Return ( Nil )
       


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥fImprQFu  ∫Autor  ≥Reginaldo           ∫ Data ≥  15/10/09   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥imprime a total de funcionario que foram Gerados	          ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GPER106                                                    ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Function fImprQFun( oReport )

oReport:SkipLine()
oSectQtdFun:Init()
oSectQtdFun:cell("TOTFUNC"):SetValue( OemToAnsi(STR0056) + Str(nTotFunc) ) 
oSectQtdFun:PrintLine()

If nAnaSin == 1
	oReport:ThinLine()
	oReport:SkipLine()
EndIf

Return ( Nil )

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥fCountTotFunc∫Autor  ≥Reginaldo           ∫ Data ≥  15/10/09   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Conta os funcionarios que ser„o imprssos na opÁ„o analitica    ∫±±
±±∫          ≥                                                               ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GPER106                                                       ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function fCountTotFunc()
	nTotFunc++	          
Return Nil 

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥fContFunc    ∫Autor  ≥Reginaldo           ∫ Data ≥  20/10/09   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Conta os funcionarios que ser„o imprssos na opÁ„o sintetica    ∫±±
±±∫          ≥                                                               ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GPER106                                                       ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function fContFunc(cJoinC,cJoinD,cSitQuery,cCatQuery,cProcesso,cPeriodo,cRoteiro,cPagamento,cFiltro)

		BeginSql alias cAliasFunTT
			
			SELECT Sum(TOTAL) Tot FROM (
				SELECT	COUNT(MATRICULA) TOTAL
				FROM
				(
					SELECT 	RC_FILIAL  FILIAL, RC_MAT MATRICULA
					FROM  %table:SRA% SRA	
					INNER JOIN %table:SRC% SRC 
					ON 		SRA.RA_FILIAL = SRC.RC_FILIAL %exp:cJoinC%
					WHERE 	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND 
							SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND 
							SRC.RC_PROCES  =   %exp:Upper(cProcesso)%  AND 
							SRC.RC_PERIODO =   %exp:Upper(cPeriodo)%   AND 
							SRC.RC_ROTEIR  =   %exp:Upper(cRoteiro)%   AND 
							SRC.RC_SEMANA =    %exp:Upper(cPagamento)% AND 
							SRA.%notDel% %exp:Upper(cFiltro)% AND SRC.%notDel% 
					GROUP BY RC_FILIAL, RC_MAT
					
					UNION
					
					(SELECT RD_FILIAL FILIAL , RD_MAT MATRICULA 
					FROM  %table:SRA% SRA	
					INNER JOIN %table:SRD% SRD 
					ON 		SRA.RA_FILIAL = SRD.RD_FILIAL %exp:cJoinD%
					WHERE 	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND 
							SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND 
							SRD.RD_PROCES  =   %exp:Upper(cProcesso)%  AND 
							SRD.RD_PERIODO =   %exp:Upper(cPeriodo)%   AND 
							SRD.RD_ROTEIR  =   %exp:Upper(cRoteiro)%   AND 
							SRD.RD_SEMANA =    %exp:Upper(cPagamento)% AND 
							SRA.%notDel% %exp:Upper(cFiltro)% AND SRD.%notDel% 
					GROUP BY RD_FILIAL , RD_MAT )
				) tView
				GROUP BY MATRICULA, tView.FILIAL
				)tViewTot
		EndSql

	 nTotFunc := (cAliasFunTT)->tot
	
return()	
  
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ fCtrlDtRa  ≥ Autor ≥ Equipe RH - N3        ≥ Data ≥01/09/2010≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Controle de habilitaÁ„o e desabilitaÁ„o das cÈlulas de impre-≥±±
±±≥			 ≥ ss„o das datas de Admiss„o, Readmiss„o e Reconhecimento.     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ GPER106                                                      ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/  
Static Function fCtrlDtRA(oSecAux)
Local aArea := GetArea()

	dbSelectArea( cAliasFun )    
	If cPaisLoc != "MEX" .OR. cPaisLoc == "CHI"
		oSecAux:Cell("RA_ADMISSA"):Enable()	
	Else
		If !Empty((cAliasFun)->RA_DTREC)
			
			oSecAux:Cell("RA_DTREC"  ):Enable()		
			oSecAux:Cell("RA_FECREI" ):Disable()
			oSecAux:Cell("RA_ADMISSA"):Disable()
		
		ElseIf !Empty((cAliasFun)->RA_FECREI)
			
			oSecAux:Cell("RA_FECREI" ):Enable()
			oSecAux:Cell("RA_DTREC"  ):Disable()
			oSecAux:Cell("RA_ADMISSA"):Disable()

		Else
			
			oSecAux:Cell("RA_ADMISSA"):Enable()
			oSecAux:Cell("RA_DTREC"  ):Disable()
			oSecAux:Cell("RA_FECREI" ):Disable()

		EndIf
	Endif

RestArea(aArea)
Return


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥fGR106join	≥ Autor ≥  Equipe RH	           ≥ Data ≥ 19/09/2012 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥O tratamento a seguir deve-se ao problema do embedded SQL n„o        ≥±±
±±≥			 ≥converter clausula "SUBSTRING" no INNER JOIN, ao usar banco de dados ≥±±
±±≥			 ≥ORACLE. E segundo sustentaÁao FRAMEWORK, devemos alterar consulta SQL≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±± 
±±≥Parametro ≥ExpC1 - Obrigatorio - Vari·vel com Primeira tabela do "inner join"   ≥±±
±±≥			 ≥ExpC2 - Obrigatorio - Vari·vel com Segunda  tabela do "inner join"   ≥±±
±±≥			 ≥ExpC3 - Vari·vel indica se retorno dever· conter "%   %". Caso vazio ≥±±
±±≥			 ≥        o seu valor padr„o ser· "".                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥GPER106															   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/

Static Function fGR106join(cTabela1, cTabela2,cEmbedded)
	Local cJoinFil1 := SUBSTR(cTabela1,2,3)+"_FILIAL"   
	Local cJoinFil2 := IIf(( cTabela2 $ "RGC|RCO|CTT|CTD|CTH" ),cTabela2+"_FILIAL", SUBSTR(cTabela2,2,3)+"_FILIAL")   
	Local cFiltJoin := ""
	Default cEmbedded := ""

	cFiltJoin := cEmbedded + FWJoinFilial(cTabela1, cTabela2) + cEmbedded	

	If (AT("SUBSTRING",cFiltJoin) > 0 )
		IF UPPER(cTabela1) ==  "SRA"
			cFiltJoin:= cEmbedded + " ("+ IIF(EMPTY(mv_par05),"", mv_par05 + " AND ") + cTabela2+"."+cJoinFil2+" = '"+ FWxFilial(cTabela1,FWxFilial(cTabela2)) +"'"+") "+cEmbedded   
		Else
			cFiltJoin:= cEmbedded + " ("+cTabela1+"."+ cJoinFil1+ " = '" + FWxFilial("SRA") +"' AND "+ cTabela2+"."+cJoinFil2+" = '"+ FWxFilial(cTabela1,FWxFilial(cTabela2)) +"'"+") "+cEmbedded
		EndIf	
	Endif

Return (cFiltJoin)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ fValidaSX3 ≥ Autor ≥ Christiane Vieira     ≥ Data ≥25/10/2011≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Controle para a impress„o dos campos                         ≥±±
±±≥			 ≥                                                                ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ GPER106                                                      ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/  
Static Function fValidaSX3()
	Local aSaveArea := GetArea()	
	dbSelectArea("SX3")
	dbSetOrder(2)
	
	If MsSeek("RA_DTREC") 
		If Alltrim(SX3->X3_USADO) != 'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ' 
			lRaDtRec := .T.		
		Endif
	EndIf
	If MsSeek("RA_FECREI") 
		If Alltrim(SX3->X3_USADO) != 'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ' 
			lRaFeCrei := .T.		
		Endif
	EndIf
	If MsSeek("RA_SALDIA") 
		If Alltrim(SX3->X3_USADO) != 'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ' 
			lRaSalDia := .T.
		Endif
	EndIf
	If MsSeek("RA_SALINT") 
		If Alltrim(SX3->X3_USADO) != 'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ' 
			lRaSalInt := .T.
		Endif
	EndIf	
	dbSelectArea("SX3")
	dbSetOrder(1)
	RestArea(aSaveArea)	
Return (nil)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ObtCaMu		≥ Autor ≥  Alfredo Medrano	       ≥ Data ≥ 05/05/2015 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥Obtiene Mutual,Caja,AFP o Inst. Sal. seg˙n el parametro especificado.≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±± 
±±≥Parametro ≥ExpC1: 1 = AFP, 2 = Inst. Salud, 5 = Caja; 4 = Mutual                ≥±±
±±≥          ≥ExpC2: 1 = Cod AFP                                                   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥R106Imp                                                              ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function ObtCaMu(cVal,cAFP)

	Local		aArea 		:= getArea()
	Local		cAliasBus	:= criatrab( nil, .f. )
	Local 		cCOD		:= space(TAMSX3("RCJ_CCAF")[1])
	Local 		cDesc		:= space(TAMSX3("RCO_NOME")[1])
	Local 		cQuery		:= ""
	Default cVal:= ""
	Default cAFP:= ""

	DBSELECTAREA('RCJ')
	RCJ ->(DBSETORDER(1)) // RCJ_FILIAL+RCJ_CODIGO
	If !Empty(cAFP)
		cCOD:= cAFP
	Else
		If RCJ ->(dbSeek(xFilial('RCJ')+cProcesso))
			If cVal = '5'
				cCOD := RCJ->RCJ_CCAF
				
			ElseIf cVal = '4'
				cCOD := RCJ->RCJ_MUTUAL 
			EndIf
		EndIf
	EndIf 
	cQuery := " SELECT RCO_NOME FROM " + RetSqlName("RCO") + " RCO"
	cQuery += " WHERE RCO_ATIVID = '" + cVal + "' AND RCO_CODIGO = '" + cCOD + "'"
	cQuery := ChangeQuery(cQuery)   	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasBus,.T.,.T.)
	(cAliasBus)->(dbgotop())//primer registro de tabla
	If !Empty((cAliasBus)->RCO_NOME)
		If cVal $ '5|4'
			cDesc := cCOD  + space(3) + (cAliasBus)->RCO_NOME 
		Else
			cDesc := (cAliasBus)->RCO_NOME 
		EndIf
	EndIf
	(cAliasBus)->( dbCloseArea()) 
	RCJ->(dbCloseArea())

Return cDesc
