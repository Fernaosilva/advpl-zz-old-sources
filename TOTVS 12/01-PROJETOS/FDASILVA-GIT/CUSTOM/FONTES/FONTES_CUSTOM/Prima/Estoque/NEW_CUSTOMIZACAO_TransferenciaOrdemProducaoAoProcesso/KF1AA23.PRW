#INCLUDE "RWMAKE.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"
 
/** ------------------------------------------------------------------------------------------
{Protheus.doc} KF1AA23


@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  P01A
@Uso: KF1AA23

------------------------------------------------------------------------------------------ **/
User Function KF1AA23()

Local nRet
Private cTmpMA10Top_TMPP01ROTA												:=	""



Return(NIL)
         


         
         




	
















//-------------------------------------------------------------------
/*/{Protheus.doc} 
WorkProcess - Retorna a estrutura da tabela temporaria utilizadas pelos processos
          
@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  P01A
@Uso: 
/*/
//-------------------------------------------------------------------

User Function KF1AA23A()

Local aArea															:= GetArea()
Local aCampos 												:= {}
Local cAlias  												:= ""
Local aDicionario									:= {}

/*
TAMSX3("D4_OP")[3]                       		       , ;      // [04]  C   Tipo do campo 
TAMSX3("D4_OP")[1]                                , ;      // [05]  N   Tamanho do campo 
TAMSX3("D4_OP")[2]                                , ;      // [06]  N   Decimal do campo 
*/

// Carrega a estrutura padrão de apoio aos processos
//																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																	
// 											      01-[M03]-cIdField				,02[M04]-cTipo	                      ,03[M05]N-nTamanho	                   ,04[M06]N-nDecimal	                  		,05-Picture Campo				         ,06-Folder       ,07-Grupo       ,08-RESERVADO				,09-RESERVADO						,10-RESERVADO				,11-RESERVADO			,12-Descrição Curta														,13-Descrição Longa
 AADD(aDicionario,  {"A1B0VERSAO" 	 					,"C"																																	,012																																		,000																																			,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "A1B0VERSAO"                   , "A1B0VERSAO"									})	
 AADD(aDicionario,  {"A1B0EMPRES" 	 					,"C"																																	,002																																		,000																																			,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "A1B0EMPRES"                   ,	"A1B0EMPRES"									})	
AADD(aDicionario,  {"A1B0FILIAL" 	 						,"C"																																	,002																																		,000																																			,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "A1B0FILIAL"                   ,	"A1B0FILIAL"									})	
AADD(aDicionario,  {"A1B0A2TIPO" 	 						,"C"																																	,017																																		,000																																			,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "A1B0A2TIPO"                   ,	"A1B0A2TIPO"									})	
 AADD(aDicionario,  {"A1B0PROCOD" 	 					,"C"																																	,020																																		,000																																			,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "Processo ID Master"											, "Processo ID Master"									})	
 AADD(aDicionario,  {"A1B0PREFIX" 	 					,"C"																																	,010																																		,000																																			,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "Processo ID Operação"									, "Processo ID Operação"									})	
 AADD(aDicionario,  {"A1B0PRODES" 	 					,"C"																																	,100																																		,000																																			,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "Processo Descrição"											, "Processo Descrição"									})	
 AADD(aDicionario,  {"A1B0REGRAM" 	 					,"C"																																	,020																																		,000																																			,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "A1B0REGRAM"                   ,	"A1B0REGRAM"									})	
 AADD(aDicionario,  {"A1B0VIRT1" 	 						,"C"																																	,100																																		,000																																			,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "A1B0VIRT1"                    ,	"A1B0VIRT1"									})	
 AADD(aDicionario,  {"A1B0VIRT2" 	 						,"C"																																	,100																																		,000																																			,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "A1B0VIRT2"                    ,	"A1B0VIRT2"									})	
 AADD(aDicionario,  {"OPARMORIG" 	 						,TAMSX3("B1_LOCPAD")[3]														,TAMSX3("B1_LOCPAD")[1]															,TAMSX3("B1_LOCPAD")[2]																,PesqPict("SB1","B1_LOCPAD") 	,"FOLDER010"					,"GrupoA1"						,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "Armazem Origem"															, "Armazem Origem"											})	
 AADD(aDicionario,  {"OPARMDEST" 	 						,TAMSX3("B1_LOCPAD")[3]														,TAMSX3("B1_LOCPAD")[1]															,TAMSX3("B1_LOCPAD")[2]																,PesqPict("SB1","B1_LOCPAD") 	,"FOLDER010"					,"GrupoA1"						,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "Armazem Destino"														, "Armazem Destino"										})	
 AADD(aDicionario,  {"TIPOTRF" 	 								,"C"																																	,002																																		,000																																			,"@!" 																								,"FOLDER010"					,"GrupoB1"						,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "Tipo Transf.Ordem Prod."      , "Tipo Transf.Ordem Produçao"										})	
 AADD(aDicionario,  {"OPNIVEL" 	 								,"C"																																	,001																																		,000																																			,"@!" 																								,"FOLDER010"					,"GrupoB1"						,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "OP Nivel"                     , "OP Nivel"									})	
 AADD(aDicionario,  {"OPITEM" 	 									,"C"																																	,002																																		,000																																			,"@!" 																								,"FOLDER010"					,"GrupoB1"						,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "OP Item"                      , "OP Item"										})	
 AADD(aDicionario,  {"OPNUMERO" 	 							,TAMSX3("D4_OP")[3]																		,TAMSX3("D4_OP")[1]																			,TAMSX3("D4_OP")[2]																				,PesqPict("SD4","D4_OP") 					,"FOLDER010"					,"GrupoB1"						,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "OP Codigo"                    , "OP Codigo"									})	
 AADD(aDicionario,  {"OPPRODUTO"  							,TAMSX3("C2_PRODUTO")[3]													,TAMSX3("C2_PRODUTO")[1]														,TAMSX3("C2_PRODUTO")[2]															,PesqPict("SC2","C2_PRODUTO") ,"FOLDER010"					,"GrupoB1"						,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "OP Produto"                   , "OP Produto"									})	
 AADD(aDicionario,  {"OPPRONOME"  							,"C"																																	,040																																		,000																																			,"@!" 																								,"FOLDER010"					,"GrupoB1"						,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "Produto Descrição"            , "Produto Descrição"		})	
 AADD(aDicionario,  {"OPQTDEORI"  							,TAMSX3("C2_QUANT")[3]															,TAMSX3("C2_QUANT")[1]																,TAMSX3("C2_QUANT")[2]																	,PesqPict("SC2","C2_QUANT") 		,"FOLDER010"					,"GrupoB1"						,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "Quantidade Original"          , "Quantidade Original"									})	
 AADD(aDicionario,  {"OPSALDO"  									,TAMSX3("C2_QUANT")[3]															,TAMSX3("C2_QUANT")[1]																,TAMSX3("C2_QUANT")[2]																	,PesqPict("SC2","C2_QUANT") 		,"FOLDER010"					,"GrupoB1"						,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "OP Saldo"                     , "OP Saldo"										})	
 AADD(aDicionario,  {"OPQUANT"  									,TAMSX3("C2_QUANT")[3]															,TAMSX3("C2_QUANT")[1]																,TAMSX3("C2_QUANT")[2]																	,PesqPict("SC2","C2_QUANT") 		,"FOLDER010"					,"GrupoB1"						,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "OP Qtd"                       , "OP Qtd"									})	
 AADD(aDicionario,  {"OPQTLOTE1" 								,"C"																																	,001																																		,000																																			,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "OPQTLOTE1"                    , "OPQTLOTE1"									})	
  AADD(aDicionario,  {"OPB1_COD" 	 							,TAMSX3("B1_COD")[3]																	,TAMSX3("B1_COD")[1]																		,TAMSX3("B1_COD")[2]																			,PesqPict("SB1","B1_COD") 				,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "Codigo Material"														, "Codigo Material"									})	
 AADD(aDicionario,  {"OPB1_DESC"  							,"C"																																	,040																																		,000																																			,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "Descrição Material"											, "Descrição Material"									})	
 AADD(aDicionario,  {"SB2QUANT"  								,TAMSX3("B2_QATU")[3]																,TAMSX3("B2_QATU")[1]																	,TAMSX3("B2_QATU")[2]																		,PesqPict("SB2","B2_QATU") 			,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "Saldo Atual"																		, "Saldo Atual"									})	
 AADD(aDicionario,  {"SLDZEROYN" 								,"C"																																	,001																																		,000																																			,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "Exibe Saldo Zerado"											, "Exibe Saldo Zerado"									})	
  AADD(aDicionario,  {"D4_STAT01" 								,"C"																																	,001																																		,000																																			,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "D4_STAT01"                    , "D4_STAT01"									})	
 AADD(aDicionario,  {"B1_TIPO"  									,TAMSX3("B1_TIPO")[3]																,TAMSX3("B1_TIPO")[1]																	,TAMSX3("B1_TIPO")[2]																		,PesqPict("SBC","B1_TIPO") 			,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "B1_TIPO"                      , "B1_TIPO"									})	
 AADD(aDicionario,  {"B1_GRUPO"  								,TAMSX3("B1_GRUPO")[3]															,TAMSX3("B1_GRUPO")[1]																,TAMSX3("B1_GRUPO")[2]																	,PesqPict("SBC","B1_GRUPO") 		,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				, "B1_GRUPO"                     , "B1_GRUPO"									})	



Return(aDicionario)










//-------------------------------------------------------------------
/*/{Protheus.doc} 
WorkProcess - Gera tabela temporaria de apoio aos processos
          
@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  P01A
@Uso: 
/*/
//-------------------------------------------------------------------

User Function KF1AA23B()

Local aArea																									:= GetArea()
Local aAmb010OnLineDicionarioApoio		:= {}
Local aCampos 							:= {}
Local cAlias  							:= ""
Local cAliasArq 					:= GetNextAlias()	    // Gera alias para a tabela temporÃ¡ria
Local aRetorno							:= {}
Local aPRIMA12ROT  		:= {}
Local cPRIMA12ROT 			:= "PRIMA12ROT" + cEmpAnt		// "PRIMA12ROT_Rota" -  Rotas e Regras de Movimentos de Materiais


Public aTMPP01ROTA			:= {}
Public cTMPP01ROTA			:= "TMPP01ROTA"


// Carrega a estrutura padrão de apoio aos processos
aAmb010OnLineDicionarioApoio							:= u_KF1AA23A()

cNomeArq:=CriaTrab(Nil,.F.)

For Lk1Next := 1 To Len(aAmb010OnLineDicionarioApoio)
				//             01-Nome do Campo                										,02-Tipo Campo                    									,03-Tamanho campo         				    									,04-Decimais Campo
				AADD(aTMPP01ROTA, {aAmb010OnLineDicionarioApoio[Lk1Next][01] ,aAmb010OnLineDicionarioApoio[Lk1Next][02] ,aAmb010OnLineDicionarioApoio[Lk1Next][03]	,aAmb010OnLineDicionarioApoio[Lk1Next][04] })	
Next Lk1Next

//----------------------------------------------------------------+
// Cria Arquivo Temporario no Banco de Dados                                      +
//----------------------------------------------------------------+

// Cria tabela temporaria
TMPP01ROTA    := CriaTrab( aTMPP01ROTA, .T. )
dbUseArea(.T.,,TMPP01ROTA,"TMPP01ROTA",.T.,.F.)
dbSelectArea("TMPP01ROTA")
cKey   := "A1B0VERSAO+A1B0PROCOD+A1B0PREFIX"	 // cKey   := "A1B0PROCOD"	 // Original cKey   := "A1B0EMPRES+A1B0FILIAL+A1B0PROCOD"	
cCond  := ""
cIndex := CriaTrab(NIL,.F.)
IndRegua( "TMPP01ROTA" ,cIndex ,cKey ,,cCond ,"Indexando Arq.Temporario")

RestArea( aArea )
Return Nil








/** ------------------------------------------------------------------------------------------
{Protheus.doc} 
WorkProcess  - KQA1B104_SB2TMP_Estrutura
WorkProcess  - Prepara Ambiente
Gera arquivo temporario SB2TMP
          
@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  P01A
@Uso: KQA1P100

------------------------------------------------------------------------------------------ **/
User Function KF1AA23C(cPar01)

// ANTIGO  KQA1B104(cPar01)

Local aDbf   := {}    
Local aCampos := {}    

aDbf   := {}    
aDbf	:=  KF1AB020("SB2")

// Adiciona campos semelhantes para  almox destino
// Ocorrencia do erro. Quando o material tem controle de Lote e o mesmo participa varias vezes na estrutura, seu saldo nesta tabela
// vai sendo diminuido, ocorre que na segunda ocorrencia do material a rotina que valida se o saldo do material esta igual ao saldo em lote ira 
// apresentar erro pelo fato de parte do saldo foi diminuido para atender a primeira ocorrencia do material, sendo então o material enviado para critica
// no nivel da ordem de produção onde o mesmo ocorre.
// A solução é criar um campo do SALDO JA ALOCADO que seria de uso exclusivo da rotina que compara o saldo SB2TMP->B2_QATU com saldo em lote, desta forna
// a rotina seria modificada para SB2TMP->B2_QATU + SALDO JA ALOCADO
// Implementa tratamento quando produto tem controle por lote e o mesmo material é utilizado varias vezes na estrutura
// O MESMO TRATAMENTO DEVE SR FEITO PARA TABELA SBF-SALDO POR LOCALIZAÇÃO

Do Case
Case cPar01 = "CRIA_ESTRUT"
     AADD(aDbf, {"SLDALOCORI"	,TAMSX3("B2_QATU")[3],TAMSX3("B2_QATU")[1],TAMSX3("B2_QATU")[2]})  // Saldo Origem ja Alocado. Repetição Componente Ira informar quanto da quantidade deste material ja foi alocado em outro nivel da ordem de produção, seu uso é apenas na rotina de comparação do saldo restante com o saldo em lote
     AADD(aDbf, {"SLDALOCDES"	,TAMSX3("B2_QATU")[3],TAMSX3("B2_QATU")[1],TAMSX3("B2_QATU")[2]})  // Saldo Destino  ja Alocado. Repetição Componente Ira informar quanto da quantidade deste material ja foi alocado em outro nivel da ordem de produção, seu uso é apenas na rotina de comparação do saldo restante com o saldo em lote
     AADD(aDbf, {"B8_EMPENHO"	,TAMSX3("B8_EMPENHO")[3],TAMSX3("B8_EMPENHO")[1],TAMSX3("B8_EMPENHO")[2]})    
     AADD(aDbf, {"BF_QUANT"			,TAMSX3("BF_QUANT")[3],TAMSX3("BF_QUANT")[1],TAMSX3("BF_QUANT")[2]})    
     AADD(aDbf, {"BF_EMPENHO"	,TAMSX3("BF_EMPENHO")[3],TAMSX3("BF_EMPENHO")[1],TAMSX3("BF_EMPENHO")[2]})    
     AADD(aDbf, {"B1_DESC"				,TAMSX3("B1_DESC")[3],TAMSX3("B1_DESC")[1],TAMSX3("B1_DESC")[2]})    
     AADD(aDbf, {"B1_RASTRO"		,TAMSX3("B1_RASTRO")[3],TAMSX3("B1_RASTRO")[1],TAMSX3("B1_RASTRO")[2]})    
     AADD(aDbf, {"B1_LOCALIZ"	,TAMSX3("B1_LOCALIZ")[3],TAMSX3("B1_LOCALIZ")[1],TAMSX3("B1_LOCALIZ")[2]})    
     AADD(aDbf, {"B1_TIPO"				,TAMSX3("B1_TIPO")[3],TAMSX3("B1_TIPO")[1],TAMSX3("B1_TIPO")[2]})    
     AADD(aDbf, {"B1_GRUPO"			,TAMSX3("B1_GRUPO")[3],TAMSX3("B1_GRUPO")[1],TAMSX3("B1_GRUPO")[2]})    
     AADD(aDbf, {"B1_UM"						,TAMSX3("B1_UM")[3],TAMSX3("B1_UM")[1],TAMSX3("B1_UM")[2]})    
     AADD(aDbf, {"B8_SALDO"			,TAMSX3("B8_SALDO")[3],TAMSX3("B8_SALDO")[1],TAMSX3("B8_SALDO")[2]})    
     AADD(aDbf, {"DB2QATU"				,TAMSX3("B2_QATU")[3],TAMSX3("B2_QATU")[1],TAMSX3("B2_QATU")[2]})    
     AADD(aDbf, {"DB2RESERVA"	,TAMSX3("B2_QATU")[3],TAMSX3("B2_QATU")[1],TAMSX3("B2_QATU")[2]})    
     AADD(aDbf, {"DB2LOCAL"			,TAMSX3("B2_LOCAL")[3],TAMSX3("B2_LOCAL")[1],TAMSX3("B2_LOCAL")[2]})       
     AADD(aDbf, {"DB2CM1"					,TAMSX3("B2_CM1")[3],TAMSX3("B2_CM1")[1],TAMSX3("B2_CM1")[2]})       
     AADD(aDbf, {"DB2SALPEDI"	,TAMSX3("B2_SALPEDI")[3],TAMSX3("B2_SALPEDI")[1],TAMSX3("B2_SALPEDI")[2]})       
     AADD(aDbf, {"DB2QEMP"				,TAMSX3("B2_QEMP")[3],TAMSX3("B2_QEMP")[1],TAMSX3("B2_QEMP")[2]})       
     AADD(aDbf, {"DB8SALDO"			,TAMSX3("B8_SALDO")[3],TAMSX3("B8_SALDO")[1],TAMSX3("B8_SALDO")[2]})       
     AADD(aDbf, {"DB8EMPENHO"	,TAMSX3("B8_EMPENHO")[3],TAMSX3("B8_EMPENHO")[1],TAMSX3("B8_EMPENHO")[2]})       
     AADD(aDbf, {"DBFQUANT"			,TAMSX3("BF_QUANT")[3],TAMSX3("BF_QUANT")[1],TAMSX3("BF_QUANT")[2]})       
     AADD(aDbf, {"DBFEMPENHO"	,TAMSX3("BF_EMPENHO")[3],TAMSX3("BF_EMPENHO")[1],TAMSX3("BF_EMPENHO")[2]})       
     AADD(aDbf, {"TIPODESC","C",20,00})       
     AADD(aDbf, {"GRUPOESC","C",20,00})       
     AADD(aDbf, {"ARMORIPROC"	,TAMSX3("B1_RASTRO")[3],TAMSX3("B1_RASTRO")[1],TAMSX3("B1_RASTRO")[2]}) // Armazem Origem Contera informacao se o registro com iforma;'oes do armazem ja foi processado
     AADD(aDbf, {"ARMDESPROC"	,TAMSX3("B1_RASTRO")[3],TAMSX3("B1_RASTRO")[1],TAMSX3("B1_RASTRO")[2]}) // Armazem Destino Contera informacao se o registro com iforma;'oes do armazem ja foi processado
     AADD(aDbf, {"D4_COD"					,TAMSX3("D4_COD")[3],TAMSX3("D4_COD")[1],TAMSX3("D4_COD")[2]})       
     AADD(aDbf, {"D4_LOCAL"			,TAMSX3("D4_COD")[3],TAMSX3("D4_COD")[1],TAMSX3("D4_COD")[2]})       
     AADD(aDbf, {"D4_OP"						,TAMSX3("D4_OP")[3],TAMSX3("D4_OP")[1],TAMSX3("D4_OP")[2]})       
     AADD(aDbf, {"D4_DATA"				,TAMSX3("D4_DATA")[3],TAMSX3("D4_DATA")[1],TAMSX3("D4_DATA")[2]})       
     AADD(aDbf, {"D4_SITUACA"	,TAMSX3("D4_SITUACA")[3],TAMSX3("D4_SITUACA")[1],TAMSX3("D4_SITUACA")[2]})       
     AADD(aDbf, {"D4_QTDEORI"	,TAMSX3("D4_QTDEORI")[3],TAMSX3("D4_QTDEORI")[1],TAMSX3("D4_QTDEORI")[2]})       
     AADD(aDbf, {"D4_QUANT"			,TAMSX3("D4_QUANT")[3],TAMSX3("D4_QUANT")[1],TAMSX3("D4_QUANT")[2]})       
     AADD(aDbf, {"D4_PRIMA01"	,TAMSX3("D4_PRIMA01")[3],TAMSX3("D4_PRIMA01")[1],TAMSX3("D4_PRIMA01")[2]})       
     AADD(aDbf, {"D4_TRT"					,TAMSX3("D4_TRT")[3],TAMSX3("D4_TRT")[1],TAMSX3("D4_TRT")[2]})       
     AADD(aDbf, {"D4_LOTECTL"	,TAMSX3("D4_LOTECTL")[3],TAMSX3("D4_LOTECTL")[1],TAMSX3("D4_LOTECTL")[2]})       
     AADD(aDbf, {"D4_OPORIG"		,TAMSX3("D4_OPORIG")[3],TAMSX3("D4_OPORIG")[1],TAMSX3("D4_OPORIG")[2]})       
     AADD(aDbf, {"D4_NUMLOTE"	,TAMSX3("D4_NUMLOTE")[3],TAMSX3("D4_NUMLOTE")[1],TAMSX3("D4_NUMLOTE")[2]})       
     AADD(aDbf, {"D4_DTVALID"	,TAMSX3("D4_DTVALID")[3],TAMSX3("D4_DTVALID")[1],TAMSX3("D4_DTVALID")[2]})       
     AADD(aDbf, {"D4_POTENCI"	,TAMSX3("D4_POTENCI")[3],TAMSX3("D4_POTENCI")[1],TAMSX3("D4_POTENCI")[2]})       
     AADD(aDbf, {"D4_SLDEMP "	,TAMSX3("D4_SLDEMP")[3],TAMSX3("D4_SLDEMP")[1],TAMSX3("D4_SLDEMP")[2]})       
     AADD(aDbf, {"D4_EMPROC "	,TAMSX3("D4_EMPROC")[3],TAMSX3("D4_EMPROC")[1],TAMSX3("D4_EMPROC")[2]})       
     AADD(aDbf, {"D4_PRIMA02"	,TAMSX3("D4_PRIMA02")[3],TAMSX3("D4_PRIMA02")[1],TAMSX3("D4_PRIMA02")[2]})       
     AADD(aDbf, {"MATCUSTO" 			  ,"C"						,001								,00			})	   //  Informa se o codigo do material é custo
     AADD(aDbf, {"B1_CUSTD"			,TAMSX3("B1_CUSTD")[3],TAMSX3("B1_CUSTD")[1],TAMSX3("B1_CUSTD")[2]})       

   AADD(aDbf, {"SA1RECNO"       ,"N" ,12 ,0})   //   SA1- Numero do Registro   
   AADD(aDbf, {"SA2RECNO"       ,"N" ,12 ,0})   //   SA2- Numero do Registro   
   AADD(aDbf, {"SB1RECNO"       ,"N" ,12 ,0})   //   SB1- Numero do Registro
   AADD(aDbf, {"SB2RECNOOR"     ,"N" ,12 ,0})   //   SB2- Numero do Registro Armazem Origem
   AADD(aDbf, {"SB2RECNODE"     ,"N" ,12 ,0})   //   SB2- Numero do Registro Armazem destino
   AADD(aDbf, {"SB8RECNOOR"     ,"N" ,12 ,0})   //   SB8- Numero do Registro Armazem Origem
   AADD(aDbf, {"SB8RECNODE"     ,"N" ,12 ,0})   //   SB8- Numero do Registro Armazem destino
   AADD(aDbf, {"SBFRECNOOR"     ,"N" ,12 ,0})   //   SBF- Numero do Registro Armazem Origem
   AADD(aDbf, {"SBFRECNODE"     ,"N" ,12 ,0})   //   SBF- Numero do Registro Armazem destino
   AADD(aDbf, {"SBCRECNO"       ,"N" ,12 ,0})   //   SBC- Numero do Registro
   AADD(aDbf, {"SD4RECNO"       ,"N" ,12 ,0})   //   SD4- Numero do Registro
   AADD(aDbf, {"SC1RECNO"       ,"N" ,12 ,0})   //   SC1- Numero do Registro   
   AADD(aDbf, {"SC2RECNO"       ,"N" ,12 ,0})   //   SC2- Numero do Registro   
   AADD(aDbf, {"SC7RECNO"       ,"N" ,12 ,0})   //   SC7- Numero do Registro   
   AADD(aDbf, {"MRG_A00199"        ,"C" ,10 ,0})   //   Endereço Alternativo para clientes que não utilizam controle localização Protheus

   AADD(aDbf, {"P70SB2RECO","N",10,0})	// SB2-RECNO ORIGEM
   AADD(aDbf, {"P71SB2RECD","N",10,0})	// SB2-RECNO DESTINO   
   AADD(aDbf, {"P72SB2RECO","N",10,0})	// SD4-RECNO ORIGEM
   AADD(aDbf, {"P73SB2RECD","N",10,0})	// SD4-RECNO DESTINO   
   AADD(aDbf, {"P74SB8RECO","N",10,0})	// SB8-RECNO ORIGEM
   AADD(aDbf, {"P75SB8RECD","N",10,0})	// SB8-RECNO DESTINO   
   AADD(aDbf, {"P76SBFRECO","N",10,0})	// SBF-RECNO ORIGEM
   AADD(aDbf, {"P77SBFRECD","N",10,0})	// SBF-RECNO DESTINO   

     SB2TMP    := CriaTrab( aDbf, .t. )
     dbUseArea(.T.,,SB2TMP,"SB2TMP",.F.,.F.)
     dbSelectArea("SB2TMP")
     cKey   := "B2_FILIAL+B2_COD+B2_LOCAL"
     cCond  := ""
     cIndex := CriaTrab(NIL,.F.)
     IndRegua( "SB2TMP" ,cIndex ,cKey ,,cCond ,"Indexando Arq.Temporario")

Case cPar01 = "CLOSE"
     dbSelectArea('SB2TMP')
     SB2TMP->(DBCLOSEAREA())
EndCase
Return NIL










/** ------------------------------------------------------------------------------------------
{Protheus.doc} KQA1B110
WorkProcess  - KQA1B110_SD4TMP_Estrutura
WorkProcess  - Prepara Ambiente
Gera arquivo temporario SD4TMP
          
@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  P01A
@Uso: KQA1P100

------------------------------------------------------------------------------------------ **/
User Function KF1AA23D(cPar01)


// ANTIGO KQA1B110(cPar01)

Local aDbf   := {}    
Local aCampos := {}    

Do Case
Case cPar01 = "CRIA_ESTRUT"
   // SD4 familia de arquivos
   // Ira gerar
   // SD4TMP que representa a query original ja filtrada
   aDbf   := {}    
   aDbf	:=  KF1AB020("SD4")
   AADD(aDbf, {"B1_DESC",TAMSX3("B1_DESC")[3],TAMSX3("B1_DESC")[1],TAMSX3("B1_DESC")[2]})    
   AADD(aDbf, {"B1_TIPO",TAMSX3("B1_TIPO")[3],TAMSX3("B1_TIPO")[1],TAMSX3("B1_TIPO")[2]})    
   AADD(aDbf, {"B1_GRUPO",TAMSX3("B1_GRUPO")[3],TAMSX3("B1_GRUPO")[1],TAMSX3("B1_GRUPO")[2]})    
   AADD(aDbf, {"TIPODESC","C",20,00})       
   AADD(aDbf, {"GRUPOESC","C",20,00})       
   AADD(aDbf, {"B1_UM",TAMSX3("B1_UM")[3],TAMSX3("B1_UM")[1],TAMSX3("B1_UM")[2]})    
   AADD(aDbf, {"B1_RASTRO",TAMSX3("B1_RASTRO")[3],TAMSX3("B1_RASTRO")[1],TAMSX3("B1_RASTRO")[2]})    
   AADD(aDbf, {"B1_LOCALIZ",TAMSX3("B1_LOCALIZ")[3],TAMSX3("B1_LOCALIZ")[1],TAMSX3("B1_LOCALIZ")[2]})    
   AADD(aDbf, {"C2_QUANT",TAMSX3("C2_QUANT")[3],TAMSX3("C2_QUANT")[1],TAMSX3("C2_QUANT")[2]})       
			AADD(aDbf, {"C2_QUJE",TAMSX3("C2_QUJE")[3],TAMSX3("C2_QUJE")[1],TAMSX3("C2_QUJE")[2]})          
   AADD(aDbf, {"C2_QTDAPRO",TAMSX3("C2_QUANT")[3],TAMSX3("C2_QUANT")[1],TAMSX3("C2_QUANT")[2]})    // Saldo da Ordem de prdução a Produzir
   AADD(aDbf, {"MATCUSTO" 			  ,"C"						,001								,00			})	   //  Informa se o codigo do material ? custo

   AADD(aDbf, {"SA1RECNO"       ,"N" ,12 ,0})   //   SA1- Numero do Registro   
   AADD(aDbf, {"SA2RECNO"       ,"N" ,12 ,0})   //   SA2- Numero do Registro   
   AADD(aDbf, {"SB1RECNO"       ,"N" ,12 ,0})   //   SB1- Numero do Registro
   AADD(aDbf, {"SB2RECNOOR"     ,"N" ,12 ,0})   //   SB2- Numero do Registro Armazem Origem
   AADD(aDbf, {"SB2RECNODE"     ,"N" ,12 ,0})   //   SB2- Numero do Registro Armazem destino
   AADD(aDbf, {"SB8RECNOOR"     ,"N" ,12 ,0})   //   SB8- Numero do Registro Armazem Origem
   AADD(aDbf, {"SB8RECNODE"     ,"N" ,12 ,0})   //   SB8- Numero do Registro Armazem destino
   AADD(aDbf, {"SBFRECNOOR"     ,"N" ,12 ,0})   //   SBF- Numero do Registro Armazem Origem
   AADD(aDbf, {"SBFRECNODE"     ,"N" ,12 ,0})   //   SBF- Numero do Registro Armazem destino
   AADD(aDbf, {"SBCRECNO"       ,"N" ,12 ,0})   //   SBC- Numero do Registro
   AADD(aDbf, {"SD4RECNO"       ,"N" ,12 ,0})   //   SD4- Numero do Registro
   AADD(aDbf, {"SC1RECNO"       ,"N" ,12 ,0})   //   SC1- Numero do Registro   
   AADD(aDbf, {"SC2RECNO"       ,"N" ,12 ,0})   //   SC2- Numero do Registro   
   AADD(aDbf, {"SC7RECNO"       ,"N" ,12 ,0})   //   SC7- Numero do Registro   
   AADD(aDbf, {"MRG_A00199"        ,"C" ,10 ,0})   //   Endere?o Alternativo para clientes que n?o utilizam controle localiza??o Protheus

   AADD(aDbf, {"P70SB2RECO","N",10,0})	// SB2-RECNO ORIGEM
   AADD(aDbf, {"P71SB2RECD","N",10,0})	// SB2-RECNO DESTINO   
   AADD(aDbf, {"P72SB2RECO","N",10,0})	// SD4-RECNO ORIGEM
   AADD(aDbf, {"P73SB2RECD","N",10,0})	// SD4-RECNO DESTINO   

   AADD(aDbf, {"P74SB8RECO","N",10,0})	// SB8-RECNO ORIGEM
   AADD(aDbf, {"P75SB8RECD","N",10,0})	// SB8-RECNO DESTINO   
   AADD(aDbf, {"P76SBFRECO","N",10,0})	// SBF-RECNO ORIGEM
   AADD(aDbf, {"P77SBFRECD","N",10,0})	// SBF-RECNO DESTINO   

   SD4TMP    := CriaTrab( aDbf, .t. )
   dbUseArea(.T.,,SD4TMP,"SD4TMP",.F.,.F.)
   dbSelectArea("SD4TMP")
   cKey   := "D4_FILIAL + D4_OP + D4_COD + D4_TRT"
   cCond  := ""
   cIndex := CriaTrab(NIL,.F.)
   IndRegua( "SD4TMP" ,cIndex ,cKey ,,cCond ,"Indexando Arq.Temporario")

Case cPar01 = "CLOSE"
     dbSelectArea('SD4TMP')
     SD4TMP->(DBCLOSEAREA())
EndCase
Return NIL










/** ------------------------------------------------------------------------------------------
{Protheus.doc} 
WorkProcess  - ARQTRF_Estrutura
WorkProcess  - Prepara Ambiente
Gera arquivo temporario ARQTRF
          
@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  P01A
@Uso: KQA1P100

------------------------------------------------------------------------------------------ **/
User Function KF1AA23E(cPar01)

// ANTIGO KQA1B112(cPar01)

Local aDbf   			:= {}    
Local aCampos 		:= {}    
Local nLko						:= 0

Do Case
Case cPar01 = "CRIA_ESTRUT"
   // Arquivo que contera componentes para transferencia
   // IRA TAMBEM GERAR O ARQUIVO ARQCRITTRF DE CRITICA QUE E A IMAGEM DO ARQTRF
			aCampos			:= U_KF1AA23H()
			For nLko		:= 1 To Len(aCampos)
							// 														      01-[M03]-cIdField				,02[M04]-cTipo	                      ,03[M05]N-nTamanho	                   ,04[M06]N-nDecimal	                  		,05-Picture Campo				         ,06-Folder       ,07-Grupo       ,08-RESERVADO				,09-RESERVADO						,10-RESERVADO				,11-RESERVADO			,12-Descrição Curta														,13-Descrição Longa
							// AADD(aDicionario,  {"MATCUSTO" 						 	  ,"C"																																	,001																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"		})	//  Informa se o codigo do material é custo   
							AADD(aDbf, {aCampos[nLko][01] 			,aCampos[nLko][02]					,aCampos[nLko][03]								,aCampos[nLko][04]			})	
			Next nLko
  
   ARQTRF    := CriaTrab( aDbf, .t. )
   dbUseArea(.T.,,ARQTRF,"ARQTRF",.F.,.F.)
   dbSelectArea("ARQTRF")
// original   cKey   := "P01ORDEMPR+P19D4TRT"
   cKey   := "A1B0VERSAO+A1B0PROCOD+A1B0PREFIX"    // Original    cKey   := "A1B0EMPRES+A1B0FILIAL+A1B0PROCOD"

   cCond  := ""
   cIndex := CriaTrab(NIL,.F.)
   IndRegua( "ARQTRF" ,cIndex ,cKey ,,cCond ,"Indexando Arq.Temporario")

   /** ------------------------------------------------------------------------------------------
   Contera informa??es dos campos que ser?o utilizados na transferncia/analise final
   Atualiza array com informa??es dos campos criados
   Este array sera utilizado nas rotinas de transferencia
   ------------------------------------------------------------------------------------------ **/
   aARQTRF                              := {} 
   For kt829 := 1 To Len(aDbf)
       AADD(aARQTRF, {aDbf[kt829][01],NIL})       
   Next kt829    
   /** ------------------------------------------------------------------------------------------
   Contera informa??es dos campos que ser?o utilizados na transferncia/analise final
   Atualiza array com informa??es dos campos criados
   ------------------------------------------------------------------------------------------ **/


Case cPar01 = "CLOSE"
     dbSelectArea('ARQTRF')
     ARQTRF->(DBCLOSEAREA())
EndCase
Return NIL









/** ------------------------------------------------------------------------------------------
{Protheus.doc} 
WorkProcess
Retorna estrutura da tabela temporaria ARQTRF

@param: cNomeCampo
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  P01A
@Uso: KF1AB022 
------------------------------------------------------------------------------------------ **/
User Function KF1AA23H()


Local aArea															:= GetArea()
Local aCampos 												:= {}
Local cAlias  												:= ""

/*
TAMSX3("D4_OP")[3]                       		       , ;      // [04]  C   Tipo do campo 
TAMSX3("D4_OP")[1]                                , ;      // [05]  N   Tamanho do campo 
TAMSX3("D4_OP")[2]                                , ;      // [06]  N   Decimal do campo 
*/

// Carrega a estrutura padrão de apoio aos processos


//																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																	
// 											  01-[M03]-cIdField				,02[M04]-cTipo	                      ,03[M05]N-nTamanho	                   ,04[M06]N-nDecimal	                  		,05-Picture Campo				         ,06-Folder       ,07-Grupo       ,08-RESERVADO				,09-RESERVADO						,10-RESERVADO				,11-RESERVADO			,12-Descrição Curta														,13-Descrição Longa
AADD(aCampos,  {"MATCUSTO" 						 	  ,"C"																																	,001																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2","A1B0VIRT2"			})	//  Informa se o codigo do material é custo   
AADD(aCampos,  {"A1B0VERSAO" 	 						,"C"																																	,012																																		,000																																			,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Versão"	,"Versão"		})	
AADD(aCampos,  {"A1B0EMPRES" 	 						,"C"																																	,002																																		,000																																			,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Empresa"																												,"Empresa"		})	
AADD(aCampos,  {"A1B0FILIAL" 	 						,"C"																																	,002																																		,000																																			,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Filial"																													,"Filial"		})	
AADD(aCampos,  {"A1B0A2TIPO" 	 						,"C"																																	,017																																		,000																																			,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0A2TIPO"																									,"A1B0A2TIPO"		})	
AADD(aCampos,  {"A1B0PROCOD" 	 						,"C"																																	,020																																		,000																																			,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0PROCOD"																									,"A1B0PROCOD"		})	
AADD(aCampos,  {"A1B0PREFIX" 	 						,"C"																																	,010																																		,000																																			,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0PREFIX"																									,"A1B0PREFIX"		})	
AADD(aCampos,  {"A1B0PRODES" 	 						,"C"																																	,100																																		,000																																			,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0PRODES"																									,"A1B0PRODES"		})	
AADD(aCampos,  {"A1B0REGRAM" 	 						,"C"																																	,020																																		,000																																			,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0REGRAM"																									,"A1B0REGRAM"		})	
AADD(aCampos,  {"A1B0VIRT1" 	 							,"C"																																	,100																																		,000																																			,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT1"																										,"A1B0VIRT1"		})	
AADD(aCampos,  {"A1B0VIRT2" 	 							,"C"																																	,100																																		,000																																			,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	
AADD(aCampos,  {"P00SERAPRO"  							,"C" 																																,050																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"SERA PROCESSADO"																				,"SERA PROCESSADO"	})// SERA PROCESSADO
AADD(aCampos,  {"P01ORDEMPR"  							,TAMSX3("D4_OP")[3]																		,TAMSX3("D4_OP")[1] 																		,TAMSX3("D4_OP")[2] 																			,PesqPict("SD4","D4_OP") 					,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Ordem Producao"																					,"Ordem Producao"	})   // P01ORDEMPRODUCAO-Ordem Producao
AADD(aCampos,  {"P02CODIGO"  								,TAMSX3("D4_COD")[3]																	,TAMSX3("D4_COD")[1] 																	,TAMSX3("D4_COD")[2] 																		,PesqPict("SD4","D4_COD") 				,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Codigo"																													,"Codigo"	})   // P02CODIGO-Codigo
AADD(aCampos,  {"P03DESCRIC"  							,TAMSX3("B1_DESC")[3]																,TAMSX3("B1_DESC")[1] 																,TAMSX3("B1_DESC")[2] 																	,PesqPict("SB1","B1_DESC") 			,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Descricao"																										,"Descricao"	})    // P03DESCRICAO-Descricao
AADD(aCampos,  {"P04UM"  												,TAMSX3("B1_UM")[3]																		,TAMSX3("B1_UM")[1] 																		,TAMSX3("B1_UM")[2] 																			,PesqPict("SB1","B1_UM") 					,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"UM"								,"UM"	})    // P04UM-UM
AADD(aCampos,  {"P05ARMO"  										,TAMSX3("B2_LOCAL")[3]															,TAMSX3("B2_LOCAL")[1] 															,TAMSX3("B2_LOCAL")[2] 																,PesqPict("SB2","B2_LOCAL") 		,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Armaz.Origem"								,"Armaz.Origem"	})    // P05ARMO-Origem
AADD(aCampos,  {"P06ARMD"  										,TAMSX3("B2_LOCAL")[3]															,TAMSX3("B2_LOCAL")[1] 															,TAMSX3("B2_LOCAL")[2] 																,PesqPict("SB2","B2_LOCAL") 		,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Armaz.Destino"								,"Armaz.Destino"	})   // P06ARMD-Destino
AADD(aCampos,  {"P21B1RASTR"  							,TAMSX3("B1_RASTRO")[3]														,TAMSX3("B1_RASTRO")[1] 														,TAMSX3("B1_RASTRO")[2] 															,PesqPict("SB1","B1_RASTRO") 	,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Rastreabilidade"								,"Rastreabilidade"	})   // P21B1RASTRO-Rastreabilidade
AADD(aCampos,  {"P22B1LOCAL"  							,TAMSX3("B1_LOCALIZ")[3]													,TAMSX3("B1_LOCALIZ")[1] 													,TAMSX3("B1_LOCALIZ")[2] 														,PesqPict("SB1","B1_LOCALIZ") ,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Enderecamento"								,"Enderecamento"	})   // P22B1LOCALIZ-Enderecamento
AADD(aCampos,  {"P12QTENVIA"  							,TAMSX3("B2_QATU")[3]																,TAMSX3("B2_QATU")[1] 																,TAMSX3("B2_QATU")[2] 																	,PesqPict("SB2","B2_QATU") 	  ,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"*QTD. A TRANSFERIR*"								,"*QTD. A TRANSFERIR*"	})   // P12QTENVIAR-  *QTD. A TRANSFERIR*
AADD(aCampos,  {"P11SALDOOR"  							,TAMSX3("B2_QATU")[3]																,TAMSX3("B2_QATU")[1] 																,TAMSX3("B2_QATU")[2] 																	,PesqPict("SB2","B2_QATU") 	  ,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Saldo Atual Origem"								,"Saldo Atual Origem"	})   // P11SALDOORIGESTOQUE-Saldo Atual Origem
AADD(aCampos,  {"P10QTDCALC"  							,TAMSX3("B2_QATU")[3]																,TAMSX3("B2_QATU")[1] 																,TAMSX3("B2_QATU")[2] 																	,PesqPict("SB2","B2_QATU") 	  ,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Qtd.Calculada"								,"Qtd.Calculada"	})   // P10QTDCALCULADA-Qtd.Calculada
AADD(aCampos,  {"P13FALTA"  									,TAMSX3("B2_QATU")[3]																,TAMSX3("B2_QATU")[1] 																,TAMSX3("B2_QATU")[2] 																	,PesqPict("SB2","B2_QATU") 	  ,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"FALTA SALDO"								,"FALTA SALDO"	})   // P13FALTA-FALTA
AADD(aCampos,  {"P09TRANSFE"  							,TAMSX3("B2_QATU")[3]																,TAMSX3("B2_QATU")[1] 																,TAMSX3("B2_QATU")[2] 																	,PesqPict("SB2","B2_QATU") 	  ,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Qtde.Em Processo"								,"Qtde.Em Processo"	})   // P09TRANSFERIDA-Qtde.Em Processo
AADD(aCampos,  {"P07QTDORIG"  							,TAMSX3("B2_QATU")[3]																,TAMSX3("B2_QATU")[1] 																,TAMSX3("B2_QATU")[2] 																	,PesqPict("SB2","B2_QATU") 	  ,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Qtd. Empenho"								,"Qtd. Empenho"	})   // P07QTDORIGINAL-Qtd.Origem
AADD(aCampos,  {"P64QTDABAS"  							,TAMSX3("B2_QATU")[3]																,TAMSX3("B2_QATU")[1] 																,TAMSX3("B2_QATU")[2] 																	,PesqPict("SB2","B2_QATU") 	  ,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Qtde.Abastecida"								,"Qtde.Abastecida"	})   // P64QTDABAS--D4_PRIMA03. QUANTIDADE JA ABASTECIDA
AADD(aCampos,  {"P65QTDPROD"  							,TAMSX3("B2_QATU")[3]																,TAMSX3("B2_QATU")[1] 																,TAMSX3("B2_QATU")[2] 																	,PesqPict("SB2","B2_QATU") 	  ,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Qtde.produzida/consumida"								,"Qtde.produzida/consumida"	})   // P65QTDPROD--QUANTIDADE produzida/consumida
AADD(aCampos,  {"P08SALDOAP"  							,TAMSX3("B2_QATU")[3]																,TAMSX3("B2_QATU")[1] 																,TAMSX3("B2_QATU")[2] 																	,PesqPict("SB2","B2_QATU") 	  ,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Sal. Empenho"								,"Sal. Empenho"	})   // P08SALDOAPRODUZIR-Qtd.a Produzir
AADD(aCampos,  {"P14SCPCSAL"  							,TAMSX3("B2_QATU")[3]																,TAMSX3("B2_QATU")[1] 																,TAMSX3("B2_QATU")[2] 																	,PesqPict("SB2","B2_QATU") 	  ,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Solic./Ped.Compr"								,"Solic./Ped.Compr"	})   // P14SCPCSALDO-Solic./Ped.Compr
AADD(aCampos,  {"P15CUSTOME"  							,TAMSX3("B2_CM1")[3]																	,TAMSX3("B2_CM1")[1] 																	,TAMSX3("B2_CM1")[2] 																		,PesqPict("SB2","B2_CM1") 				,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Custo Medio"								,"Custo Medio"	})   // P15CUSTOMEDIO-Custo Medio
AADD(aCampos,  {"P16SALDODE"  							,TAMSX3("B2_QATU")[3]																,TAMSX3("B2_QATU")[1] 																,TAMSX3("B2_QATU")[2] 																	,PesqPict("SB2","B2_QATU") 	  ,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Saldo Atual Destino"								,"Saldo Atual Destino"	})   // P16SALDODESTESTOQUE-Saldo Atual Destino
AADD(aCampos,  {"P17LOCORIG"									,"C"																																	,30																																			,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Localizacao Origem"								,"Localizacao Origem"	})   	// P17LOCORIGEMACAO-Localizacao Origem
AADD(aCampos,  {"P23TIPO"	  									,TAMSX3("B1_TIPO")[3]																,TAMSX3("B1_TIPO")[1] 																,TAMSX3("B1_TIPO")[2] 																	,PesqPict("SB1","B1_TIPO") 			,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Tipo Material"								,"Tipo Material"	})   // P23TIPO-Tipo Material
AADD(aCampos,  {"P24NOMETIP"									,"C"																																	,20																																			,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Descricao Tipo"								,"Descricao Tipo"	})   // P24NOMETIPO-Descricao Tipo
AADD(aCampos,  {"P25GRUPO"  									,TAMSX3("B1_GRUPO")[3]															,TAMSX3("B1_GRUPO")[1] 															,TAMSX3("B1_GRUPO")[2] 																,PesqPict("SB1","B1_GRUPO") 		,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Grupo Material"								,"Grupo Material"	})   // P25GRUPO-Grupo Material
AADD(aCampos,  {"P26NOMEGRP"									,"C"																																	,020																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Descricao grupo"								,"Descricao grupo"	})   // P26NOMEGRP-Descricao grupo
AADD(aCampos,  {"P18ACAO"												,"C"																																	,100																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Descrição da Ação"								,"Descrição da Ação"	})   // P18ACAO-Descrição da Ação
AADD(aCampos,  {"P19D4TRT"  									,TAMSX3("D4_TRT")[3]																	,TAMSX3("D4_TRT")[1] 																	,TAMSX3("D4_TRT")[2] 																		,PesqPict("SD4","D4_TRT") 				,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Repeticao Componente"								,"Repeticao Componente"	})   // P19D4TRT-Repeticao Componente
AADD(aCampos,  {"P20ARMORG"  								,TAMSX3("B2_LOCAL")[3]															,TAMSX3("B2_LOCAL")[1] 															,TAMSX3("B2_LOCAL")[2] 																,PesqPict("SB2","B2_LOCAL") 		,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"ArmazemOrigem"								,"ArmazemOrigem"	})   // P20ARMORG-ArmazemOrigem
AADD(aCampos,  {"P27SQUEN"											,"N"																																	,005																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Sequencia do Registro"								,"Sequencia do Registro"	})   // P27SQUEN-Sequencia do Registro
AADD(aCampos,  {"P28CHAVE"											,"C"																																	,020																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Chave do Registro"								,"Chave do Registro"	})   // P28CHAVE-Chave do Registro - "IN" + StrZero(nContador,5) + STRZERO(nDate + nTime + RECNO() + XXP->XXP_TOTAL,10)
AADD(aCampos,  {"P29B8SALDO"  							,TAMSX3("B8_SALDO")[3]															,TAMSX3("B8_SALDO")[1] 															,TAMSX3("B8_SALDO")[2] 																,PesqPict("SB8","B8_SALDO") 		,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Qtd.Lote Origem"								,"Qtd.Lote Origem"	})   // P29B8SALDO-Qtd.Lote Origem
AADD(aCampos,  {"P30BFQUANT"  							,TAMSX3("BF_QUANT")[3]															,TAMSX3("BF_QUANT")[1] 															,TAMSX3("BF_QUANT")[2] 																,PesqPict("SBF","BF_QUANT") 		,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Qtd.Endereco Origem"								,"Qtd.Endereco Origem"	})   // P29B8SALDO-Qtd.Endereco Origem
AADD(aCampos,  {"P31DB8SALD"  							,TAMSX3("B8_SALDO")[3]															,TAMSX3("B8_SALDO")[1] 															,TAMSX3("B8_SALDO")[2] 																,PesqPict("SB8","B8_SALDO") 		,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Qtd.Lote destino"								,"Qtd.Lote destino"	})   // P29B8SALDO-Qtd.Lote destino
AADD(aCampos,  {"P32DBFQUAN"  							,TAMSX3("BF_QUANT")[3]															,TAMSX3("BF_QUANT")[1] 															,TAMSX3("BF_QUANT")[2] 																,PesqPict("SBF","BF_QUANT") 		,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Qtd.Endereco Destino"								,"Qtd.Endereco Destino"	})   // P29B8SALDO-Qtd.Endereco Destino
AADD(aCampos,  {"CRITICA01"										,"C"																																	,050																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	// Contera um flag para informar que o registro foi recusado e ira participar do processo de critica
AADD(aCampos,  {"P33DEL"													,"C"																																	,003																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	// P33DEL-Informa se o registro D_E_L_E_T_ para processamento de transferencia, contera DEL
AADD(aCampos,  {"P34SB2SLDE"									,"C"																																	,001																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	// (PAR_A00115)-DESTINO ARMAZEM  Transfere SB2-SALDO para processamento de transferencia, contera S/N
AADD(aCampos,  {"P35SB2EMPE"									,"C"																																	,001																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	// (PAR_A00116)-DESTINO ARMAZEM  Transfere SB2-EMPENHO para processamento de transferencia, contera S/N
AADD(aCampos,  {"P36SB8SLDE"									,"C"																																	,001																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	// (PAR_A00125)-DESTINO ARMAZEM  Transfere SB8-SALDO para processamento de transferencia, contera S/N
AADD(aCampos,  {"P37SB8EMPE"									,"C"																																	,001																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	// (PAR_A00126)-DESTINO ARMAZEM  Transfere SB8-EMPENHO para processamento de transferencia, contera S/N
AADD(aCampos,  {"P38SBFSLDE"									,"C"																																	,001																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	// (PAR_A00129)-DESTINO ARMAZEM  Transfere SBF-SALDO para processamento de transferencia, contera S/N
AADD(aCampos,  {"P39SBFEMPE"									,"C"																																	,001																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	// (PAR_A00130)-DESTINO ARMAZEM  Transfere SBF-EMPENHO para processamento de transferencia, contera S/N
AADD(aCampos,  {"P40TRFOK"											,"C"																																	,001																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	// Transferencia do registro foi bem sucedida, contera S/N
AADD(aCampos,  {"P41TRFERRO"									,"C"																																	,080																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	// Descricao do erro ocorrido na transferencia
AADD(aCampos,  {"P42EMPETRF"									,"C"																																	,001																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	// PAR_A00114" 			,{"T=" + "Baixar todo saldo empenhado do material","P=" + "Baixa proporcional ao saldo transferido do material"  }})
AADD(aCampos,  {"P43TMENTRA"									,"C"																																	,003																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	//  (PAR_A00121)-  PAR_A00121 	,;     // TM-Codigo do tipo de Movimento de Entrada
AADD(aCampos,  {"P44TMSAIDA"									,"C"																																	,003																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	//  (PAR_A00122)-  PAR_A00122 	,;    // TM-Codigo do tipo de Movimento de Saida
AADD(aCampos,  {"P45SD3ENTR"									,"C"																																	,001																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	//    PAR_A00118     		,;    // SD3-Gera Movimento Entrada S/N
AADD(aCampos,  {"P46SD3SAID"									,"C"																																	,001																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	//    PAR_A00117 				,;     // SD3-Gera Movimento Saida S/N
AADD(aCampos,  {"P47SD3PREF"									,"C"																																	,001																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	//    PAR_A00119		  		,;     // SD3-Movimentos-Rastreabilidade-Grava Prefixo da movimentacao na tabela S/N"
AADD(aCampos,  {"P48SD3FIEL"									,"C"																																	,010																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	//    PAR_A00120  			  ,;    // SD3-Movimentos-Rastreabilidade-Nome do campo contera Prefixo (Tamanho minimo 60 Caracter)
AADD(aCampos,  {"P49SB2SLDE"									,"C"																																	,001																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	// (PAR_A00112)-ORIGEM ARMAZEM  BAIXAR SB2-SALDO para processamento de transferencia, contera S/N
AADD(aCampos,  {"P50SB2EMPE"									,"C"																																	,001																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	// (PAR_A00113)-ORIGEM ARMAZEM  BAIXAR SB2-EMPENHO para processamento de transferencia, contera S/N
AADD(aCampos,  {"P51SB8SLDE"									,"C"																																	,001																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	// (PAR_A00123)-ORIGEM ARMAZEM  BAIXAR SB8-SALDO para processamento de transferencia, contera S/N
AADD(aCampos,  {"P52SB8EMPE"									,"C"																																	,001																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	// (PAR_A00124)-ORIGEM ARMAZEM  BAIXAR SB8-EMPENHO para processamento de transferencia, contera S/N
AADD(aCampos,  {"P53SBFSLDE"									,"C"																																	,001																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	// (PAR_A00127)-ORIGEM ARMAZEM  BAIXAR SBF-SALDO para processamento de transferencia, contera S/N
AADD(aCampos,  {"P54SBFEMPE"									,"C"																																	,001																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	// (PAR_A00128)-ORIGEM ARMAZEM  BAIXAR SBF-EMPENHO para processamento de transferencia, contera S/N
AADD(aCampos,  {"P55EMPTRAN"  							,TAMSX3("B2_QATU")[3]																,TAMSX3("B2_QATU")[1] 																,TAMSX3("B2_QATU")[2] 																	,PesqPict("SB2","B2_QATU") 			,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Empenho Enviado Processo"											,"Empenho Enviado Processo"	})	// Empenho Enviado ao Processo
AADD(aCampos,  {"P56QTDITEM"									,"C"																																	,004																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Item"																															,"Item"		})	// Quantidade de itens selecionados para processamento
AADD(aCampos,  {"PAR_A00104"									,"C"																																	,001																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Versão"																													,"A1B0VIRT2"																										,"A1B0VIRT2"		})	// Regras uso do Armazem Origem 1=Conforme Armazens Definidos  2=Usuario pode informar Armazens Origens
AADD(aCampos,  {"PAR_A00105"									,"C"																																	,001																																		,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Versão"																													,"A1B0VIRT2"																										,"A1B0VIRT2"		})	// Regras uso do Armazem Destino 1=Conforme Armazens Definidos  2=Usuario pode informar Armazens Destino
AADD(aCampos,  {"P59B2QEMP"  								,TAMSX3("B2_QEMP")[3]																,TAMSX3("B2_QEMP")[1] 																,TAMSX3("B2_QEMP")[2] 																	,PesqPict("SB2","B2_QEMP") 			,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,GetSx3Cache("B2_QEMP","X3_TITULO")				,GetSx3Cache("B2_QEMP","X3_DESCRIC")	})// B2_QEMP Saldo Empenhado do material
AADD(aCampos,  {"P60SLDREOR"  							,TAMSX3("B2_RESERVA")[3]													,TAMSX3("B2_RESERVA")[1] 													,TAMSX3("B2_RESERVA")[2] 														,PesqPict("SB2","B2_RESERVA") ,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Versão"																													,"Saldo Reservado Origem"													,"Saldo Reservado Origem"	})// B2_RESERVA Saldo RESERVADO NA ORIGEM do material
AADD(aCampos,  {"P61SLDREDE"  							,TAMSX3("B2_RESERVA")[3]													,TAMSX3("B2_RESERVA")[1] 													,TAMSX3("B2_RESERVA")[2] 														,PesqPict("SB2","B2_RESERVA") ,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Versão"																													,"Saldo Reservado Destino"												,"Saldo Reservado Destino"	})// B2_RESERVA Saldo RESERVADO NO DESTINO do material
AADD(aCampos,  {"P62B2DQNEG"									,"C"																																	,01																																			,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Versão"																													,"SB2-Destino Saldo Esta Negativo"								,"SB2-Destino Saldo Esta Negativo"	})   // P62B2DQNEG-SB2-Destino Saldo Esta Negativo
AADD(aCampos,  {"P63B2DCNEG"									,"C"																																	,01																																			,0																																					,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"Versão"																													,"SB2-Destino Custo Esta Negativo"								,"SB2-Destino Custo Esta Negativo"	})   // P63B2DCNEG-SB2-Destino Custo Esta Negativo
AADD(aCampos,  {"D3_DOC"  											,TAMSX3("D3_DOC")[3]																	,TAMSX3("D3_DOC")[1] 																	,TAMSX3("D3_DOC")[2] 																		,PesqPict("SD3","D3_DOC") 				,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,GetSx3Cache("D3_DOC","X3_TITULO")					,GetSx3Cache("D3_DOC","X3_DESCRIC")	})
AADD(aCampos,  {"D3_EMISSAO"  							,TAMSX3("D3_EMISSAO")[3]													,TAMSX3("D3_EMISSAO")[1] 													,TAMSX3("D3_EMISSAO")[2] 														,PesqPict("SD3","D3_EMISSAO") ,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,GetSx3Cache("D3_EMISSAO","X3_TITULO")					,GetSx3Cache("D3_EMISSAO","X3_DESCRIC")	})
AADD(aCampos,  {"D3_USUARIO"  							,TAMSX3("D3_USUARIO")[3]													,TAMSX3("D3_USUARIO")[1] 													,TAMSX3("D3_USUARIO")[2] 														,PesqPict("SD3","D3_USUARIO") ,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,GetSx3Cache("D3_USUARIO","X3_TITULO")					,GetSx3Cache("D3_USUARIO","X3_DESCRIC")	})
AADD(aCampos,  {"D3_CUSTO1"  								,TAMSX3("D3_CUSTO1")[3]														,TAMSX3("D3_CUSTO1")[1] 														,TAMSX3("D3_CUSTO1")[2] 															,PesqPict("SD3","D3_CUSTO1") 	,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,GetSx3Cache("D3_CUSTO1","X3_TITULO")					,GetSx3Cache("D3_CUSTO1","X3_DESCRIC")	})
AADD(aCampos,  {"D4_COD"  											,TAMSX3("D4_COD")[3]																	,TAMSX3("D4_COD")[1] 																	,TAMSX3("D4_COD")[2] 																		,PesqPict("SD4","D4_COD") 				,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,GetSx3Cache("D4_COD","X3_TITULO")					,GetSx3Cache("D4_COD","X3_DESCRIC")	})
AADD(aCampos,  {"D4_LOCAL"  									,TAMSX3("D4_LOCAL")[3]															,TAMSX3("D4_LOCAL")[1] 															,TAMSX3("D4_LOCAL")[2] 																,PesqPict("SD4","D4_LOCAL") 		,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,GetSx3Cache("D4_LOCAL","X3_TITULO")			,GetSx3Cache("D4_LOCAL","X3_DESCRIC")	})
AADD(aCampos,  {"D4_OP"  												,TAMSX3("D4_OP")[3]																		,TAMSX3("D4_OP")[1] 																		,TAMSX3("D4_OP")[2] 																			,PesqPict("SD4","D4_OP") 					,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,GetSx3Cache("D4_OP","X3_TITULO")						,GetSx3Cache("D4_OP","X3_DESCRIC")	})
AADD(aCampos,  {"D4_DATA"  										,TAMSX3("D4_DATA")[3]																,TAMSX3("D4_DATA")[1] 																,TAMSX3("D4_DATA")[2] 																	,PesqPict("SD4","D4_DATA") 			,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,GetSx3Cache("D4_DATA","X3_TITULO")				,GetSx3Cache("D4_DATA","X3_DESCRIC")	})
AADD(aCampos,  {"D4_SITUACA"  							,TAMSX3("D4_SITUACA")[3]													,TAMSX3("D4_SITUACA")[1] 													,TAMSX3("D4_SITUACA")[2] 														,PesqPict("SD4","D4_SITUACA") ,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,GetSx3Cache("D4_SITUACA","X3_TITULO")	,GetSx3Cache("D4_SITUACA","X3_DESCRIC")	})
AADD(aCampos,  {"D4_QTDEORI"  							,TAMSX3("D4_QTDEORI")[3]													,TAMSX3("D4_QTDEORI")[1] 													,TAMSX3("D4_QTDEORI")[2] 														,PesqPict("SD4","D4_QTDEORI") ,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,GetSx3Cache("D4_QTDEORI","X3_TITULO")	,GetSx3Cache("D4_QTDEORI","X3_DESCRIC")	})
AADD(aCampos,  {"D4_QUANT"  									,TAMSX3("D4_QUANT")[3]															,TAMSX3("D4_QUANT")[1] 															,TAMSX3("D4_QUANT")[2] 																,PesqPict("SD4","D4_QUANT") 		,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,GetSx3Cache("D4_QUANT","X3_TITULO")			,GetSx3Cache("D4_QUANT","X3_DESCRIC")	})
AADD(aCampos,  {"D4_PRIMA01"  							,TAMSX3("D4_PRIMA01")[3]													,TAMSX3("D4_PRIMA01")[1] 													,TAMSX3("D4_PRIMA01")[2] 														,PesqPict("SD4","D4_PRIMA01") ,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,GetSx3Cache("D4_PRIMA01","X3_TITULO")	,GetSx3Cache("D4_PRIMA01","X3_DESCRIC")	})
AADD(aCampos,  {"D4_TRT"  											,TAMSX3("D4_TRT")[3]																	,TAMSX3("D4_TRT")[1] 																	,TAMSX3("D4_TRT")[2] 																		,PesqPict("SD4","D4_TRT") 				,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,GetSx3Cache("D4_TRT","X3_TITULO")					,GetSx3Cache("D4_TRT","X3_DESCRIC")	})
AADD(aCampos,  {"D4_LOTECTL"  							,TAMSX3("D4_LOTECTL")[3]													,TAMSX3("D4_LOTECTL")[1] 													,TAMSX3("D4_LOTECTL")[2] 														,PesqPict("SD4","D4_LOTECTL") ,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,GetSx3Cache("D4_LOTECTL","X3_TITULO")	,GetSx3Cache("D4_LOTECTL","X3_DESCRIC")	})
AADD(aCampos,  {"D4_OPORIG"  								,TAMSX3("D4_OPORIG")[3]														,TAMSX3("D4_OPORIG")[1] 														,TAMSX3("D4_OPORIG")[2] 															,PesqPict("SD4","D4_OPORIG") 	,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,GetSx3Cache("D4_OPORIG","X3_TITULO")		,GetSx3Cache("D4_OPORIG","X3_DESCRIC")	})
AADD(aCampos,  {"D4_NUMLOTE"  							,TAMSX3("D4_NUMLOTE")[3]													,TAMSX3("D4_NUMLOTE")[1] 													,TAMSX3("D4_NUMLOTE")[2] 														,PesqPict("SD4","D4_NUMLOTE") ,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,GetSx3Cache("D4_NUMLOTE","X3_TITULO")	,GetSx3Cache("D4_NUMLOTE","X3_DESCRIC")	})
AADD(aCampos,  {"D4_DTVALID"  							,TAMSX3("D4_DTVALID")[3]													,TAMSX3("D4_DTVALID")[1] 													,TAMSX3("D4_DTVALID")[2] 														,PesqPict("SD4","D4_DTVALID") ,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,GetSx3Cache("D4_DTVALID","X3_TITULO")	,GetSx3Cache("D4_DTVALID","X3_DESCRIC")	})
AADD(aCampos,  {"D4_POTENCI"  							,TAMSX3("D4_POTENCI")[3]													,TAMSX3("D4_POTENCI")[1] 													,TAMSX3("D4_POTENCI")[2] 														,PesqPict("SD4","D4_POTENCI") ,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,GetSx3Cache("D4_POTENCI","X3_TITULO")	,GetSx3Cache("D4_POTENCI","X3_DESCRIC")	})
AADD(aCampos,  {"D4_SLDEMP"  								,TAMSX3("D4_SLDEMP")[3]														,TAMSX3("D4_SLDEMP")[1] 														,TAMSX3("D4_SLDEMP")[2] 															,PesqPict("SD4","D4_SLDEMP") 	,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,GetSx3Cache("D4_SLDEMP","X3_TITULO")		,GetSx3Cache("D4_SLDEMP","X3_DESCRIC")	})
AADD(aCampos,  {"D4_EMPROC"  								,TAMSX3("D4_EMPROC")[3]														,TAMSX3("D4_EMPROC")[1] 														,TAMSX3("D4_EMPROC")[2] 															,PesqPict("SD4","D4_EMPROC") 	,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,GetSx3Cache("D4_EMPROC","X3_TITULO")		,GetSx3Cache("D4_EMPROC","X3_DESCRIC")	})
AADD(aCampos,  {"D4_PRIMA02"  							,TAMSX3("D4_PRIMA02")[3]													,TAMSX3("D4_PRIMA02")[1] 													,TAMSX3("D4_PRIMA02")[2] 														,PesqPict("SD4","D4_PRIMA02") ,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,GetSx3Cache("D4_PRIMA02","X3_TITULO")	,GetSx3Cache("D4_PRIMA02","X3_DESCRIC")	})
AADD(aCampos,  {"SA1RECNO"           ,"N"                                 ,12                                   ,0                                     ,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	//   SA1- Numero do Registro
AADD(aCampos,  {"SA2RECNO"           ,"N"                                 ,12                                   ,0                                     ,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	//   SA2- Numero do Registro
AADD(aCampos,  {"SB1RECNO"           ,"N"                                 ,12                                   ,0                                     ,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	//   SB1- Numero do Registro
AADD(aCampos,  {"SB2RECNOOR"         ,"N"                                 ,12                                   ,0                                     ,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	//   SB2- Numero do Registro Armazem Origem
AADD(aCampos,  {"SB2RECNODE"         ,"N"                                 ,12                                   ,0                                     ,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	//   SB2- Numero do Registro Armazem destino
AADD(aCampos,  {"SB8RECNOOR"         ,"N"                                 ,12                                   ,0                                     ,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	//   SB8- Numero do Registro Armazem Origem
AADD(aCampos,  {"SB8RECNODE"         ,"N"                                 ,12                                   ,0                                     ,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	//   SB8- Numero do Registro Armazem destino
AADD(aCampos,  {"SBFRECNOOR"         ,"N"                                 ,12                                   ,0                                     ,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	//   SBF- Numero do Registro Armazem Origem
AADD(aCampos,  {"SBFRECNODE"         ,"N"                                 ,12                                   ,0                                     ,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	//   SBF- Numero do Registro Armazem destino
AADD(aCampos,  {"SBCRECNO"           ,"N"                                 ,12                                   ,0                                     ,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	//   SBC- Numero do Registro
AADD(aCampos,  {"SD4RECNO"           ,"N"                                 ,12                                   ,0                                     ,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	//   SD4- Numero do Registro
AADD(aCampos,  {"SC1RECNO"           ,"N"                                 ,12                                   ,0                                     ,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	//   SC1- Numero do Registro
AADD(aCampos,  {"SC2RECNO"           ,"N"                                 ,12                                   ,0                                     ,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	//   SC2- Numero do Registro
AADD(aCampos,  {"SC7RECNO"           ,"N"                                 ,12                                   ,0                                     ,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	//   SC7- Numero do Registro
AADD(aCampos,  {"MRG_A00199"           ,"C"                                 ,10                                   ,0                                     ,"@!" 																								,"FOLDER010"					,"PADRAO"							,"RESERVADO"					,"RESERVADO"							,"RESERVADO"					,"RESERVADO"				,"A1B0VIRT2"																										,"A1B0VIRT2"		})	//   Endereço Alternativo para clientes que não utilizam controle localização Protheus

Return(aCampos)





/** ------------------------------------------------------------------------------------------
{Protheus.doc} KF1AB020

@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  5.00.00
@Uso: F1LIB01VerBloqueio
OLD F1LIB04SX3
------------------------------------------------------------------------------------------ **/
STATIC FUNCTION KF1AB020(cPar01)

Local cTmpAlias	:= cPar01
Local aTmpStrut := {}
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek( cTmpAlias )
While cTmpAlias == SX3->X3_ARQUIVO .and. !Eof()
      If Upper( SX3->X3_CONTEXT ) <> "V"
         AADD(aTmpStrut, { SX3->X3_CAMPO, SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL } )
      EndIf
      SX3->( dbSkip() )
Enddo
Return(aTmpStrut)


