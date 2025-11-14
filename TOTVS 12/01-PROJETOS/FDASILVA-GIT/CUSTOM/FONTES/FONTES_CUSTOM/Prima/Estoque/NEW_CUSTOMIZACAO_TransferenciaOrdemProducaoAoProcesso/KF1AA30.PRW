#INCLUDE "RWMAKE.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"
 
/** ------------------------------------------------------------------------------------------
{Protheus.doc} KF1AA30
WorkProcess  - PRIMA PADRAO - INTERFACE MASTER - UNICA E PRINCIPAL. Serve / disponibiliza recursos a funÃ§Ãµes do modulo

@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  P01A
@Uso: KF1AA30

INABXXN12006X0  INEBCON12041X6      00553601001      P11SALDOOR
------------------------------------------------------------------------------------------ **/
User Function KF1AA30()

Local nRet
Local oBrowse
Local cFiltro 																																	:= ""
Local aArea   																																	:= GetArea()
Private	a15Dicionario																										:= {}		// Dicionario de Dados da Função. Informa detalhes do campo
Private aFieldsApoio																											:= {}





aARQTRF								 := {}
cARQTRF							 	:= "ARQTRF"

////////////////////////////////////////////////////////////////////
// PARAMBOX PROCESSA PERGUNTAS																																				//
// Se função voltar Falso , então usuario cancelou processamento		//
////////////////////////////////////////////////////////////////////
If Fun100ParamBox() = .F.
			RestArea( aArea )
			Return()
Endif			


/*
------------------------------------------------------------------------
 TMPP01ROTA  Gera tabela temporaria de apoio aos processos
------------------------------------------------------------------------
*/
u_KF1AA23B()

// Inicia Processo de atualização da tabela temporaria  TMPP01ROTA

dbSelectArea("TMPP01ROTA")
RecLock( "TMPP01ROTA", .T. ) 			 
TMPP01ROTA->OPARMORIG				:= a15Dicionario[aScan(a15Dicionario,{|x|x[3] == "OPARMORIG"})][01]	
TMPP01ROTA->OPARMDEST				:= a15Dicionario[aScan(a15Dicionario,{|x|x[3] == "OPARMDEST"})][01]	 
TMPP01ROTA->OPNUMERO					:= a15Dicionario[aScan(a15Dicionario,{|x|x[3] == "OPNUMERO"})][01]	 
TMPP01ROTA->OPNIVEL						:= a15Dicionario[aScan(a15Dicionario,{|x|x[3] == "OPNIVEL"})][01]	
TMPP01ROTA->( msUnlock() )
dbSelectArea("TMPP01ROTA")
dbGotop()

Fun107GravaModel()
Return()




////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//-------------------------------------------------------------------
/*{Protheus.doc} Fun107GravaModel

@author Prima - Paulo Melo
@since: 01/10/2018
@version P11
*/
//-------------------------------------------------------------------
Static Function Fun107GravaModel()

Local nx	        	 := 0
Local lRet					    := .T.
Local aSaveLines 		:= FWSaveRows()
Local nLinModel    := 0
Local cArea		      := GetArea()
LOcal cDOC         := ""
Local nRegistrosInformados:=  0

/** ------------------------------------------------------------------------------------------
Cria e open estrutura das tabelas necessarias ao processamento das funções
------------------------------------------------------------------------------------------ **/
U_KF1AA23C("CRIA_ESTRUT")        // KQA1B104_SB2TMP_Estrutura
U_KF1AA23D("CRIA_ESTRUT")        // KQA1B110_SD4TMP_Estrutura
U_KF1AA23E("CRIA_ESTRUT")        // KQA1B112_ARQTRF_Estrutura

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Inicia processo de separação de material
FwMsgRun( ,{|| FunSys205_SD4_CarregaMaterial() }, , "PREPARA SEPARAÇÃO DE MATERIAL "  )
dbSelectArea('SD4TMP')
dbGotop()
If eof()
			MsgStop("FunSys205_SD4_CarregaMaterial- " +  " Ola  " + substr(cUsuario,7,15) + " Não foi possivel carregar materiais. Verifque"  ,"Prima Suporte  suporte@primanet.com.br"  ,"STOP") 				
			Return(NIL)
Endif			

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// INICIA PROCESSO DE CARGA DE SALDOS
FwMsgRun( ,{|| FunSys221Fase01CargaSaldoMaterial() }, , "PREPARA CARGA DE SALDO MATERIAL "  )				// Antigo 

dbSelectArea("SB2TMP")
dbGotop()

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// INICIA PROCESSO DE CRITICA DE MATERIAL
FwMsgRun( ,{|| FunSys241Fase01CriticaSaldoMaterial() }, , "PROCESSA CRITICA DE SALDO MATERIAL "  )				// Antigo 

dbSelectArea("ARQTRF")
dbGotop()


////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//   A separação ocorre em função do tipo de movimentos / processo em uso
//   Inicio etapa final.SEPARAÇÃO.  Apos separação dos materiais que vão participar do processi esta etapa ira verificar
//   se o componente tem quantidade e/ou empenho para envio
//   ------------------------------------------------------------------------------------------ **/
FwMsgRun( ,{|| FunSys261Fase01SaldoDisponivel() }, , "PROCESSA DISPONIBILIDADE DE SALDO MATERIAL "  )

dbSelectArea("ARQTRF")
dbGotop()

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//   Carrega MODEL responsavel pela exibição dos resultados da separação dos materiais
FwMsgRun( ,{|| U_KF1AA31() }, , "EXIBE RESULTADO "  )	

dbSelectArea('SB2TMP')
SB2TMP->(DBCLOSEAREA())
dbSelectArea('SD4TMP')
SD4TMP->(DBCLOSEAREA())
dbSelectArea('ARQTRF')
ARQTRF->(DBCLOSEAREA())
dbSelectArea("TMPP01ROTA")
TMPP01ROTA->(DBCLOSEAREA())
dbSelectArea('SB1')
Return(.T.)







//-------------------------------------------------------------------
/*{Protheus.doc} 
Preparação para carga de sados dos materiais selecionados


@author Prima - Paulo Melo
@since: 01/10/2018
@version P11
*/
//-------------------------------------------------------------------
Static Function FunSys221Fase01CargaSaldoMaterial()

/** ------------------------------------------------------------------------------------------
 Continua processamento padrão para outras funções
Nesta etapa sera gerado tambem os saldos na tabela SB2TMP
------------------------------------------------------------------------------------------ **/
DBSELECTAREA("SD4TMP")  
DBGOTOP()
nENTR:=0
Do While !eof()
   dbSelectArea("SB1")
   dbSetOrder(1)
   dbGotop()
   dbSeek(xFilial("SB1") + SD4TMP->D4_COD)

   /** ------------------------------------------------------------------------------------------
   Inicia Processo para Definicao de Armazens Origem/Destino
   ------------------------------------------------------------------------------------------ **/
   // Armaz_Origem   := Substr(TMPP01ROTA->OPARMORIG,1,2)
   // Armaz_Destino  := Substr(TMPP01ROTA->OPARMDEST,1,2)

   /** ------------------------------------------------------------------------------------------
   Posiciona do Armazem de Origem. Grava registro de valores para armazem Origem e Destino
   ------------------------------------------------------------------------------------------ **/
   dbSelectArea("SB2TMP")
   FunSys231Fase02CargaSaldoMaterial("ONLINEPOPULARSB2TMP",xFilial("SB2"),SD4TMP->D4_COD,Substr(TMPP01ROTA->OPARMORIG,1,2),Substr(TMPP01ROTA->OPARMDEST,1,2),"1" ) // 1-Popula Campos Armazem Origem   2-Popula Campos Armazem Destino (Ambas as informacoes ficam no mesmo registro
   FunSys231Fase02CargaSaldoMaterial("ONLINEPOPULARSB2TMP",xFilial("SB2"),SD4TMP->D4_COD,Substr(TMPP01ROTA->OPARMORIG,1,2),Substr(TMPP01ROTA->OPARMDEST,1,2),"2" ) // 2-Popula Campos Armazem Destino (Ambas as informacoes ficam no mesmo registro   

			DBSELECTAREA("SD4TMP")  
			dbSkip()
Enddo
Return(NIL)			




//-------------------------------------------------------------------
/*{Protheus.doc} 
Grava Saldos dos materiais para armazens origem e

@author Prima - Paulo Melo
@since: 01/10/2018
@version P11

*/
//-------------------------------------------------------------------
Static Function FunSys231Fase02CargaSaldoMaterial(cPar01,cPar02,cPar03,cPar04, cPar05, cPar06)

// Esta vers'ao ONLINEPOPULARSB2TMP difere da funcao POPULA. Esta vers'ao recebe a filial, codigo material , almox. origem e almox destino
// Desta forma , podemos para o mesmo registro termos informacoes do armazem destido e origem em uma unica etapa de processamento
// com chave CODIGO MATERIAL + LOCAL
// tabelas envolvidas SB2, SB8, SBF
// A partir da tabela SB2 e que sera feito filtro em SB8 e SBF

Local cSQLQUERY	:= ""
Local cAliasSB8 := "AliasSB8"
Local aStruSB8  := SB8->(dbStruct())
Local cAliasSBF := "AliasSBF"
Local aStruSBF  := SBF->(dbStruct())

Local cSB2Filial		:= cPar02
Local cSB2Codigo		:= cPar03
Local cSB2OrigemArmaz  := cPar04
Local cSB2DestinoArmaz := cPar05
Local cAcao			:= cPar06  // 1-Popula Campos Armazem Origem   2-Popula Campos Armazem Destino (Ambas as informacoes ficam no mesmo registro
                               // Desta forma a busca sera sempre feita pela chave do armazem ORIGEM
Local lRetorno		:= .F.
Local nB8_SALDO		:= 0
Local nB8_EMPENHO	:= 0
Local nBF_QUANT		:= 0
Local nBF_EMPENHO	:= 0

Local nB2_QATU		:= 0
Local nB2_RESERVA := 0
Local cB2_LOCAL		:= ""
Local nB2_CM1		:= 0
Local nB2_SALPEDI	:= 0
Local nB2_QEMP		:= 0
Local cB1RASTRO  := ""
Local cB1LOCALIZ := ""

Private A1B9F047   := ""
Private nRecnoArmazemOrigem	:= 0

dbSelectArea("SB1")
dbSetOrder(1)
dbGotop()
dbSeek(xFilial("SB1") + cSB2Codigo)

cB1RASTRO		:=  "N" // -Nao utiliza"
cB1LOCALIZ	:=  "N" // -Nao utiliza"

dbSelectArea("SB2")
dbSetOrder(1)
dbGotop()
If !dbSeek(cSB2Filial + cSB2Codigo + cSB2OrigemArmaz ) // Sempre a Busca sera pelo Armazem destino. O Armazem destino sera fornecido pelos parametros e suas informacoes estao contidas no mesmo registro do armazem origem
   MsgBox("Erro Grave. (KF1ABL12_SB2TMPonline_Data) .Solicite Suporte a Prima suporte@primanet.com.br. A chave de acesso Filial=" + cSB2Filial + " Codigo material=" + cSB2Codigo + " Armazem=" + cSB2OrigemArmaz  + "  Nao foi encontrada em SB2" )
   Return(lRetorno)
Endif

dbSelectArea("SB2TMP")
dbGotop()
If !dbSeek(cSB2Filial + cSB2Codigo + cSB2OrigemArmaz )
   SB2TMP->(RECLOCK("SB2TMP",.T.))
   Replace SB2TMP->B2_FILIAL	 With SB2->B2_FILIAL
   Replace SB2TMP->B2_COD  		 With SB2->B2_COD
   Replace SB2TMP->B1_TIPO		  With SB1->B1_TIPO
   Replace SB2TMP->B1_GRUPO		 With SB1->B1_GRUPO
   Replace SB2TMP->B1_RASTRO	 With cB1RASTRO
   Replace SB2TMP->B1_LOCALIZ	With cB1LOCALIZ
   Replace SB2TMP->B1_DESC		  With SB1->B1_DESC
   Replace SB2TMP->TIPODESC		 With POSICIONE("SX5",1,xFILIAL("SX5")+"02"+SB1->B1_TIPO,"X5_DESCRI")
   Replace SB2TMP->GRUPOESC		 With POSICIONE('SBM',1,xFILIAL('SBM')+SB1->B1_GRUPO,"BM_DESC")
   Replace SB2TMP->B1_UM		    With SB1->B1_UM
   Replace SB2TMP->B2_LOCAL  	With cSB2OrigemArmaz
   Replace SB2TMP->B1_CUSTD	  With SB1->B1_CUSTD
   Replace SB2TMP->D4_COD     With  SD4TMP->D4_COD  
   Replace SB2TMP->D4_LOCAL   With  SD4TMP->D4_LOCAL        
   Replace SB2TMP->D4_OP      With  SD4TMP->D4_OP           
   Replace SB2TMP->D4_DATA    With  SD4TMP->D4_DATA         
   Replace SB2TMP->D4_SITUACA With  SD4TMP->D4_SITUACA      
   Replace SB2TMP->D4_QTDEORI With  SD4TMP->D4_QTDEORI      
   Replace SB2TMP->D4_QUANT   With  SD4TMP->D4_QUANT        
   Replace SB2TMP->D4_PRIMA01 With  SD4TMP->D4_PRIMA01      
   Replace SB2TMP->D4_TRT     With  SD4TMP->D4_TRT          
   Replace SB2TMP->D4_LOTECTL With  SD4TMP->D4_LOTECTL      
   Replace SB2TMP->D4_OPORIG  With  SD4TMP->D4_OPORIG       
   Replace SB2TMP->D4_NUMLOTE With  SD4TMP->D4_NUMLOTE      
   Replace SB2TMP->D4_DTVALID With  SD4TMP->D4_DTVALID      
   Replace SB2TMP->D4_POTENCI With  SD4TMP->D4_POTENCI      
   Replace SB2TMP->D4_SLDEMP  With  SD4TMP->D4_SLDEMP       
   Replace SB2TMP->D4_EMPROC  With  SD4TMP->D4_EMPROC       
   Replace SB2TMP->D4_PRIMA02 With  SD4TMP->D4_PRIMA02   
   Replace SB2TMP->MATCUSTO   With  SD4TMP->MATCUSTO  // Flag que informa se Material esta relacionado a Custo
   SB2TMP->(MSUNLOCK())
   nRecnoArmazemOrigem	:= RecNo()
Else
   nRecnoArmazemOrigem	:= RecNo()
Endif

// Explicacao da variavel nRecnoArmazemOrigem
// Este registro acomoda informacoes do armazem origem e armazem destino, apos criar o CABECARIO DO REGISTRO pela rotina acima
// Iremos popular ora campos do campo origem ora campo do armazem de destino
// desta forma faremos a busca pelo origem ou destino, guardamos as variaveis que interessa da busca e nos reposicionamos no registro HEADER 
// atraves da variavel nRecnoArmazemOrigem
//-------------------------------------------------------------------------
// Gerencia se origem e destino ja foi processado. Isto 'e em funcao do loop estar no formato da tabela SD4-EMPENHOS,
// onde o mesmo material e loca pode estar repetido  na ordem de producao
//---------------------------------------------------------------------------------------------
// Aqui 'e que efetivamente nos posicionamos no seek corrreto em funcao do armazem solicitado

Do Case 
// 1-Popula Campos Armazem Origem   2-Popula Campos Armazem Destino (Ambas as informacoes ficam no mesmo registro
Case cAcao	= "1" // 1-Popula Campos Armazem Origem
     dbSelectArea("SB2")
     dbSetOrder(1)
     dbGotop()
     If dbSeek(cSB2Filial + cSB2Codigo + cSB2OrigemArmaz )
								nB2_QATU		    := SB2->B2_QATU
        nB2_RESERVA		 := SB2->B2_RESERVA
								cB2_LOCAL	    := SB2->B2_LOCAL
								nB2_CM1		     := SB2->B2_CM1
								nB2_SALPEDI		 := SB2->B2_SALPEDI
								nB2_QEMP		    := SB2->B2_QEMP
     Endif
Case cAcao	= "2" // 2-Popula Campos Armazem Destino (Ambas as informacoes ficam no mesmo registro
     dbSelectArea("SB2")
     dbSetOrder(1)
     dbGotop()
     If dbSeek(cSB2Filial + cSB2Codigo + cSB2DestinoArmaz )
								nB2_QATU		    := SB2->B2_QATU
        nB2_RESERVA		 := SB2->B2_RESERVA
								cB2_LOCAL	    := SB2->B2_LOCAL
								nB2_CM1		     := SB2->B2_CM1
								nB2_SALPEDI		 := SB2->B2_SALPEDI
								nB2_QEMP		    := SB2->B2_QEMP
     Endif 
Endcase     

// Agora sim, voltamos ao cabecario do registro HEADER
// PRIMA 20181012 - dbSelectArea("SB2TMP")
// PRIMA 20181012 - dbGotop()
// PRIMA 20181012 - dbSeek(cSB2Filial + cSB2Codigo + cSB2OrigemArmaz )
Do Case
Case cAcao	= "1"
     If SB2TMP->ARMORIPROC	= "S"  // Armazem origem ja processado. marca para que na poxima passada nao duplicar
        Return()
     Endif

     SB2TMP->(RECLOCK("SB2TMP",.F.))
     Replace SB2TMP->B2_QATU		   With nB2_QATU
     Replace SB2TMP->B2_RESERVA		With nB2_RESERVA
//   Replace SB2TMP->B2_LOCAL	   With cB2_LOCAL
     Replace SB2TMP->B2_CM1		    With nB2_CM1
     Replace SB2TMP->B2_SALPEDI		With nB2_SALPEDI
     Replace SB2TMP->B2_QEMP		   With nB2_QEMP
     Replace SB2TMP->ARMORIPROC  With "S"  // Armazem origem ja processado. marca para que na poxima passada nao duplicar
     SB2TMP->(MSUNLOCK())
Case cAcao	= "2" // 2-Popula Campos Armazem Destino (Ambas as informacoes ficam no mesmo registro
     If SB2TMP->ARMDESPROC  = "S"  // Armazem origem ja processado. marca para que na poxima passada nao duplicar
        Return()
     Endif
     
     SB2TMP->(RECLOCK("SB2TMP",.F.))
     Replace SB2TMP->DB2QATU		   With nB2_QATU
     Replace SB2TMP->DB2RESERVA  With nB2_RESERVA
     Replace SB2TMP->DB2LOCAL	   With cB2_LOCAL
     Replace SB2TMP->DB2CM1		    With nB2_CM1
     Replace SB2TMP->DB2SALPEDI		With nB2_SALPEDI
     Replace SB2TMP->DB2QEMP		   With nB2_QEMP
     Replace SB2TMP->ARMDESPROC  With "S"  // Armazem Destino ja processado. marca para que na poxima passada nao duplicar
     SB2TMP->(MSUNLOCK())
Endcase

Return()


//-------------------------------------------------------------------
/*{Protheus.doc} 
PROCESSA CRITICA DE SALDO MATERIAL

@author Prima - Paulo Melo
@since: 01/10/2018
@version P11

*/
//-------------------------------------------------------------------
Static Function FunSys241Fase01CriticaSaldoMaterial()


DBSELECTAREA("SD4TMP")  
DBGOTOP()
nENTR:=0
Do While !eof()
			If FunSys251Fase02CriticaSaldoMaterial()	= .T.    // .T. = Registro tem problema de critica, exlcuir registro. O tipo de erro ja foi registrado na tabela temporaria ARQTRF
						DBSELECTAREA("SD4TMP")  
						SD4TMP->(RECLOCK("SD4TMP",.F.))
						dbDelete()
						SD4TMP->(MSUNLOCK())      
			Endif			
			DBSELECTAREA("SD4TMP")  
			dbSkip()
Enddo

Return(NIL)			




//-------------------------------------------------------------------
/*{Protheus.doc} 
PROCESSA CRITICA DE SALDO MATERIAL

@author Prima - Paulo Melo
@since: 01/10/2018
@version P11

*/
//-------------------------------------------------------------------
Static Function FunSys251Fase02CriticaSaldoMaterial()


Local   cMatCustoAutorizado              := ""
Private	QTD1_PossivelPelaTransferencia	  := 0
Private	QTD2_PossivelPeloSB2			          := 0
Private nQtdRealPermitida				            := 0
Private nQtdCalcOpCodigo				             := 0
Private nQtdEfetivaLiberada				          := 0
Private nDiferenca       	  			          := 0


// Posiciona do Armazem de Origem
dbSelectArea("SB2TMP")
dbGotop()
If dbSeek(xFilial("SB2") + SD4TMP->D4_COD + Substr(TMPP01ROTA->OPARMORIG,1,2))
   nSB2_SaldoOrigem   := ( SB2TMP->B2_QATU  - SB2TMP->B2_RESERVA )
   nSB2_CustoUnitario := SB2TMP->B2_CM1
Else
   nSB2_SaldoOrigem   := 0
   nSB2_CustoUnitario := 0
Endif

_nScPcSaldo	:= SB2TMP->B2_SALPEDI
// Agora calcula a quantidade solicitada pelo componente em funcao do fator de uso / pai
// dbSelectArea("SC2")
// nQtdCalcOpCodigo	:= (SD4TMP->D4_QTDEORI/SC2->C2_QUANT)*TMPP01ROTA->OPQUANT


aARQTRF[aScan( aARQTRF, { |x| x[1] == "P00SERAPRO" } )][02]    := ""                           //  M->P00SERAPRO      := ""							// SERA PROCESSADO
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P01ORDEMPR" } )][02]    := SD4TMP->D4_OP                //  M->P01ORDEMPR      := SD4TMP->D4_OP				// M->P01ORDEMPRODUCAO-Ordem Producao
// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P02CODIGO"  } )][02]    := SD4TMP->D4_COD               //  M->P02CODIGO      	:= SD4TMP->D4_COD				// M->P02CODIGO-Codigo
// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P03DESCRIC" } )][02]    := Substr(SB1->B1_DESC,1,50)    //  M->P03DESCRIC      := Substr(SB1->B1_DESC,1,50)	// M->P03DESCRICAO-Descricao
// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P04UM"      } )][02]    := SB1->B1_UM                   //  M->P04UM      		:= SB1->B1_UM					// M->P04UM-UM
// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P05ARMO"    } )][02]    := Substr(TMPP01ROTA->OPARMORIG,1,2)                  //  M->P05ARMO      	:= ArmazOrigem					// M->P05ARMO-Origem
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P06ARMD"    } )][02]    := Substr(TMPP01ROTA->OPARMDEST,1,2)                 //  M->P06ARMD      	:= ArmazDestino					// M->P06ARMD-Destino
// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P21B1RASTR" } )][02]    := SB2TMP->B1_RASTRO                  //  M->P21B1RASTR      := B1RASTRO()					// M->P21B1RASTRO-Rastreabilidade
// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P22B1LOCAL" } )][02]    := SB2TMP->B1_LOCALIZ                 //  M->P22B1LOCAL      := B1LOCALIZ()					// M->P22B1LOCALIZ-Enderecamento
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P12QTENVIA" } )][02]    := 0   // nQtdEfetivaLiberada          //  M->P12QTENVIA      := nQtdEfetivaLiberada			// M->P12QTENVIAR-  *QTD. A TRANSFERIR*

aARQTRF[aScan( aARQTRF, { |x| x[1] == "P11SALDOOR" } )][02]    := SB2TMP->B2_QATU             //  M->P11SALDOOR      := nSB2_SaldoOrigem				// M->P11SALDOORIGESTOQUE-Saldo Atual Origem
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P60SLDREOR" } )][02]    := SB2TMP->B2_RESERVA          //  B2_RESERVA Saldo RESERVADO NA ORIGEM do material

aARQTRF[aScan( aARQTRF, { |x| x[1] == "P10QTDCALC" } )][02]    := 0   // nQtdCalcOpCodigo             //  M->P10QTDCALC      := nQtdCalcOpCodigo				// M->P10QTDCALCULADA-Qtd.Calculada
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P13FALTA"   } )][02]    := 0   // nDiferenca                   //  M->P13FALTA      	:= nDiferenca					// M->P13FALTA-FALTA
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P09TRANSFE" } )][02]    := 0   // SD4TMP->D4_PRIMA01           //  M->P09TRANSFE      := SD4TMP->D4_PRIMA01			// M->P09TRANSFERIDA-Qtde.Em Processo

aARQTRF[aScan( aARQTRF, { |x| x[1] == "P64QTDABAS" } )][02]    := SD4TMP->D4_PRIMA03																							//   P64QTDABAS--D4_PRIMA03. QUANTIDADE JA ABASTECIDA
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P65QTDPROD" } )][02]    := SD4TMP->D4_QTDEORI - SD4TMP->D4_QUANT    //   P65QTDPROD--QUANTIDADE produzida/consumida


aARQTRF[aScan( aARQTRF, { |x| x[1] == "P55EMPTRAN" } )][02]    := 0                            //  M->P55EMPTRAN      := 0 // Em 05/05/2015 Prima ira analisr este recurso mais a frente //   SD4TMP->D4_PRIMA03			// M->P55EMPTRAN-Empenho Enviado ao Processo

aARQTRF[aScan( aARQTRF, { |x| x[1] == "P07QTDORIG" } )][02]    := SD4TMP->D4_QTDEORI           //  M->P07QTDORIG      := SD4TMP->D4_QTDEORI			// M->P07QTDORIGINAL-Empenho Qtd.Original OP
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P08SALDOAP" } )][02]    := SD4TMP->D4_QUANT             //  M->P08SALDOAP      := SD4TMP->D4_QUANT			// M->P08SALDOAPRODUZIR-Qtd.a Produzir
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P14SCPCSAL" } )][02]    := _nScPcSaldo                  //  M->P14SCPCSAL      := _nScPcSaldo					// M->P14SCPCSALDO-Solic./Ped.Compr
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P15CUSTOME" } )][02]    := nSB2_CustoUnitario           //  M->P15CUSTOME      := nSB2_CustoUnitario			// M->P15CUSTOMEDIO-Custo Medio

aARQTRF[aScan( aARQTRF, { |x| x[1] == "P16SALDODE" } )][02]    := SB2TMP->DB2QATU                //  M->P16SALDODE      := nSaldoDestino				// M->P16SALDODESTESTOQUE-Saldo Atual Destino
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P61SLDREDE" } )][02]    := SB2TMP->DB2RESERVA             //  B2_RESERVA Saldo RESERVADO NO DESTINO do material



aARQTRF[aScan( aARQTRF, { |x| x[1] == "P18ACAO"    } )][02]    := ""                           //  M->P18ACAO      	:= ""							// M->P18ACAO-Descrição da Ação

aARQTRF[aScan( aARQTRF, { |x| x[1] == "P62B2DQNEG" } )][02]    := ""                           //  M->P18ACAO      	:= ""							// M->P62B2DQNEG-SB2-Destino Saldo Esta Negativo
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P63B2DCNEG" } )][02]    := ""                           //  M->P18ACAO      	:= ""							// M->P63B2DCNEG-SB2-Destino Custo Esta Negativo

aARQTRF[aScan( aARQTRF, { |x| x[1] == "P19D4TRT"   } )][02]    := ""  // SD4TMP->D4_TRT               //  M->P19D4TRT      	:= SD4TMP->D4_TRT				// M->P19D4TRT-Repeticao Componente
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P20ARMORG"  } )][02]    := ""  // SD4TMP->D4_PRIMA02           //  M->P20ARMORG      	:= SD4TMP->D4_PRIMA02			// M->P20ARMORG-ArmazemOrigem
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P27SQUEN"   } )][02]    := ""                           //  M->P27SQUEN      	:= "" 							// M->P27SQUEN-Sequencia do Registro
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P28CHAVE"   } )][02]    := ""                           //  M->P28CHAVE        := ""							// M->P28CHAVE-Chave do Registro - "IN" + StrZero(nContador,5) + STRZERO(nDate + nTime + RECNO() + XXP->XXP_TOTAL,10)
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P33DEL"     } )][02]    := ""                           //  M->P33DEL          := ""
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P29B8SALDO" } )][02]    := SB2TMP->B8_SALDO             //  M->P29B8SALDO		:= SB2TMP->B8_SALDO
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P30BFQUANT" } )][02]    := SB2TMP->BF_QUANT             //  M->P30BFQUANT		:= SB2TMP->BF_QUANT     
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P31DB8SALD" } )][02]    := SB2TMP->DB8SALDO             //  M->P31DB8SALD		:= SB2TMP->DB8SALDO
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P32DBFQUAN" } )][02]    := SB2TMP->DBFQUANT             //  M->P32DBFQUAN		:= SB2TMP->DBFQUANT          


aARQTRF[aScan( aARQTRF, { |x| x[1] == "P40TRFOK"   } )][02]    := ""                           //  M->P40TRFOK       := ""    // Transferencia do registro foi bem sucedida, contera S/N  
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P41TRFERRO" } )][02]    := ""                           //  M->P41TRFERRO     := ""    // Descricao do erro ocorrido na transferencia
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P42EMPETRF" } )][02]    := Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00114") ) )   //  M->P42EMPETRF     := PRIMA12ROT_Rota->PAR_A00114      // "N"     // {"PAR_A00114" 			,{"T=" + "Baixar todo saldo empenhado do material","P=" + "Baixa proporcional ao saldo transferido do material"  }})
aARQTRF[aScan( aARQTRF, { |x| x[1] == "CRITICA01"  } )][02]    := ""                           //  M->CRITICA01		:= ""

//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P49SB2SLDE" } )][02]    := Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00112") ) )     //  	 M->P49SB2SLDE     := PRIMA12ROT_Rota->PAR_A00112      //PAR_A00112 // ORIGEM ARMAZEM  BAIXAR SB2-SALDO para processamento de transferencia, contera S/N
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P50SB2EMPE" } )][02]    := Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00113") ) )     //  	 M->P50SB2EMPE     := PRIMA12ROT_Rota->PAR_A00113      //PAR_A00113 // ORIGEM ARMAZEM  BAIXAR SB2-EMPENHO para processamento de transferencia, contera S/N
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P51SB8SLDE" } )][02]    := IIF(SB2TMP->B1_RASTRO="N","N",Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00123") ) ))     //  	 M->P51SB8SLDE     := PRIMA12ROT_Rota->PAR_A00123      //PAR_A00123 // ORIGEM ARMAZEM  BAIXAR SB8-SALDO para processamento de transferencia, contera S/N
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P52SB8EMPE" } )][02]    := IIF(SB2TMP->B1_RASTRO="N","N",Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00124") ) ))     //  	 M->P52SB8EMPE     := PRIMA12ROT_Rota->PAR_A00124      //PAR_A00124 // ORIGEM ARMAZEM  BAIXAR SB8-EMPENHO para processamento de transferencia, contera S/N
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P53SBFSLDE" } )][02]    := IIF(SB2TMP->B1_LOCALIZ="N","N",Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00127") ) ))     //  	 M->P53SBFSLDE     := PRIMA12ROT_Rota->PAR_A00127      //PAR_A00127 // ORIGEM ARMAZEM  BAIXAR SBF-SALDO para processamento de transferencia, contera S/N
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P54SBFEMPE" } )][02]    := IIF(SB2TMP->B1_LOCALIZ="N","N",Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00128") ) ))     //  	 M->P54SBFEMPE     := PRIMA12ROT_Rota->PAR_A00128      //PAR_A00128 // ORIGEM ARMAZEM  BAIXAR SBF-EMPENHO para processamento de transferencia, contera S/N

//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P34SB2SLDE" } )][02]    := Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00115") ) )     //  	 M->P34SB2SLDE     := PRIMA12ROT_Rota->PAR_A00115      //PAR_A00115    // DESTINO Transfere SB2-SALDO para processamento de transferencia, contera S/N
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P35SB2EMPE" } )][02]    := Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00116") ) )     //  	 M->P35SB2EMPE     := PRIMA12ROT_Rota->PAR_A00116      //PAR_A00116    // DESTINOTransfere SB2-EMPENHO para processamento de transferencia, contera S/N  
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P36SB8SLDE" } )][02]    := IIF(SB2TMP->B1_RASTRO="N","N",Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00125") ) ))     //  	 M->P36SB8SLDE     := PRIMA12ROT_Rota->PAR_A00125      //PAR_A00125    // DESTINO Transfere SB8-SALDO para processamento de transferencia, contera S/N  
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P37SB8EMPE" } )][02]    := IIF(SB2TMP->B1_RASTRO="N","N",Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00126") ) ))     //  	 M->P37SB8EMPE     := PRIMA12ROT_Rota->PAR_A00126      //PAR_A00126    // DESTINO Transfere SB8-EMPENHO para processamento de transferencia, contera S/N  
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P38SBFSLDE" } )][02]    := IIF(SB2TMP->B1_LOCALIZ="N","N",Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00129") ) ))     //  	 M->P38SBFSLDE     := PRIMA12ROT_Rota->PAR_A00129      //PAR_A00129    // DESTINO Transfere SBF-SALDO para processamento de transferencia, contera S/N
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P39SBFEMPE" } )][02]    := IIF(SB2TMP->B1_LOCALIZ="N","N",Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00130") ) ))     //  	 M->P39SBFEMPE     := PRIMA12ROT_Rota->PAR_A00130      //PAR_A00130    // DESTINO Transfere SBF-EMPENHO para processamento de transferencia, contera S/N  


// Como a Origem Envia para PROCESSOS MOVIMENTACAO
// Como Destino Recebe do PROCESSOS MOVIMENTACAO
// A Origem e Destino nao podem ser armazem de processos


//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////INICIO BLOCO DE CRITICA PARA SB2 QUE IRA NA GRAVAO DE CRITICA DA TABELA ARQTRF//////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

dbSelectArea("SB2TMP")

If ( SB2TMP->B2_QATU - SB2TMP->B2_RESERVA ) = 0
   aARQTRF[aScan( aARQTRF, { |x| x[1] == "CRITICA01"  } )][02]    := "FATAL"                            //  M->CRITICA01   :=  "FATAL"
   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P00SERAPRO" } )][02]    := "NAO-Origem Falta Saldo"                            //  M->P00SERAPRO  :=  "NAO-Saldo na ORIGEM NEGATIVO"
   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P18ACAO"    } )][02]    := "[SEP111]-Origem Falta Saldo"                           //  M->P18ACAO     :=  "[SEP111]-Saldo na ORIGEM NEGATIVO"

   //aARQTRF[aScan( aARQTRF, { |x| x[1] == "P49SB2SLDE" } )][02]    := "N"        // ORIGEM ARMAZEM  BAIXAR SB2-SALDO para processamento de transferencia, contera S/N
//   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P50SB2EMPE" } )][02]    := "N"        // ORIGEM ARMAZEM  BAIXAR SB2-EMPENHO para processamento de transferencia, contera S/N
//   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P51SB8SLDE" } )][02]    := "N"        // ORIGEM ARMAZEM  BAIXAR SB8-SALDO para processamento de transferencia, contera S/N
//   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P52SB8EMPE" } )][02]    := "N"        // ORIGEM ARMAZEM  BAIXAR SB8-EMPENHO para processamento de transferencia, contera S/N
//   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P53SBFSLDE" } )][02]    := "N"        // ORIGEM ARMAZEM  BAIXAR SBF-SALDO para processamento de transferencia, contera S/N
//   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P54SBFEMPE" } )][02]    := "N"        // ORIGEM ARMAZEM  BAIXAR SBF-EMPENHO para processamento de transferencia, contera S/N
//   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P34SB2SLDE" } )][02]    := "N"        // DESTINO SB2-SALDO para processamento de transferencia, contera S/N
//   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P35SB2EMPE" } )][02]    := "N"        // DESTINO SB2-EMPENHO para processamento de transferencia, contera S/N
//   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P36SB8SLDE" } )][02]    := "N"        // DESTINO SB8-SALDO para processamento de transferencia, contera S/N
//   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P37SB8EMPE" } )][02]    := "N"        // DESTINO SB8-EMPENHO para processamento de transferencia, contera S/N
//   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P38SBFSLDE" } )][02]    := "N"        // DESTINO SBF-SALDO para processamento de transferencia, contera S/N
//   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P39SBFEMPE" } )][02]    := "N"        // DESTINO SBF-EMPENHO para processamento de transferencia, contera S/N   
   // aARQTRF[aScan( aARQTRF, { |x| x[1] == "P45SD3ENTR" } )][02]    := "N"        // SD3-Gera Movimento Entrada S/N
   //aARQTRF[aScan( aARQTRF, { |x| x[1] == "P46SD3SAID" } )][02]    := "N"        // SD3-Gera Movimento Saida S/N

   //////////  carrega rotina para inclusao de registro no arquivo de resultado da transferencia /////////////////
   FunSys281Fase03ArqTrfAtualiza("POPULAR","ARQTRF","","")
   //////////  carrega rotina para inclusao de registro no arquivo de resultado da transferencia /////////////////
   Return(.T.)
Endif






// VALIDA SB2
// SALDO - Valida informaçoes do armazem ORIGEM
If ( SB2TMP->B2_QATU - SB2TMP->B2_RESERVA ) < 0
   aARQTRF[aScan( aARQTRF, { |x| x[1] == "CRITICA01"  } )][02]    := "FATAL"                            //  M->CRITICA01   :=  "FATAL"
   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P00SERAPRO" } )][02]    := "NAO-Saldo na ORIGEM NEGATIVO"                            //  M->P00SERAPRO  :=  "NAO-Saldo na ORIGEM NEGATIVO"
   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P18ACAO"    } )][02]    := "[SEP111]-Saldo na ORIGEM NEGATIVO"                           //  M->P18ACAO     :=  "[SEP111]-Saldo na ORIGEM NEGATIVO"

   //aARQTRF[aScan( aARQTRF, { |x| x[1] == "P49SB2SLDE" } )][02]    := "N"        // ORIGEM ARMAZEM  BAIXAR SB2-SALDO para processamento de transferencia, contera S/N
   //aARQTRF[aScan( aARQTRF, { |x| x[1] == "P50SB2EMPE" } )][02]    := "N"        // ORIGEM ARMAZEM  BAIXAR SB2-EMPENHO para processamento de transferencia, contera S/N
//   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P51SB8SLDE" } )][02]    := "N"        // ORIGEM ARMAZEM  BAIXAR SB8-SALDO para processamento de transferencia, contera S/N
//   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P52SB8EMPE" } )][02]    := "N"        // ORIGEM ARMAZEM  BAIXAR SB8-EMPENHO para processamento de transferencia, contera S/N
//   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P53SBFSLDE" } )][02]    := "N"        // ORIGEM ARMAZEM  BAIXAR SBF-SALDO para processamento de transferencia, contera S/N
//   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P54SBFEMPE" } )][02]    := "N"        // ORIGEM ARMAZEM  BAIXAR SBF-EMPENHO para processamento de transferencia, contera S/N
//   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P34SB2SLDE" } )][02]    := "N"        // DESTINO SB2-SALDO para processamento de transferencia, contera S/N
//   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P35SB2EMPE" } )][02]    := "N"        // DESTINO SB2-EMPENHO para processamento de transferencia, contera S/N
//   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P36SB8SLDE" } )][02]    := "N"        // DESTINO SB8-SALDO para processamento de transferencia, contera S/N
//   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P37SB8EMPE" } )][02]    := "N"        // DESTINO SB8-EMPENHO para processamento de transferencia, contera S/N
//   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P38SBFSLDE" } )][02]    := "N"        // DESTINO SBF-SALDO para processamento de transferencia, contera S/N
//   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P39SBFEMPE" } )][02]    := "N"        // DESTINO SBF-EMPENHO para processamento de transferencia, contera S/N   
//    aARQTRF[aScan( aARQTRF, { |x| x[1] == "P45SD3ENTR" } )][02]    := "N"        // SD3-Gera Movimento Entrada S/N
   //aARQTRF[aScan( aARQTRF, { |x| x[1] == "P46SD3SAID" } )][02]    := "N"        // SD3-Gera Movimento Saida S/N

   //////////  carrega rotina para inclusao de registro no arquivo de resultado da transferencia /////////////////
   FunSys281Fase03ArqTrfAtualiza("POPULAR","ARQTRF","","")
   //////////  carrega rotina para inclusao de registro no arquivo de resultado da transferencia /////////////////
   Return(.T.)
Endif

// SALDO - Valida informaçoes do armazem DESTINO
If SB2TMP->DB2QATU < 0
   aARQTRF[aScan( aARQTRF, { |x| x[1] == "CRITICA01"  } )][02]    := "FATAL"                           //  M->CRITICA01   :=  "FATAL"
   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P00SERAPRO" } )][02]    := "NAO-Saldo no DESTINO NEGATIVO"                           //  M->P00SERAPRO  :=  "NAO-Saldo no DESTINO NEGATIVO"
   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P18ACAO"    } )][02]    := "[SEP112]-Saldo no DESTINO NEGATIVO"                           //  M->P18ACAO     :=  "[SEP112]-Saldo no DESTINO NEGATIVO"
   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P62B2DQNEG" } )][02]    := "S"                           //  P62B2DQNEG-SB2-Destino Saldo Esta Negativo

   FunSys281Fase03ArqTrfAtualiza("POPULAR","ARQTRF","","")
   //////////  carrega rotina para inclusao de registro no arquivo de resultado da transferencia /////////////////
	  Return(.T.)
Endif

If SB2TMP->B2_QEMP < 0
   aARQTRF[aScan( aARQTRF, { |x| x[1] == "CRITICA01"  } )][02]    := "FATAL"                           //  M->CRITICA01   :=  "FATAL"
   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P00SERAPRO" } )][02]    := "NAO-SB2-Empenho na ORIGEM NEGATIVO"                                //  M->P00SERAPRO  :=   "NAO-SB2-Empenho na ORIGEM NEGATIVO"
   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P18ACAO"    } )][02]    := "[SEP114]-SB2 Empenho na ORIGEM NEGATIVO"                           //  M->P18ACAO     :=   "[SEP114]-SB2 Empenho na ORIGEM NEGATIVO"

   //////////  carrega rotina para inclusao de registro no arquivo de resultado da transferencia /////////////////
   FunSys281Fase03ArqTrfAtualiza("POPULAR","ARQTRF","","")
   //////////  carrega rotina para inclusao de registro no arquivo de resultado da transferencia /////////////////
   Return(.T.)
Endif

If SB2TMP->DB2QEMP < 0
   aARQTRF[aScan( aARQTRF, { |x| x[1] == "CRITICA01"  } )][02]    := "FATAL"                           //  M->CRITICA01   :=  "FATAL"
   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P00SERAPRO" } )][02]    := "NAO-Empenho no DESTINO NEGATIVO"                            //  M->P00SERAPRO  :=  "NAO-Empenho no DESTINO NEGATIVO"
   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P18ACAO"    } )][02]    := "[SEP115]-Empenho no DESTINO NEGATIVO"                           //  M->P18ACAO     :=  "[SEP115]-Empenho no DESTINO NEGATIVO"

   //////////  carrega rotina para inclusao de registro no arquivo de resultado da transferencia /////////////////
   FunSys281Fase03ArqTrfAtualiza("POPULAR","ARQTRF","","")
   //////////  carrega rotina para inclusao de registro no arquivo de resultado da transferencia /////////////////
   Return(.T.)
Endif

// Preço Unitario - Valida informaçoes do armazem Origem
If SB2TMP->B2_CM1 <= 0  .AND. ( SB2TMP->B2_QATU - SB2TMP->B2_RESERVA ) > 0  
      aARQTRF[aScan( aARQTRF, { |x| x[1] == "CRITICA01"  } )][02]    := "FATAL"                           //  M->CRITICA01    :=  "FATAL"
      aARQTRF[aScan( aARQTRF, { |x| x[1] == "P00SERAPRO" } )][02]    := "NAO-Custo Unitario na ORIGEM INVALIDO"                                //  M->P00SERAPRO   :=  "NAO-Custo Unitario na ORIGEM INVALIDO"
      aARQTRF[aScan( aARQTRF, { |x| x[1] == "P18ACAO"    } )][02]    := "[SEP116]-Custo Unitario na ORIGEM INVALIDO"                           //  M->P18ACAO      :=  "[SEP116]-Custo Unitario na ORIGEM INVALIDO"

      //////////  carrega rotina para inclusao de registro no arquivo de resultado da transferencia /////////////////
      FunSys281Fase03ArqTrfAtualiza("POPULAR","ARQTRF","","")
      //////////  carrega rotina para inclusao de registro no arquivo de resultado da transferencia /////////////////
      Return(.T.)
Endif

If SB2TMP->DB2CM1 <= 0  .AND. SB2TMP->DB2QATU > 0 
      aARQTRF[aScan( aARQTRF, { |x| x[1] == "CRITICA01"  } )][02]    := "FATAL"                           //  M->CRITICA01    :=  "FATAL"
      aARQTRF[aScan( aARQTRF, { |x| x[1] == "P00SERAPRO" } )][02]    := "NAO-Custo Unitario no DESTINO INVALIDO"                                //  M->P00SERAPRO   :=  "NAO-Custo Unitario no DESTINO INVALIDO"
      aARQTRF[aScan( aARQTRF, { |x| x[1] == "P18ACAO"    } )][02]    := "[SEP117]-Custo Unitario no DESTINO INVALIDO"                           //  M->P18ACAO      :=  "[SEP117]-Custo Unitario no DESTINO INVALIDO"
      aARQTRF[aScan( aARQTRF, { |x| x[1] == "P63B2DCNEG" } )][02]    := "S"                           //  P63B2DCNEG-SB2-Destino Custo Esta Negativo

      //////////  carrega rotina para inclusao de registro no arquivo de resultado da transferencia /////////////////
      FunSys281Fase03ArqTrfAtualiza("POPULAR","ARQTRF","","")
      //////////  carrega rotina para inclusao de registro no arquivo de resultado da transferencia /////////////////
Endif

Return(.F.)



//-------------------------------------------------------------------
/*{Protheus.doc} 
PROCESSA DISPONIBILIDADE DE SALDO MATERIAL, CONSOME SALDO

@author Prima - Paulo Melo
@since: 01/10/2018
@version P11

*/
//-------------------------------------------------------------------
Static Function FunSys261Fase01SaldoDisponivel()


DBSELECTAREA("SD4TMP")  
DBGOTOP()
nENTR:=0
Do While !eof()
			FunSys271Fase02SaldoDisponivel()
			DBSELECTAREA("SD4TMP")  
			dbSkip()
Enddo

Return(NIL)			




//-------------------------------------------------------------------
/*{Protheus.doc} 
PROCESSA DISPONIBILIDADE DE SALDO MATERIAL, CONSOME SALDO

@author Prima - Paulo Melo
@since: 01/10/2018
@version P11

*/
//-------------------------------------------------------------------
Static Function FunSys271Fase02SaldoDisponivel()

Private	QTD1_PossivelPelaTransferencia	:= 0
Private	QTD2_PossivelPeloSB2			        := 0
Private nQtdRealPermitida				          := 0
Private nQtdCalcOpCodigo				           := 0
Private nQtdEfetivaLiberada				        := 0
Private nDiferenca       	  			        := 0

// COM TRATAMENTO DE LABEL RASTRO, LOCALIZACAO
// Posiciona do Armazem de Destino
nSaldoDestino	                         := 0

dbSelectArea("SB2TMP")
dbGotop()

// Posiciona do Armazem de Origem
dbSelectArea("SB2TMP")
dbGotop()
If dbSeek(xFilial("SB2") + SD4TMP->D4_COD + Substr(TMPP01ROTA->OPARMORIG,1,2))
   nSB2_SaldoOrigem   := ( SB2TMP->B2_QATU - SB2TMP->B2_RESERVA )
   nSB2_CustoUnitario := SB2TMP->B2_CM1   // aARQTRF[aScan( aARQTRF, { |x| x[1] == "P15CUSTOME" } )][02]  // SB2TMP->B2_CM1
Else
   nSB2_SaldoOrigem   := 0
   nSB2_CustoUnitario := 0
Endif

_nScPcSaldo	:= SB2TMP->B2_SALPEDI
// Agora calcula a quantidade solicitada pelo componente em funcao do fator de uso / pai
dbSelectArea("SC2")
nQtdCalcOpCodigo	:= nSB2_SaldoOrigem  // (SD4TMP->D4_QTDEORI/SC2->C2_QUANT)*TMPP01ROTA->OPQUANT


// Neste ponto calcula o saldo possivel pela quantidade liberada da transferencia
// Esta é a quantidade que a quantidade transferida pode liberar
QTD1_PossivelPelaTransferencia:= nSB2_SaldoOrigem  // SD4TMP->D4_QTDEORI

// Iremos verificar se tem saldo fisico capaz de atender a quantidade contidade em "QTD1_PossivelPelaTransferencia"
// REGRA BASE NAO ACEITA SALDO NA ORIGEM NEGATIVO
If nSB2_SaldoOrigem < 0
   nQtdRealPermitida	:= 0
Else
   Do Case
   Case nSB2_SaldoOrigem   ==  QTD1_PossivelPelaTransferencia
        nQtdRealPermitida  :=  QTD1_PossivelPelaTransferencia
        nDiferenca         := 0
   Case nSB2_SaldoOrigem   <   QTD1_PossivelPelaTransferencia
        nQtdRealPermitida  :=  nSB2_SaldoOrigem
        nDiferenca         := QTD1_PossivelPelaTransferencia - nSB2_SaldoOrigem
   Case nSB2_SaldoOrigem   >   QTD1_PossivelPelaTransferencia
        nQtdRealPermitida  :=  QTD1_PossivelPelaTransferencia
        nDiferenca         := 0
   Endcase
   nQtdEfetivaLiberada    := nQtdRealPermitida
Endif

// Ate este ponto temos o saldo possivel baseado onde foi levado em consideracao o quantidade ja enviada e o saldo do componente.
// Agora veremos o quanto o usuario solicitou para transferencia em funcao do produto PAI
Do Case
Case nQtdCalcOpCodigo     == nQtdEfetivaLiberada
     nDiferenca       	  := 0 
Case nQtdCalcOpCodigo     <  nQtdEfetivaLiberada
     nQtdEfetivaLiberada  := nQtdCalcOpCodigo
     nDiferenca       	  := 0
//Case nQtdCalcOpCodigo     >  nQtdEfetivaLiberada
//     nQtdEfetivaLiberada  := nQtdRealPermitida     
//     nDiferenca       	  := nQtdCalcOpCodigo - nQtdRealPermitida
Endcase     



/** ------------------------------------------------------------------------------------------
Verica se usuario informou codigo de material e tambem quantidade
------------------------------------------------------------------------------------------ **/
If !Empty(TMPP01ROTA->OPB1_COD) .AND. TMPP01ROTA->SB2QUANT <> 0
   // Neste caso Auto Popula o campo quantidade para envio
  aARQTRF[aScan( aARQTRF, { |x| x[1] == "P12QTENVIA"  } )][02]    := nQtdEfetivaLiberada		 //  TMPP01ROTA->SB2QUANT   // nQtdEfetivaLiberada  //  M->P12QTENVIA       := nQtdEfetivaLiberada			// M->P12QTENVIAR-  *QTD. A TRANSFERIR*
Else
  aARQTRF[aScan( aARQTRF, { |x| x[1] == "P12QTENVIA"  } )][02]    := nQtdEfetivaLiberada		// 0   // nQtdEfetivaLiberada  //  M->P12QTENVIA       := nQtdEfetivaLiberada			// M->P12QTENVIAR-  *QTD. A TRANSFERIR*
Endif

aARQTRF[aScan( aARQTRF, { |x| x[1] == "P00SERAPRO" } )][02]    := ""                           //  M->P00SERAPRO      := ""							// SERA PROCESSADO
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P01ORDEMPR" } )][02]    := SD4TMP->D4_OP                //  M->P01ORDEMPR      := SD4TMP->D4_OP				// M->P01ORDEMPRODUCAO-Ordem Producao
// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P02CODIGO"  } )][02]    := SD4TMP->D4_COD               //  M->P02CODIGO      	:= SD4TMP->D4_COD				// M->P02CODIGO-Codigo
// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P03DESCRIC" } )][02]    := Substr(SB1->B1_DESC,1,50)    //  M->P03DESCRIC      := Substr(SB1->B1_DESC,1,50)	// M->P03DESCRICAO-Descricao
// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P04UM"      } )][02]    := SB1->B1_UM                   //  M->P04UM      		:= SB1->B1_UM					// M->P04UM-UM
// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P05ARMO"    } )][02]    := Substr(TMPP01ROTA->OPARMORIG,1,2)                  //  M->P05ARMO      	:= ArmazOrigem					// M->P05ARMO-Origem
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P06ARMD"    } )][02]    := Substr(TMPP01ROTA->OPARMDEST,1,2)                 //  M->P06ARMD      	:= ArmazDestino					// M->P06ARMD-Destino
// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P21B1RASTR" } )][02]    := SB2TMP->B1_RASTRO                  //  M->P21B1RASTR      := B1RASTRO()					// M->P21B1RASTRO-Rastreabilidade
// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P22B1LOCAL" } )][02]    := SB2TMP->B1_LOCALIZ                 //  M->P22B1LOCAL      := B1LOCALIZ()					// M->P22B1LOCALIZ-Enderecamento


aARQTRF[aScan( aARQTRF, { |x| x[1] == "P11SALDOOR" } )][02]    := SB2TMP->B2_QATU             //  M->P11SALDOOR      := nSB2_SaldoOrigem				// M->P11SALDOORIGESTOQUE-Saldo Atual Origem
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P60SLDREOR" } )][02]    := SB2TMP->B2_RESERVA          //  B2_RESERVA Saldo RESERVADO NA ORIGEM do material

aARQTRF[aScan( aARQTRF, { |x| x[1] == "P10QTDCALC" } )][02]    := 0   // nQtdCalcOpCodigo             //  M->P10QTDCALC      := nQtdCalcOpCodigo				// M->P10QTDCALCULADA-Qtd.Calculada
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P13FALTA"   } )][02]    := 0   // nDiferenca                   //  M->P13FALTA      	:= nDiferenca					// M->P13FALTA-FALTA
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P09TRANSFE" } )][02]    := 0   // SD4TMP->D4_PRIMA01           //  M->P09TRANSFE      := SD4TMP->D4_PRIMA01			// M->P09TRANSFERIDA-Qtde.Em Processo

aARQTRF[aScan( aARQTRF, { |x| x[1] == "P64QTDABAS" } )][02]    := SD4TMP->D4_PRIMA03																							//   P64QTDABAS--D4_PRIMA03. QUANTIDADE JA ABASTECIDA
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P65QTDPROD" } )][02]    := SD4TMP->D4_QTDEORI - SD4TMP->D4_QUANT    //   P65QTDPROD--QUANTIDADE produzida/consumida


aARQTRF[aScan( aARQTRF, { |x| x[1] == "P55EMPTRAN" } )][02]    := 0                            //  M->P55EMPTRAN      := 0 // Em 05/05/2015 Prima ira analisr este recurso mais a frente //   SD4TMP->D4_PRIMA03			// M->P55EMPTRAN-Empenho Enviado ao Processo

aARQTRF[aScan( aARQTRF, { |x| x[1] == "P07QTDORIG" } )][02]    := SD4TMP->D4_QTDEORI           //  M->P07QTDORIG      := SD4TMP->D4_QTDEORI			// M->P07QTDORIGINAL-Empenho Qtd.Original OP
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P08SALDOAP" } )][02]    := SD4TMP->D4_QUANT             //  M->P08SALDOAP      := SD4TMP->D4_QUANT			// M->P08SALDOAPRODUZIR-Qtd.a Produzir
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P14SCPCSAL" } )][02]    := _nScPcSaldo                  //  M->P14SCPCSAL      := _nScPcSaldo					// M->P14SCPCSALDO-Solic./Ped.Compr
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P15CUSTOME" } )][02]    := nSB2_CustoUnitario           //  M->P15CUSTOME      := nSB2_CustoUnitario			// M->P15CUSTOMEDIO-Custo Medio

aARQTRF[aScan( aARQTRF, { |x| x[1] == "P16SALDODE" } )][02]    := SB2TMP->DB2QATU                //  M->P16SALDODE      := nSaldoDestino				// M->P16SALDODESTESTOQUE-Saldo Atual Destino
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P61SLDREDE" } )][02]    := SB2TMP->DB2RESERVA             //  B2_RESERVA Saldo RESERVADO NO DESTINO do material


// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P17LOCORIG" } )][02]    := PB10010M(SD4TMP->D4_COD , Substr(TMPP01ROTA->OPARMORIG,1,2))    //  M->P17LOCORIG      := PB10010M(SD4TMP->D4_COD , ArmazOrigem)	// M->P17LOCORIGEMACAO-Localizacao Origem
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P23TIPO"    } )][02]    := SB2TMP->B1_TIPO              //  M->P23TIPO      	:= SB2TMP->B1_TIPO				// M->P23TIPO-Tipo Material
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P24NOMETIP" } )][02]    := POSICIONE("SX5",1,xFILIAL("SX5")+"02"+SB2TMP->B1_TIPO,"X5_DESCRI")    //  M->P24NOMETIP      := POSICIONE("SX5",1,xFILIAL("SX5")+"02"+SB2TMP->B1_TIPO,"X5_DESCRI")	// M->P24NOMETIPO-Descricao Tipo
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P25GRUPO"   } )][02]    := SB2TMP->B1_GRUPO             //  M->P25GRUPO      	:= SB2TMP->B1_GRUPO				// M->P25GRUPO-Grupo Material
///aARQTRF[aScan( aARQTRF, { |x| x[1] == "P26NOMEGRP" } )][02]    := POSICIONE('SBM',1,xFILIAL('SBM')+SB2TMP->B1_GRUPO,"BM_DESC")    //  M->P26NOMEGRP      := POSICIONE('SBM',1,xFILIAL('SBM')+SB2TMP->B1_GRUPO,"BM_DESC")	// M->P26NOMEGRP-Descricao grupo
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P18ACAO"    } )][02]    := ""                           //  M->P18ACAO      	:= ""							// M->P18ACAO-Descrição da Ação

aARQTRF[aScan( aARQTRF, { |x| x[1] == "P62B2DQNEG" } )][02]    := ""                           //  M->P18ACAO      	:= ""							// M->P62B2DQNEG-SB2-Destino Saldo Esta Negativo
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P63B2DCNEG" } )][02]    := ""                           //  M->P18ACAO      	:= ""							// M->P63B2DCNEG-SB2-Destino Custo Esta Negativo

aARQTRF[aScan( aARQTRF, { |x| x[1] == "P19D4TRT"   } )][02]    := ""  // SD4TMP->D4_TRT               //  M->P19D4TRT      	:= SD4TMP->D4_TRT				// M->P19D4TRT-Repeticao Componente
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P20ARMORG"  } )][02]    := ""  // SD4TMP->D4_PRIMA02           //  M->P20ARMORG      	:= SD4TMP->D4_PRIMA02			// M->P20ARMORG-ArmazemOrigem
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P27SQUEN"   } )][02]    := ""                           //  M->P27SQUEN      	:= "" 							// M->P27SQUEN-Sequencia do Registro
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P28CHAVE"   } )][02]    := ""                           //  M->P28CHAVE        := ""							// M->P28CHAVE-Chave do Registro - "IN" + StrZero(nContador,5) + STRZERO(nDate + nTime + RECNO() + XXP->XXP_TOTAL,10)
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P33DEL"     } )][02]    := ""                           //  M->P33DEL          := ""
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P29B8SALDO" } )][02]    := SB2TMP->B8_SALDO             //  M->P29B8SALDO		:= SB2TMP->B8_SALDO
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P30BFQUANT" } )][02]    := SB2TMP->BF_QUANT             //  M->P30BFQUANT		:= SB2TMP->BF_QUANT     
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P31DB8SALD" } )][02]    := SB2TMP->DB8SALDO             //  M->P31DB8SALD		:= SB2TMP->DB8SALDO
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P32DBFQUAN" } )][02]    := SB2TMP->DBFQUANT             //  M->P32DBFQUAN		:= SB2TMP->DBFQUANT          

// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P43TMENTRA" } )][02]    := Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00121") ) )     //  M->P43TMENTRA     := PRIMA12ROT_Rota->PAR_A00121      //PAR_A00121 	     // TM-Codigo do tipo de Movimento de Entrada
// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P44TMSAIDA" } )][02]    := Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00122") ) )     //  M->P44TMSAIDA     := PRIMA12ROT_Rota->PAR_A00122      //PAR_A00122 	    // TM-Codigo do tipo de Movimento de Saida
// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P45SD3ENTR" } )][02]    := Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00118") ) )     //  M->P45SD3ENTR     := PRIMA12ROT_Rota->PAR_A00118      //PAR_A00118        // SD3-Gera Movimento Entrada S/N
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P46SD3SAID" } )][02]    := Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00117") ) )     //  M->P46SD3SAID     := PRIMA12ROT_Rota->PAR_A00117      //PAR_A00117 		   // SD3-Gera Movimento Saida S/N
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P47SD3PREF" } )][02]    := Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00119") ) )     //  M->P47SD3PREF     := PRIMA12ROT_Rota->PAR_A00119      //PAR_A00119		      // SD3-Movimentos-Rastreabilidade-Grava Prefixo da movimentacao na tabela S/N"
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P48SD3FIEL" } )][02]    := Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00120") ) )     //  M->P48SD3FIEL     := PRIMA12ROT_Rota->PAR_A00120      //PAR_A00120  		    // SD3-Movimentos-Rastreabilidade-Nome do campo contera Prefixo (Tamanho minimo 60 Caracter)

aARQTRF[aScan( aARQTRF, { |x| x[1] == "P40TRFOK"   } )][02]    := ""                           //  M->P40TRFOK       := ""    // Transferencia do registro foi bem sucedida, contera S/N  
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P41TRFERRO" } )][02]    := ""                           //  M->P41TRFERRO     := ""    // Descricao do erro ocorrido na transferencia
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P42EMPETRF" } )][02]    := Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00114") ) )   //  M->P42EMPETRF     := PRIMA12ROT_Rota->PAR_A00114      // "N"     // {"PAR_A00114" 			,{"T=" + "Baixar todo saldo empenhado do material","P=" + "Baixa proporcional ao saldo transferido do material"  }})
aARQTRF[aScan( aARQTRF, { |x| x[1] == "CRITICA01"  } )][02]    := ""                           //  M->CRITICA01		:= ""

//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P49SB2SLDE" } )][02]    := Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00112") ) )     //  	 M->P49SB2SLDE     := PRIMA12ROT_Rota->PAR_A00112      //PAR_A00112 // ORIGEM ARMAZEM  BAIXAR SB2-SALDO para processamento de transferencia, contera S/N
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P50SB2EMPE" } )][02]    := Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00113") ) )     //  	 M->P50SB2EMPE     := PRIMA12ROT_Rota->PAR_A00113      //PAR_A00113 // ORIGEM ARMAZEM  BAIXAR SB2-EMPENHO para processamento de transferencia, contera S/N
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P51SB8SLDE" } )][02]    := IIF(SB2TMP->B1_RASTRO="N","N",Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00123") ) ))     //  	 M->P51SB8SLDE     := PRIMA12ROT_Rota->PAR_A00123      //PAR_A00123 // ORIGEM ARMAZEM  BAIXAR SB8-SALDO para processamento de transferencia, contera S/N
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P52SB8EMPE" } )][02]    := IIF(SB2TMP->B1_RASTRO="N","N",Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00124") ) ))     //  	 M->P52SB8EMPE     := PRIMA12ROT_Rota->PAR_A00124      //PAR_A00124 // ORIGEM ARMAZEM  BAIXAR SB8-EMPENHO para processamento de transferencia, contera S/N
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P53SBFSLDE" } )][02]    := IIF(SB2TMP->B1_LOCALIZ="N","N",Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00127") ) ))     //  	 M->P53SBFSLDE     := PRIMA12ROT_Rota->PAR_A00127      //PAR_A00127 // ORIGEM ARMAZEM  BAIXAR SBF-SALDO para processamento de transferencia, contera S/N
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P54SBFEMPE" } )][02]    := IIF(SB2TMP->B1_LOCALIZ="N","N",Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00128") ) ))     //  	 M->P54SBFEMPE     := PRIMA12ROT_Rota->PAR_A00128      //PAR_A00128 // ORIGEM ARMAZEM  BAIXAR SBF-EMPENHO para processamento de transferencia, contera S/N

//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P34SB2SLDE" } )][02]    := Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00115") ) )     //  	 M->P34SB2SLDE     := PRIMA12ROT_Rota->PAR_A00115      //PAR_A00115    // DESTINO Transfere SB2-SALDO para processamento de transferencia, contera S/N
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P35SB2EMPE" } )][02]    := Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00116") ) )     //  	 M->P35SB2EMPE     := PRIMA12ROT_Rota->PAR_A00116      //PAR_A00116    // DESTINOTransfere SB2-EMPENHO para processamento de transferencia, contera S/N  
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P36SB8SLDE" } )][02]    := IIF(SB2TMP->B1_RASTRO="N","N",Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00125") ) ))     //  	 M->P36SB8SLDE     := PRIMA12ROT_Rota->PAR_A00125      //PAR_A00125    // DESTINO Transfere SB8-SALDO para processamento de transferencia, contera S/N  
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P37SB8EMPE" } )][02]    := IIF(SB2TMP->B1_RASTRO="N","N",Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00126") ) ))     //  	 M->P37SB8EMPE     := PRIMA12ROT_Rota->PAR_A00126      //PAR_A00126    // DESTINO Transfere SB8-EMPENHO para processamento de transferencia, contera S/N  
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P38SBFSLDE" } )][02]    := IIF(SB2TMP->B1_LOCALIZ="N","N",Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00129") ) ))     //  	 M->P38SBFSLDE     := PRIMA12ROT_Rota->PAR_A00129      //PAR_A00129    // DESTINO Transfere SBF-SALDO para processamento de transferencia, contera S/N
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P39SBFEMPE" } )][02]    := IIF(SB2TMP->B1_LOCALIZ="N","N",Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00130") ) ))     //  	 M->P39SBFEMPE     := PRIMA12ROT_Rota->PAR_A00130      //PAR_A00130    // DESTINO Transfere SBF-EMPENHO para processamento de transferencia, contera S/N  

//////  201810130- PRIMA  ATENÇÃO O BLOCO ABAIXO TEVE COMPLEMENTO ACIMA

aARQTRF[aScan( aARQTRF, { |x| x[1] == "P13FALTA"    } )][02]    := nDiferenca           // M->P13FALTA      	:= nDiferenca					// M->P13FALTA-FALTA
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P00SERAPRO"  } )][02]    := IIF(nDiferenca=0,"SIM-Saldo Disponivel","SIM-Saldo Parcial")   // M->P00SERAPRO       := IIF(nDiferenca=0,"SIM-Saldo Disponivel","SIM-Saldo Parcial")
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P18ACAO"     } )][02]    := IIF(nDiferenca=0,"[SEP103]-SIM-Saldo Disponivel. Existe saldo total para atendimento","[SEP103]-SIM-Saldo Parcial. Saldo parcial para atendimento")    //  M->P18ACAO     	    := IIF(nDiferenca=0,"[SEP103]-SIM-Saldo Disponivel. Existe saldo total para atendimento","[SEP103]-SIM-Saldo Parcial. Saldo parcial para atendimento")  
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P40TRFOK"    } )][02]    := ""  //  M->P40TRFOK        := ""     // Transferencia do registro foi bem sucedida, contera S/N  
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P41TRFERRO"  } )][02]    := ""  //  M->P41TRFERRO      := ""     // Descricao do erro ocorrido na transferencia  
//aARQTRF[aScan( aARQTRF, { |x| x[1] == "P42EMPETRF"  } )][02]    := Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00114") ) )  //  M->P42EMPETRF      := PRIMA12ROT_Rota->PAR_A00114      // "N"     // {"PAR_A00114" 			,{"T=" + "Baixar todo saldo empenhado do material","P=" + "Baixa proporcional ao saldo transferido do material"  }})     // "N"     // M->P42EMPETRF -Transfere apenas empenho, contera S/N




// Prima 20181017 correção para Nitere. mais a frente deve ser estruturada a função
// Trata o campo P12QTENVIA
aARQTRF[aScan( aARQTRF, { |x| x[1] == "P12QTENVIA" } )][02]    := SD4TMP->D4_QUANT    //  0   // nQtdEfetivaLiberada          //  M->P12QTENVIA      := nQtdEfetivaLiberada			// M->P12QTENVIAR-  *QTD. A TRANSFERIR*

// Agora verifica se P12QTENVIA é maior que o saldo origem
// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P11SALDOOR" } )][02]    := SB2TMP->B2_QATU             //  M->P11SALDOOR      := nSB2_SaldoOrigem				// M->P11SALDOORIGESTOQUE-Saldo Atual Origem
If SD4TMP->D4_QUANT > SB2TMP->B2_QATU 
   aARQTRF[aScan( aARQTRF, { |x| x[1] == "P12QTENVIA" } )][02]    := SB2TMP->B2_QATU    //  0   // nQtdEfetivaLiberada          //  M->P12QTENVIA      := nQtdEfetivaLiberada			// M->P12QTENVIAR-  *QTD. A TRANSFERIR*
Endif


//////////  carrega rotina para inclusao de registro no arquivo de resultado da transferencia /////////////////
FunSys281Fase03ArqTrfAtualiza("POPULAR","ARQTRF","","")
//////////  carrega rotina para inclusao de registro no arquivo de resultado da transferencia /////////////////

Return()








//-------------------------------------------------------------------
/*{Protheus.doc} 
PROCESSA DISPONIBILIDADE DE SALDO MATERIAL, CONSOME SALDO

@author Prima - Paulo Melo
@since: 01/10/2018
@version P11

*/
//-------------------------------------------------------------------
Static Function FunSys281Fase03ArqTrfAtualiza()

// GERA ID
cTime := TIME() // Resultado: 10:37:17
cHora := SUBSTR(cTime, 1, 2) // Resultado: 10
cMinutos := SUBSTR(cTime, 4, 2) // Resultado: 37
cSegundos := SUBSTR(cTime, 7, 2) // Resultado: 17
nTime := Val(cHora) + Val(cMinutos) + Val(cSegundos)
nDate := Val(DTOS(DATE()))

dbSelectArea("ARQTRF")
dbGotop()
ARQTRF->(RECLOCK("ARQTRF",.T.))

// Replace ARQTRF->A1B0VERSAO			With PRIMA12ROT_Rota->A1B0VERSAO

// Replace ARQTRF->A1B0A2TIPO			With PRIMA12ROT_Rota->A1B0A2TIPO
// Replace ARQTRF->A1B0REGRAM			With PRIMA12ROT_Rota->A1B0REGRAM   

// Replace ARQTRF->MRG_A00199     With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P02CODIGO"  } )][02],aARQTRF[aScan( aARQTRF, { |x| x[1] == "P05ARMO"    } )][02])   // MRG_A00195 - Tratamento de Endere?o Alternativo para clientes que n?o utilizam controle localiza??o Protheus
//Replace ARQTRF->MRG_A00199     With Upper(AllTrim(U_KF1AA04A("F200",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "MRG_A00199") ) ) 
Replace ARQTRF->SA1RECNO        With  aARQTRF[aScan( aARQTRF, { |x| x[1] == "SA1RECNO"   } )][02]   //   SA1- Numero do Registro   
Replace ARQTRF->SA2RECNO        With  aARQTRF[aScan( aARQTRF, { |x| x[1] == "SA2RECNO"   } )][02]   //   SA2- Numero do Registro   
Replace ARQTRF->SB1RECNO        With  aARQTRF[aScan( aARQTRF, { |x| x[1] == "SB1RECNO"   } )][02]   //   SB1- Numero do Registro
Replace ARQTRF->SB2RECNOOR      With  aARQTRF[aScan( aARQTRF, { |x| x[1] == "SB2RECNOOR" } )][02]   //   SB2- Numero do Registro Armazem Origem
Replace ARQTRF->SB2RECNODE      With  aARQTRF[aScan( aARQTRF, { |x| x[1] == "SB2RECNODE" } )][02]   //   SB2- Numero do Registro Armazem destino
Replace ARQTRF->SB8RECNOOR      With  aARQTRF[aScan( aARQTRF, { |x| x[1] == "SB8RECNOOR" } )][02]   //   SB8- Numero do Registro Armazem Origem
Replace ARQTRF->SB8RECNODE      With  aARQTRF[aScan( aARQTRF, { |x| x[1] == "SB8RECNODE" } )][02]   //   SB8- Numero do Registro Armazem destino
Replace ARQTRF->SBFRECNOOR      With  aARQTRF[aScan( aARQTRF, { |x| x[1] == "SBFRECNOOR" } )][02]   //   SBF- Numero do Registro Armazem Origem
Replace ARQTRF->SBFRECNODE      With  aARQTRF[aScan( aARQTRF, { |x| x[1] == "SBFRECNODE" } )][02]   //   SBF- Numero do Registro Armazem destino
Replace ARQTRF->SBCRECNO        With  aARQTRF[aScan( aARQTRF, { |x| x[1] == "SBCRECNO"   } )][02]   //   SBC- Numero do Registro
Replace ARQTRF->SD4RECNO        With  aARQTRF[aScan( aARQTRF, { |x| x[1] == "SD4RECNO"   } )][02]   //   SD4- Numero do Registro
Replace ARQTRF->SC1RECNO        With  aARQTRF[aScan( aARQTRF, { |x| x[1] == "SC1RECNO"   } )][02]   //   SC1- Numero do Registro   
Replace ARQTRF->SC2RECNO        With  aARQTRF[aScan( aARQTRF, { |x| x[1] == "SC2RECNO"   } )][02]   //   SC2- Numero do Registro   
Replace ARQTRF->SC7RECNO        With  aARQTRF[aScan( aARQTRF, { |x| x[1] == "SC7RECNO"   } )][02]   //   SC7- Numero do Registro   
Replace ARQTRF->P00SERAPRO      With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P00SERAPRO" } )][02]    //  M->P00SERAPRO      // SERA PROCESSADO
Replace ARQTRF->P01ORDEMPR      With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P01ORDEMPR" } )][02]    //   M->P01ORDEMPR      // P01ORDEMPRODUCAO-Ordem Producao
Replace ARQTRF->P02CODIGO       With SD4TMP->D4_COD	// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P02CODIGO"  } )][02]    //   M->P02CODIGO      	// P02CODIGO-Codigo
Replace ARQTRF->P03DESCRIC      With SD4TMP->B1_DESC 																																															// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P03DESCRIC" } )][02]    //   M->P03DESCRIC      // P03DESCRICAO-Descricao
Replace ARQTRF->P04UM      	    With SD4TMP->B1_UM																																																		// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P04UM"      } )][02]    //   M->P04UM           // P04UM-UM
Replace ARQTRF->P05ARMO         With Substr(TMPP01ROTA->OPARMORIG,1,2)																														// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P05ARMO"    } )][02]    //   M->P05ARMO			// P05ARMO-Origem
Replace ARQTRF->P06ARMD         With Substr(TMPP01ROTA->OPARMDEST,1,2)																														// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P06ARMD"    } )][02]    //   M->P06ARMD         // P06ARMD-Destino
Replace ARQTRF->P12QTENVIA      With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P12QTENVIA" } )][02]    //   M->P12QTENVIA      // P12QTENVIAR-  *QTD. A TRANSFERIR*
Replace ARQTRF->P11SALDOOR      With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P11SALDOOR" } )][02]    //   M->P11SALDOOR      // P11SALDOORIGESTOQUE-Saldo Atual Origem
Replace ARQTRF->P60SLDREOR      With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P60SLDREOR" } )][02]    //   M->P60SLDREOR      // B2_RESERVA Saldo RESERVADO NA ORIGEM do material
Replace ARQTRF->P61SLDREDE      With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P61SLDREDE" } )][02]    //   M->P60SLDREOR      // B2_RESERVA Saldo RESERVADO NO DESTINO do material
Replace ARQTRF->P10QTDCALC      With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P10QTDCALC" } )][02]    //   M->P10QTDCALC      // P10QTDCALCULADA-Qtd.Calculada
Replace ARQTRF->P13FALTA        With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P13FALTA"   } )][02]    //   M->P13FALTA     	// P13FALTA-FALTA
Replace ARQTRF->P09TRANSFE      With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P09TRANSFE" } )][02]    //   M->P09TRANSFE      // P09TRANSFERIDA-Qtde.Em Processo
Replace ARQTRF->P64QTDABAS      With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P64QTDABAS" } )][02]    //   M->P64QTDABAS      // P64QTDABAS--D4_PRIMA03. QUANTIDADE JA ABASTECIDA
Replace ARQTRF->P65QTDPROD      With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P65QTDPROD" } )][02]    //   M->P65QTDPROD      // P65QTDPROD--QUANTIDADE produzida/consumida
Replace ARQTRF->P55EMPTRAN      With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P55EMPTRAN" } )][02]    //   M->P55EMPTRAN      // P55EMPTRAN-Empenho Enviado ao Processo   
Replace ARQTRF->P07QTDORIG      With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P07QTDORIG" } )][02]    //   M->P07QTDORIG      // P07QTDORIGINAL-Qtd.Origem
Replace ARQTRF->P08SALDOAP      With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P08SALDOAP" } )][02]    //   M->P08SALDOAP      // P08SALDOAPRODUZIR-Qtd.a Produzir
Replace ARQTRF->P14SCPCSAL      With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P14SCPCSAL" } )][02]    //   M->P14SCPCSAL      // P14SCPCSALDO-Solic./Ped.Compr
Replace ARQTRF->P15CUSTOME      With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P15CUSTOME" } )][02]    //   M->P15CUSTOME      // P15CUSTOMEDIO-Custo Medio
Replace ARQTRF->P16SALDODE      With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P16SALDODE" } )][02]    //   M->P16SALDODE      // P16SALDODESTESTOQUE-Saldo Atual Destino
Replace ARQTRF->P17LOCORIG      With PB10010M(SD4TMP->D4_COD , Substr(TMPP01ROTA->OPARMORIG,1,2)) 				// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P17LOCORIG" } )][02]    //   M->P17LOCORIG      // P17LOCORIGEMACAO-Localizacao Origem
Replace ARQTRF->P23TIPO         With SD4TMP->B1_TIPO																																																// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P23TIPO"    } )][02]    //   M->P23TIPO         // P23TIPO-Tipo Material
Replace ARQTRF->P24NOMETIP      With SD4TMP->TIPODESC																																															//	aARQTRF[aScan( aARQTRF, { |x| x[1] == "P24NOMETIP" } )][02]    //   M->P24NOMETIP      // P24NOMETIPO-Descricao Tipo
Replace ARQTRF->P25GRUPO        With SD4TMP->B1_GRUPO																																															// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P25GRUPO"   } )][02]    //   M->P25GRUPO        // P25GRUPO-Grupo Material
Replace ARQTRF->P26NOMEGRP      With SD4TMP->GRUPOESC																																															// aARQTRF[aScan( aARQTRF, { |x| x[1] == "P26NOMEGRP" } )][02]    //   M->P26NOMEGRP      // P26NOMEGRP-Descricao grupo
Replace ARQTRF->P18ACAO         With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P18ACAO"    } )][02]    //   M->P18ACAO         // P18ACAO-Descrição da Ação
Replace ARQTRF->P19D4TRT        With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P19D4TRT"   } )][02]    //   M->P19D4TRT        // P19D4TRT-Repeticao Componente
Replace ARQTRF->P20ARMORG       With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P20ARMORG"  } )][02]    //   M->P20ARMORG       // P20ARMORG-ArmazemOrigem
Replace ARQTRF->P29B8SALDO      With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P29B8SALDO" } )][02]    //   M->P29B8SALDO	      // Saldo Lote almox Origem
Replace ARQTRF->P30BFQUANT      With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P30BFQUANT" } )][02]    //   M->P30BFQUANT	       // Saldo Localizacao Origem
Replace ARQTRF->P31DB8SALD      With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P31DB8SALD" } )][02]    //   M->P31DB8SALD	      // Saldo Lote almox Destino
Replace ARQTRF->P32DBFQUAN	     With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P32DBFQUAN" } )][02]    //   M->P32DBFQUAN	      // Saldo Localizacao Destino
Replace ARQTRF->P33DEL          With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P33DEL"     } )][02]    //   M->P33DEL       // P33DEL-Informa se o registro D_E_L_E_T_ para processamento de transferencia, contera DEL 
Replace ARQTRF->P40TRFOK        With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P40TRFOK"   } )][02]    //   M->P40TRFOK        //P40TRFOK     // Transferencia do registro foi bem sucedida, contera S/N
Replace ARQTRF->P41TRFERRO      With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P41TRFERRO" } )][02]    //   M->P41TRFERRO     // Descricao do erro ocorrido na transferencia
// valida prima Replace ARQTRF->P42EMPETRF      With Upper(AllTrim(U_KF1AA04A("F201",cTab1MenuUser->ZKA_PROCIL,cTab1MenuUser->ZKA_PROCIC, "PAR_A00114") ) )   //  aARQTRF[aScan( aARQTRF, { |x| x[1] == "P42EMPETRF" } )][02]    //   M->P42EMPETRF     // PAR_A00114" 			,{"T=" + "Baixar todo saldo empenhado do material","P=" + "Baixa proporcional ao saldo transferido do material"  }})
Replace ARQTRF->CRITICA01	      With aARQTRF[aScan( aARQTRF, { |x| x[1] == "CRITICA01"  } )][02]    //   M->CRITICA01	// Tratamento de critica FATAL
Replace ARQTRF->P62B2DQNEG      With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P62B2DQNEG"    } )][02] //   P62B2DQNEG-SB2-Destino Saldo Esta Negativo
Replace ARQTRF->P63B2DCNEG      With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P63B2DCNEG"    } )][02] //   P63B2DCNEG-SB2-Destino Custo Esta Negativo
Replace ARQTRF->P64QTDABAS      With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P64QTDABAS"    } )][02] //   P64QTDABAS--D4_PRIMA03. QUANTIDADE JA ABASTECIDA
Replace ARQTRF->P65QTDPROD     	With aARQTRF[aScan( aARQTRF, { |x| x[1] == "P65QTDPROD"    } )][02] //   P65QTDPROD--QUANTIDADE produzida/consumida


Replace ARQTRF->P21B1RASTR      With   "N"       
Replace ARQTRF->P22B1LOCAL      With   "N"       
Replace ARQTRF->P34SB2SLDE    	 With   "S"       
Replace ARQTRF->P35SB2EMPE    	 With   "N"       
Replace ARQTRF->P36SB8SLDE      With   "N"      
Replace ARQTRF->P37SB8EMPE      With   "N"      
Replace ARQTRF->P38SBFSLDE      With   "N"      
Replace ARQTRF->P39SBFEMPE      With   "N"      
Replace ARQTRF->P43TMENTRA      With   "499"					
Replace ARQTRF->P44TMSAIDA      With   "999"  			
Replace ARQTRF->P45SD3ENTR      With   "S"       
Replace ARQTRF->P46SD3SAID      With   "S"       
Replace ARQTRF->P47SD3PREF      With   "N"       
Replace ARQTRF->P48SD3FIEL      With   "N"       
Replace ARQTRF->P49SB2SLDE      With   "S"       
Replace ARQTRF->P50SB2EMPE      With   "N"       
Replace ARQTRF->P51SB8SLDE      With   "N"       
Replace ARQTRF->P52SB8EMPE      With   "N"       
Replace ARQTRF->P53SBFSLDE      With   "N"       
Replace ARQTRF->P54SBFEMPE      With   "N"       
Replace ARQTRF->MATCUSTO        With   "N"       

ARQTRF->(MSUNLOCK())

ARQTRF->(RECLOCK("ARQTRF",.F.))
Replace ARQTRF->P27SQUEN        With RECNO()      	// P27SQUEN-Sequencia do Registro
Replace ARQTRF->P28CHAVE        With StrZero(ARQTRF->P27SQUEN,5) + STRZERO(nDate + nTime + RECNO(),10 )
ARQTRF->(MSUNLOCK())

//-----------------------------------------------------------------------------------------------------------------
//Inicio Processo para limpar aARQTRF para proximo registro. Isto é necessario para não contaminar proximo registro
For lpm := 1 To Len(aARQTRF)
    aARQTRF[lpm][02] := Nil
Next lpm    
//-----------------------------------------------------------------------------------------------------------------*/

Return NIL


/** ------------------------------------------------------------------------------------------
{Protheus.doc} PB10010M
WorkProcess - Retorna etiqueta de endereços
@param: 
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  P01A
@Uso: 
------------------------------------------------------------------------------------------ **/
Static Function PB10010M(_P02CODIGO,_cAlmox)

Local _LocEndereco	:= " "

Return(_LocEndereco)










/** ------------------------------------------------------------------------------------------
{Protheus.doc} Fun100ParamBox

@param: Nil
@author: Prima projetos - Paulo Melo
@since: 03/10/2017
@version:  1.1
@Uso: captura via função ParamBox parametros para carga de dados da rotina Sql
aParametros : Array contendo os parâmetros


 
------------------------------------------------------------------------------------------ **/
Static Function Fun100ParamBox()

	Local lRetParamBox					:= .F.
	Local	nMV_PAR										:= 0		
	Local aParamBox 							:= {}
	Local aRet 												:= {}
	Local aParam											:= {}
						
	Private cTitulo								:= "USE INFORMAÇÕES OPCIONAIS ABAIXO COMO FILTRO DOS RESULTADOS"


///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Trata Campos a serem exibidos em função do processo em execução																																																											//	
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//						   													01-RESULTADO	,02-RESULTADO	,03-CampoDataBase,04-DataBaseUso,05-ParamBoxUso,06-ParamBoxOrdem,07-BrowseUso,08-BrowseOrdem,09-CampoGrupo,10-CampoPasta,11-PodeAlterar,12-PodeVisualizar,13-04-Tipo																																									,14/05-Tamanho																																					,15/06-Decimal																																					,16/07-Picture																																						,17/08-Descrição																																				,18/09-F3																																						,19/10-RESERVADO					,20/11-COMBOBOX																																																																																				,21-1-Get 2-Cbox			,22-Cbox Tamanho     ,23-REGRA CAMPO RESULTADO GRAVAR                                                           ,24-BrowserFiltro    ,25-RESERVADO        ,26-RESERVADO        ,27-RESERVADO        ,28-RESERVADO        ,29-RESERVADO        ,30-RESERVADO        ,31-RESERVADO        

AADD(a15Dicionario,{		NIL 								,""  									,"OPARMORIG"								,"S"       				,"N"           ,"070" 										,"N"      			,"0001" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B2_LOCAL"		,"X3_TIPO")																	,GetSx3Cache("B2_LOCAL"	,"X3_TAMANHO")												,GetSx3Cache("B2_LOCAL"	,"X3_DECIMAL")					 							,GetSx3Cache("B2_LOCAL"	,"X3_PICTURE")														,"Origem Armaz material"																												,GetSx3Cache("B2_LOCAL"	,"X3_F3")														, NIL                ,{}																																																																																																,"1"															,NIL																	,"SB1->B2_LOCAL"																																																																									,"S"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 																				          
AADD(a15Dicionario,{		NIL 								,""  									,"OPARMDEST"								,"S"       				,"N"           ,"070" 										,"N"      			,"0001" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B2_LOCAL"		,"X3_TIPO")																	,GetSx3Cache("B2_LOCAL"	,"X3_TAMANHO")												,GetSx3Cache("B2_LOCAL"	,"X3_DECIMAL")					 							,GetSx3Cache("B2_LOCAL"	,"X3_PICTURE")														,"Destino Armaz.Processo"																											,GetSx3Cache("B2_LOCAL"	,"X3_F3")														, NIL                ,{}																																																																																																,"1"															,NIL																	,"SB1->B2_LOCAL"																																																																									,"S"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 																				          

AADD(a15Dicionario,{		NIL 								,""  									,"OPNUMERO"						,"S"       				,"N"           ,"070" 										,"N"      			,"0001" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("D4_OP"		,"X3_TIPO")																			,GetSx3Cache("D4_OP"	,"X3_TAMANHO")																,GetSx3Cache("D4_OP"	,"X3_DECIMAL")					 										,GetSx3Cache("D4_OP"	,"X3_PICTURE")																	,GetSx3Cache("D4_OP"	,"X3_DESCRIC") 																,GetSx3Cache("D4_OP"	,"X3_F3")																	, NIL                ,{}																																																																																																,"1"															,NIL																	,"SD4->D4_OP"																																																																									,"S"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 																				          
AADD(a15Dicionario,{		NIL 								,""  									,"OPB1_COD"						,"S"       				,"N"           ,"070" 										,"N"      			,"0001" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B1_COD"		,"X3_TIPO")																		,GetSx3Cache("B1_COD"	,"X3_TAMANHO")															,GetSx3Cache("B1_COD"	,"X3_DECIMAL")					 									,GetSx3Cache("B1_COD"	,"X3_PICTURE")																,GetSx3Cache("B1_COD"	,"X3_DESCRIC") 															,GetSx3Cache("B1_COD"	,"X3_F3")																, NIL                ,{}																																																																																																,"1"															,NIL																	,"SB1->B1_COD"																																																																									,"S"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 																				          
AADD(a15Dicionario,{		NIL 								,""  									,"OPNIVEL"							,"S"       				,"S"           ,"001" 										,"N"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,"C"																																																,001																														 													  	,000																																 														,""																																	 															,"OP Nivel Transferencia"																											,""																												 															, NIL                ,{"0=NÃO DEFINIDO","1=Ordem Produção Completa","2=Apenas Ordem Produção Informada","3=Item da Ordem Produção"}						,"2"															,100																	,NIL																																																																																							,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
//   AADD(a15Dicionario,{		NIL 								,""  									,"OPQUANT"			 			,"S"       				,"N"           ,"070" 										,"N"      			,"0001" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("C2_QUANT"		,"X3_TIPO")																,GetSx3Cache("C2_QUANT"	,"X3_TAMANHO")													,GetSx3Cache("C2_QUANT"	,"X3_DECIMAL")					 							,GetSx3Cache("C2_QUANT"	,"X3_PICTURE")														,GetSx3Cache("C2_QUANT"	,"X3_DESCRIC") 													,GetSx3Cache("C2_QUANT"	,"X3_F3")														, NIL                ,{}																																																																																																,"1"															,NIL																	,"SC2->C2_QUANT"																																																																									,"S"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 																				          
//   AADD(a15Dicionario,{		NIL 								,""  									,"B1_TIPO"							,"S"       				,"N"           ,"070" 										,"N"      			,"0001" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B1_TIPO"		,"X3_TIPO")																	,GetSx3Cache("B1_TIPO"	,"X3_TAMANHO")														,GetSx3Cache("B1_TIPO"	,"X3_DECIMAL")					 								,GetSx3Cache("B1_TIPO"	,"X3_PICTURE")															,GetSx3Cache("B1_TIPO"	,"X3_DESCRIC") 														,GetSx3Cache("B1_TIPO"	,"X3_F3")															, NIL                ,{}																																																																																																,"1"															,NIL																	,"SB1->B1_TIPO"																																																																									,"S"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 																				          
//   AADD(a15Dicionario,{		NIL 								,""  									,"B1_GRUPO"						,"S"       				,"N"           ,"070" 										,"N"      			,"0001" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B1_GRUPO"		,"X3_TIPO")																,GetSx3Cache("B1_GRUPO"	,"X3_TAMANHO")													,GetSx3Cache("B1_GRUPO"	,"X3_DECIMAL")					 							,GetSx3Cache("B1_GRUPO"	,"X3_PICTURE")														,GetSx3Cache("B1_GRUPO"	,"X3_DESCRIC") 													,GetSx3Cache("B1_GRUPO"	,"X3_F3")														, NIL                ,{}																																																																																																,"1"															,NIL																	,"SB1->B1_GRUPO"																																																																									,"S"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 																				          

AADD(aParam,Space(2))					// OPARMORIG
AADD(aParam,Space(2))					// OPARMDEST
AADD(aParam,Space(11))				// OPNUMERO
AADD(aParam,"1=Ordem Produção Completa") //        "1=Ordem Produção Completa")										// OPNIVEL


/////////////////////////////////////////////////
// 05-ParamBoxUso,06-ParamBoxOrdem,            //
//////////////////////////////////////////////// 					
a11ParamBoxUsoFuncao		:= {"OPARMORIG", "OPARMDEST", "OPNUMERO","OPNIVEL"    }		// , "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "",      }

///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Ordena os campos ParamBox em função do Array a11ParamBoxUsoFuncao																																																									//
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
For nLkoNext := 1 To Len(a11ParamBoxUsoFuncao)
				For nLko := 1 To Len(a15Dicionario)
								If AllTrim(a15Dicionario[nLko][03]) == a11ParamBoxUsoFuncao[nLkoNext]// [01]
											a15Dicionario[nLko][05] := "S"				// 05-ParamBoxUso
											a15Dicionario[nLko][06] := StrZero(nLkoNext,4)			// 06-ParamBoxOrdem													
											Exit
								Endif
				Next nLko							
Next nLko									


////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Carrega Trata/Popula ORDEM CAMPO DO PARAMBOX																																																																																					//
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
ASORT(a15Dicionario,,, { |x, y| x[06] < y[06] })  // Ordena Array pelo campo ParamBox Ordem
For Lk1Next := 1 To Len(a15Dicionario)
				// Verifica se campo participa do 05-ParamBoxUso
				If Upper(AllTrim(a15Dicionario[Lk1Next][05]))	<> "S" 			// 05-ParamBoxUso
							Loop
				Endif			

				nMV_PAR	:= nMV_PAR + 1
				// Marca o registro do array com o valor MV_PAR
				a15Dicionario[Lk1Next][02] := StrZero(nMV_PAR,2) // Sera utilizado para atualizar o registro com as respostas do ParaBox

				// Verifica o tipo de Registro do ParamBox
				Do Case
				Case a15Dicionario[Lk1Next][21]	= "1"					//  1 - MsGet
									Aadd(aParamBox,{1,a15Dicionario[Lk1Next][17],;												// [2]-Descricao	
															iif(a15Dicionario[Lk1Next][13]="D",dDatabase,  Space(a15Dicionario[Lk1Next][14])) ,;				// [3]-String contendo o inicializador do campo
															""	,;				// a15Dicionario[Lk1Next][16],;																								// [4]-String contendo a Picture do campo	
															NIL ,;	     
															a15Dicionario[Lk1Next][18],;																								// [6]-Consulta F3
															""		,;																																														// [7]-String contendo a validacao When 
															0 		,;																																														// [8]-Tamanho do MsGet			
															.F. })																																														// [9]-Flag .T./.F. Parametro Obrigatorio ?

				Case a15Dicionario[Lk1Next][21]	= "2"				//   2 - Combo
									Aadd(aParamBox,{2,a15Dicionario[Lk1Next][17],;												// [2]-Descricao	
              1,;                                           							// [3] : Numérico contendo a opção inicial do combo
              a15Dicionario[Lk1Next][20],;                   						// [4] : Array contendo as opções do Combo
              a15Dicionario[Lk1Next][22],;                   						// [5] : Tamanho do Combo
              NIL ,;                                         						// [6] : Validação
              .F.})                                             			// [7] : Flag .T./.F. Parâmetro Obrigatório ?
				EndCase																							
Next Lk1Next        

// Inicia processo para atualizar array posição 01 que contera as respostas das perguntas
nMV_PAR										:= 0		
If	ParamBox(aParamBox,cTitulo,@aRet)
			For nProc1Run := 1 To Len(a15Dicionario)
							If Upper(AllTrim(a15Dicionario[nProc1Run][05]))	<> "S" 			// 05-ParamBoxUso  				// Verifica se campo participa do 05-ParamBoxUso
										Loop
							Endif			
							// Atualiza posição 01 do Array
							nMV_PAR	:= nMV_PAR + 1
							a15Dicionario[nProc1Run][01]	:= aRet[nMV_PAR]
			Next nProc1Run
			lRetParamBox					:= .T.
Endif

// Reordena array ao padrão do Browse
ASORT(a15Dicionario,,, { |x, y| x[08] < y[08] })  // Ordena Array pelo campo 08-BrowseOrdem
Return(lRetParamBox)






/** ------------------------------------------------------------------------------------------
{Protheus.doc} FunSys205_SD4_CarregaMaterial
WorkProcess  - KQA1B130_SD4TMP_Data
WorkProcess  - Prepara Ambiente
Gera Dados para arquivo temporario SD4TMP
          
@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  P01A
@Uso: KQA1B130

KQA1P100     8 Caracter
KQ A 1 P 100
KQ A 1 P 100
|  | | | |----------> Sequencial - Ocorre em Passos de 5
|  | | |------------> M=Model  F=Função Prima   B=Bliblioteca  C=Função Cliente    P=Cadastros Processos cliente  L=LICENCIAMENTO AUTENTICAÇÃO
|  | | -------------> Versao do Produto
|  |----------------> Prefixo do Produto A = WorkProcess
|-------------------> Prefixo Prima
------------------------------------------------------------------------------------------ **/
Static Function FunSys205_SD4_CarregaMaterial()

Local cSQLQUERY	:= ""
Local cAliasSB8 := "AliasSB8"
Local aStruSB8  := SB8->(dbStruct())
Local cAliasSBF := "AliasSBF"
Local aStruSBF  := SBF->(dbStruct())
Local cAliasSD4 := "AliasSD4"
Local aStruSD4  := SD4->(dbStruct())
Local cMatCusto := .F.

cSQLQUERY := " SELECT * "
cSQLQUERY += " FROM "+RetSqlName('SD4')+" D4       "
cSQLQUERY += " WHERE  D4.D_E_L_E_T_ <> '*'          "

Do Case
Case TMPP01ROTA->OPNIVEL = "1"		// Ordem Produção Completa Pos.1/6)
     cSQLQUERY += "  AND  D4_FILIAL = '"+xFilial("SD4")+"'  AND  SUBSTRING(D4_OP,1,6)='"+Substr(TMPP01ROTA->OPNUMERO,1,6)+"' " 
     cSQLQUERY += "  ORDER BY D4_OP,D4_COD "
Case TMPP01ROTA->OPNIVEL = "2"		// N-Apenas Ordem Produção Informada
     cSQLQUERY += "  AND  D4_FILIAL = '"+xFilial("SD4")+"'  AND  D4_OP='"+TMPP01ROTA->OPNUMERO+"'  "
     cSQLQUERY += "  ORDER BY D4_OP,D4_COD "
Case TMPP01ROTA->OPNIVEL = "3"		// // I-Item da Ordem Produção. Posição 7/8 da OP 
     cSQLQUERY += "  AND  D4_FILIAL = '"+xFilial("SD4")+"'  AND  SUBSTRING(D4_OP,1,6)='"+Substr(TMPP01ROTA->OPNUMERO,1,6)+"'  AND  SUBSTRING(D4_OP,7,2)='"+Substr(TMPP01ROTA->OPITEM,1,2)+"'  " 
     cSQLQUERY += "  ORDER BY D4_OP,D4_COD "
Endcase     

cSQLQUERY	:= ChangeQuery(cSQLQUERY)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQLQUERY),cAliasSD4,.F.,.F.)

For nX := 1 To Len(aStruSD4)
    If aStruSD4[nX][2] <> "C" .And. FieldPos(aStruSD4[nX][1])<>0
       TcSetField(cAliasSD4,aStruSD4[nX][1],aStruSD4[nX][2],aStruSD4[nX][3],aStruSD4[nX][4])
    EndIf
Next nX

dbSelectArea(cAliasSD4) 
dbGotop()
nTotal := (cAliasSD4)->( RecCount() )
///////////////////////////////oObjReg:SetRegua1( nTotal )
//oReport:SetMeter((clAlias  )->(RecCount()))
/////////  oObjReg:SetMeter((cAliasSB8)->(RecCount()))
ProcRegua( nTotal )
dbSelectArea(cAliasSD4)
dbGotop()

// Reordena a chave da tabela para Codigo do Material
dbSelectArea("SD4TMP")
cKey   := "D4_COD"
cCond  := ""
cIndex := CriaTrab(NIL,.F.)
IndRegua( "SD4TMP" ,cIndex ,cKey ,,cCond ,"Indexando Arq.Temporario")

dbSelectArea(cAliasSD4)
While !eof()
      IncProc()
      dbSelectArea('SD4TMP') 
						// Verifica a existencia da chave
						If dbSeek((cAliasSD4)->D4_COD) 
									// Codigo Material ja incluido
									dbSelectArea(cAliasSD4)
      			dbSkip()
      			Loop
      Endif			

						// Verifica a existencia do Codigo no armazem selecionado
						dbSElectArea("SB2")
						If !dbSeek(xFilial("SB2") + (cAliasSD4)->D4_COD + Substr(TMPP01ROTA->OPARMORIG,1,2)  )
									// Codigo Material não existe no armazem
									dbSelectArea(cAliasSD4)
      			dbSkip()
      			Loop
      Endif			

      dbSelectArea("SB1")
      dbSetOrder(1)
      dbGotop()
      dbSeek(xFilial("SB1") + (cAliasSD4)->D4_COD)

     
      dbSelectArea('SD4TMP')
      SD4TMP->(RECLOCK("SD4TMP",.T.))
      Replace SD4TMP->D4_FILIAL									With (cAliasSD4)->D4_FILIAL
      Replace SD4TMP->D4_COD            With (cAliasSD4)->D4_COD
      Replace SD4TMP->MATCUSTO          With IIF(cMatCusto = .T.,"S","N") 
      Replace SD4TMP->D4_LOCAL          With (cAliasSD4)->D4_LOCAL

				  Replace SD4TMP->D4_OP             With (cAliasSD4)->D4_OP           
				  Replace SD4TMP->D4_DATA           With (cAliasSD4)->D4_DATA         
				  Replace SD4TMP->D4_SITUACA        With (cAliasSD4)->D4_SITUACA
				  Replace SD4TMP->D4_QTDEORI        With (cAliasSD4)->D4_QTDEORI      
				  Replace SD4TMP->D4_QUANT          With (cAliasSD4)->D4_QUANT
				  Replace SD4TMP->D4_PRIMA01        With (cAliasSD4)->D4_PRIMA01      
				  Replace SD4TMP->D4_TRT            With (cAliasSD4)->D4_TRT          
				  Replace SD4TMP->D4_LOTECTL        With (cAliasSD4)->D4_LOTECTL      
				  Replace SD4TMP->D4_OPORIG         With (cAliasSD4)->D4_OPORIG       
				  Replace SD4TMP->D4_NUMLOTE        With (cAliasSD4)->D4_NUMLOTE      
				  Replace SD4TMP->D4_DTVALID        With (cAliasSD4)->D4_DTVALID      
				  Replace SD4TMP->D4_POTENCI        With (cAliasSD4)->D4_POTENCI      
				  Replace SD4TMP->D4_SLDEMP         With (cAliasSD4)->D4_SLDEMP       
				  Replace SD4TMP->D4_EMPROC         With (cAliasSD4)->D4_EMPROC       
				  Replace SD4TMP->D4_PRIMA02        With (cAliasSD4)->D4_PRIMA02
      Replace SD4TMP->B1_TIPO		         With SB1->B1_TIPO
      Replace SD4TMP->B1_GRUPO		        With SB1->B1_GRUPO
      Replace SD4TMP->B1_RASTRO		       With SB1->B1_RASTRO
      Replace SD4TMP->B1_LOCALIZ	       With SB1->B1_LOCALIZ
      Replace SD4TMP->B1_DESC		         With SB1->B1_DESC
      Replace SD4TMP->TIPODESC		        With POSICIONE("SX5",1,xFILIAL("SX5")+"02"+SB1->B1_TIPO,"X5_DESCRI")
      Replace SD4TMP->GRUPOESC		        With POSICIONE('SBM',1,xFILIAL('SBM')+SB1->B1_GRUPO,"BM_DESC")
      Replace SD4TMP->B1_UM													With SB1->B1_UM
      Replace SD4TMP->C2_QUANT										With POSICIONE('SC2',1,xFILIAL('SC2')+(cAliasSD4)->D4_OP,"C2_QUANT")
      Replace SD4TMP->C2_QUJE											With POSICIONE('SC2',1,xFILIAL('SC2')+(cAliasSD4)->D4_OP,"C2_QUJE")      
      Replace SD4TMP->C2_QTDAPRO								With ((cAliasSD4)->D4_QTDEORI / POSICIONE('SC2',1,xFILIAL('SC2')+(cAliasSD4)->D4_OP,"C2_QUANT")) *  TMPP01ROTA->OPQUANT

     
      SD4TMP->(MSUNLOCK())
      dbSelectArea(cAliasSD4)
      dbSkip()
Enddo      
dbSelectArea(cAliasSD4)
(cAliasSD4)->(dbCloseArea())

////////////////////////////////// Tratamento de EMPENHO DO MATERIAL  //////////////////////////////////
Return NIL

