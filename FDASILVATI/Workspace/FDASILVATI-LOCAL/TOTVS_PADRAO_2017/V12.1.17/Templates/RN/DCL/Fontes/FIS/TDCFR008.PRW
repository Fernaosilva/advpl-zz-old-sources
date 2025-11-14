#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒø±±
±±≥Programa  ≥ TDCFR008 ≥ ≥Jorge JosÈ de Souza≥			  Data ≥09.05.2014  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥ RelatÛrio demonstrativo da apuraÁ„o do ICMS a recolher       ≥±±
±±             decorrente das saÌdas interestaduais de AEAC misturado ‡     ≥±±
±± 			   Gasolina ou Biodiesel - B100 misturado ao ”leo Diesel -	    ≥±±
±± 			   Anexo VIII Conv.54/02 ICMS 02/09, efeitos a partir de 19.02.09±±   							
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Arquivos  ≥ LDI - Informacoes para impressao dos Anexos Fiscais          ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Template Function TDCFR008()
Local i:=0, J:=0
Local cDesc1	:= "Este programa tem como objetivo imprimir o ANEXO VIII conforme a legislaÁ„o para empresas que comercializam produtos derivados de petrÛleo"
Private titulo	:= "Relatorios Convenio 54/02"
imprime			:= .T.
aRegs			:= {}
Private lEnd       := .F.
Private lAbortPrint:= .F.
Private limite     := 132                             	
Private tamanho    := "M"
Private nomeprog   := "TDCFR008" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo      := 15
Private aReturn    := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
Private nLastKey   := 0
Private cPerg      := PadR("AVIII",Len(SX1->X1_GRUPO))
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private nPag       := 1
Private nLin       := 80
Private wnrel      := "AVIII" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString    := "LDI"
Private mv_tpemp, mv_nome, mv_rg, mv_ufrg, mv_cargo, mv_fone

CHKTEMPLATE("DCLFIS")

//---- DELETE PERGUNTA CPR001 ----      
DbSelectArea("SX1")
SX1->(DbSetOrder(1))   

If SX1->(DbSeek("CPR008"))
	Do while Alltrim(SX1->X1_GRUPO) == "CPR008"
		RecLock("SX1",.F.)
		SX1->(dbDelete())
		MsUnLock()
		SX1->(DBSKIP())
	Enddo
EndIf

//±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
//						"ANEXI"								Ÿ±±
//±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±

/*-----------------------"mv_par01"--------------------------*/

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor, "Informar o MÍs para gerar")
Aadd( aHelpPor, " o relatÛrio Anexo VIII ")
HelpEng	:=	aHelpSpa	:=	aHelpPor
      
PutSx1(cPerg, "01","MÍs:","MÍs:","MÍs:",;
	"mv_ch1","C",2,0,0,"G","Pertence('01/02/03/04/05/06/07/08/09/10/11/12')","","","","mv_par01","","","","",;
	"","","","","","","","","","",""," ",aHelpPor,aHelpEng,aHelpSpa)

/*-----------------------"mv_par02"--------------------------*/

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor, "Informar o Ano para gerar")
Aadd( aHelpPor, " o relatÛrio Anexo VIII")
HelpEng	:=	aHelpSpa	:=	aHelpPor
      
PutSx1(cPerg, "02","Ano:","Ano:","Ano:",;
	"mv_ch2","C",4,0,0,"G",,"","","","mv_par02","","","","",;
	"","","","","","","","","","",""," ",aHelpPor,aHelpEng,aHelpSpa)

/*-----------------------"mv_par03"--------------------------*/

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor, "Informar o produto de:")       
Aadd( aHelpPor, " para geraÁ„o do relatÛrio Anexo VIII")
Aadd( aHelpPor, " ")
HelpEng	:=	aHelpSpa	:=	aHelpPor
      
PutSx1(cPerg, "03","Produto De:","Produto De:","Produto De:",;
	"mv_ch3","C",15,0,0,"G",,"SB1","","","mv_par03","","","","",;
	"","","","","","","","","","",""," ",aHelpPor,aHelpEng,aHelpSpa) 

/*-----------------------"mv_par04"--------------------------*/

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor, "Informar o produto atÈ:")       
Aadd( aHelpPor, " para geraÁ„o do relatÛrio Anexo VIII")
Aadd( aHelpPor, " ")
HelpEng	:=	aHelpSpa	:=	aHelpPor
      
PutSx1(cPerg, "04","Produto AtÈ:","Produto AtÈ:","Produto AtÈ:",;
	"mv_ch4","C",15,0,0,"G",,"SB1","","","mv_par04","","","","",;
	"","","","","","","","","","",""," ",aHelpPor,aHelpEng,aHelpSpa) 
		

//Parametros de impressao
Pergunte("CFAIMP",.F.)
mv_tpemp	:= mv_par01
mv_nome		:= mv_par02
mv_cpf		:= mv_par03
mv_rg		:= mv_par04
mv_ufrg		:= mv_par05
mv_cargo	:= mv_par06
mv_fone		:= mv_par07

if Pergunte(cPerg,.T.)

	wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,"","",.F.,,.F.,Tamanho,,.F.)

	If nLastKey == 27
		Return
	Endif
	
	SetDefault(aReturn,cString)
	
	If nLastKey == 27
		Return
	Endif
	
	nTipo := If(aReturn[4]==1,15,18)
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Processamento. RPTSTATUS monta janela com a regua de processamento. ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	RptStatus({|| RunReport() },Titulo)
endif
Return()

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao≥ RunReport    ≥                               ≥      ≥          ≥±±
±±¿ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/         

Static Function RunReport()
//Definicao das variaveis   
Local I:=0, aCad, cOrdem, nPos, _cCNPJ, _nFator, _aSldInic, _aProduto

Local _cPerAnt  := iif(mv_par01<>"01",mv_par02+StrZero(Val(mv_par01)-1,2),StrZero(Val(mv_par02)-1,4)+"12")
Local _cPeriodo := mv_par02+mv_par01
Local _cProd	:= mv_par03
Local _cProdAte	:= mv_par04
Local _cQuery	:= ""
Local cAliasLDZ	:= "LDZ"  
Local cAliasLDI := "LDI"

Local K			:=0
Local nI 		:= 0   
Local nUF 		:= 0  
Local nUfs1 	:= 0
Local nUfs2 	:= 0
Local nUfs3 	:= 0
Local nPos1 	:= 0 
Local nPos2 	:= 0 
Local nPos3 	:= 0 
Local nPos4 	:= 0 
Local nSomaPro	:= 0

Local _aLRod 	:= T_LOAnexo("R") 
Local _aLCab 	:= T_LOAnexo("C",6)
                    
Local cEstado 		:= Alltrim(GetNewPar("MV_ESTADO",""))                // BA          
Local cCfopTrans 	:= Alltrim(GetNewPar("MV_CFOTRAN",""))   // CFOP para identificar operaÁ„o de transferÍncia  // 6659/5659        
Local cCfProdPro 	:= Alltrim(GetNewPar("MV_CFOPDPR",""))   // CFOP para identificar produÁ„o prÛpria		// 6101  
Local cMvGasC 		:= Alltrim(GetNewPar("MV_GASC",""))      // Informar o cÛdigo de classificaÁ„o Gasolina C  //001
Local cMvAEAC 		:= Alltrim(GetNewPar("MV_AEAC","") )     // Informar o cÛdigo de classificaÁ„o AEAC      // 003
Local cMvB100 		:= Alltrim(GetNewPar("MV_DIEB100",""))   // Informar o cÛdigo de classificaÁ„o DIESEL B100   // 004
Local cMvConge      := Alltrim(GetNewPar("MV_CONGEN",""))    // Informar o cÛdigo congenere             // dst
Local cMvTerc       := Alltrim(GetNewPar("MV_CFOTER",""))    // Informar a CFOP adquirida de terceiros     // 5659/6102/6659/5102        

Local _aLQd1 	:= {}
Local _aLQd2 	:= {}
Local _aLQd3 	:= {}
Local _aLQd4 	:= {}
Local _aLQd5 	:= {}
Local _aLQd6 	:= {}

Local _aDQd1 	:= {{0,0,0,0,0},{0,0,0,0,0},{0,0,0,0,0},{0,0,0,0,0},{0,0,0,0,0},{0,0,0,0,0},{0,0,0,0,0},{0,0,0,0,0},{0,0,0,0,0},{0,0,0,0,0}}
Local _aDQd2 	:= {{0,0,0},{},{0,0,0},{0,0,0},{0,0,0},{0,0,0},{0,0,0},{},{0,0,0},{0,0,0},{0,0,0},{0,0,0},{0,0,0},{0,0,0},{0,0,0},{0,0,0},{0,0,0},{0,0,0}}
Local _aDQd3 	:= {{},{0,0,0,0,0,0}}
Local _aDQd4 	:= {}
Local _aDQd5 	:= {}
Local _aDQd6 	:= {{0},{0},{0},{0},{0},{},{0}}
Local _aSTot2   := {0,0,0}	    	//Total Geral para o quadro 2
Local _aSTot3   := {0,0,0,0,0,0}	//Subtotal para o quadro 3
Local _aGTot3   := {0,0,0,0,0,0}	//Total geral para o quadro 3
Local _aGTot4   := {0,0}	    	//Total geral para o quadro 4

LDZ->(dbSetOrder(1))
LDI->(dbSetOrder(1))
                   
//                    1         2         3         4         5         6         7         8         9         0         1         2         3
//           123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789
aAdd(_aLQd1,'                   QUADRO 1 - APURA«√O DA M…DIA PONDERADA DO VALOR E ALÕQUOTA DAS OPERA«’ES COM AEAC OU BIODIESEL - B100		   ')
aAdd(_aLQd1,'+-----------------------------------------------------+-------------+---------------+--------------+--------------+--------------+')
aAdd(_aLQd1,'| HIST”RICO                                           | QTDE D0     |  VL.UNIT.     |  BASE DE     |     ALÕQ.    | ICMS         |')
aAdd(_aLQd1,'|                                                     | COMBUSTÕVEL |  M…DIO        |  C¡LCULO     |     M…DIA    | (entrada)    |')				   
aAdd(_aLQd1,'| ESTOQUE INICIAL                                     | ########### |  ############ |  ##########  |     ####%    | ############ |')
aAdd(_aLQd1,'| (+)Recebimentos (Entradas) de AEAC ou BIODIESEL-B100| ########### |  ############ |  ##########  |     ####%    | ############ |')
aAdd(_aLQd1,'| (=)TOTAL DISPONÕVEL  NO PERIODO                     | ########### |  ############ |  ##########  |     ####%    | ############ |')
aAdd(_aLQd1,'| preÁo e AlÌquota MÈdios Ponderados                  | ########### |  ############ |  ##########  |     ####%    | ############ |')
aAdd(_aLQd1,'| (-) Remessas (SaÌdas) de AEAC ou BIODIESEL - B100   | ########### |  ############ |  ##########  |     ####%    | ############ |')
aAdd(_aLQd1,'| (-)aeac mist. ‡ gasolina no periodo                 | ########### |  ############ |  ##########  |     ####%    | ############ |')
aAdd(_aLQd1,'| (=)TOTAL DE SAIDAS                                  | ########### |  ############ |  ##########  |     ####%    | ############ |')
aAdd(_aLQd1,'| (-)PERDAS                                           | ########### |  ############ |  ##########  |     ####%    | ############ |')
aAdd(_aLQd1,'| (+)GANHOS                                           | ########### |  ############ |  ##########  |     ####%    | ############ |')
aAdd(_aLQd1,'| (=)ESTOQUE FINAL                                    | ########### |  ############ |  ##########  |     ####%    | ############ |')
aAdd(_aLQd1,'+-----------------------------------------------------+-------------+---------------+--------------+--------------+--------------+')

//                    1         2         3         4         5         6         7         8         9         0         1         2         3
//           123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789
aAdd(_aLQd2,'                             QUADRO 2 - RESUMO DOS RECEBIMENTOS(Entradas) E DAS REMESSAS (SaÌdas) DE GASOLINA')
aAdd(_aLQd2,'                                                OU ”LEO DIESEL BX E C¡LCULO DA PROPOR«√O')
aAdd(_aLQd2,'+--------------------------------------------------+----------------------------+---------------------+--------------------------+')
aAdd(_aLQd2,'|                      DESCRI«√O                   | Qtde Gasolina C ou mistura |   Qtde Gasolina ìAî | AEAC ou BIODIESEL - B100 |')
aAdd(_aLQd2,'|                                                  |    diesel/biodiesel-BX     |      ou Diesel A     |       na mistura         |')
aAdd(_aLQd2,'| ESTOQUE INICIAL                                  |  ########################  |  ###################|  ######################  |')        						     
aAdd(_aLQd2,'+--------------------------------------------------+----------------------------+---------------------+--------------------------+')
aAdd(_aLQd2,'| Recebimentos (Entradas) por fornecedor (CNPJ)                                                                                  |')
aAdd(_aLQd2,'|           ########################               |  ########################  |  ###################|  ######################  |')
aAdd(_aLQd2,'| TOTAL DO PERÕODO                                 |  ########################  |  ###################|  ######################  |')
aAdd(_aLQd2,'+--------------------------------------------------+----------------------------+---------------------+--------------------------+')
aAdd(_aLQd2,'| Remessas (SaÌdas)                                |                            |                     |                          |')
aAdd(_aLQd2,'| Ao PrÛprio Estado TransferÍncias                 |  ########################  |  ###################|  ######################  |')
aAdd(_aLQd2,'| Ao PrÛprio Estado CongÍneres                     |  ########################  |  ###################|  ######################  |')
aAdd(_aLQd2,'| Ao PrÛprio Estado Outras SaÌdas                  |  ########################  |  ###################|  ######################  |')
aAdd(_aLQd2,'| AO EXTERIOR                                      |  ########################  |  ###################|  ######################  |')
aAdd(_aLQd2,'| A ##                                             |  ########################  |  ###################|  ######################  |')
aAdd(_aLQd2,'| TOTAL DO PERÕODO                                 |  ########################  |  ###################|  ######################  |')
aAdd(_aLQd2,'+--------------------------------------------------+----------------------------+---------------------+--------------------------+')
aAdd(_aLQd2,'| SaÌdas de gasolina ìCî ou Ûleo diesel BX         |  ########################  |  ###################|  ######################  |')
aAdd(_aLQd2,'| adquirida de terceiros                           |                            |                     |                          |')
aAdd(_aLQd2,'| SaÌdas de gasolina ìCî ou Ûleo diesel BX         |  ########################  |  ###################|  ######################  |')
aAdd(_aLQd2,'| recebida em transferÍncia                        |                            |                     |                          |')
aAdd(_aLQd2,'| SaÌdas de gasolina ìCî ou Ûleo diesel BX         |  ########################  |  ###################|  ######################  |')
aAdd(_aLQd2,'| e produÁ„o prÛpria                               |                            |                     |                          |')
aAdd(_aLQd2,'| SOMA das SaÌdas de gasolina ìCî ou Ûleo diesel BX|  ########################  |  ###################|  ######################  |')
aAdd(_aLQd2,'| de produÁ„o prÛpria e recebida em transferÍncia  |                            |                     |                          |')
aAdd(_aLQd2,'| ProporÁ„o das saÌdas de gasolina ìCî ou Ûleo     |                            |                     |                          |')
aAdd(_aLQd2,'| diesel BX de produÁ„o prÛpria e recebida         |  ########################  |  ###################|  ######################  |')
aAdd(_aLQd2,'| em transferÍncia                                 |                            |                     |                          |')
aAdd(_aLQd2,'+--------------------------------------------------+----------------------------+---------------------+--------------------------+')

                                             
aAdd(_aLQd3,'                            QUADRO 3 - APURA«√O DO IMPOSTO A RECOLHER EM FAVOR DA UF DO EMITENTE DESTE ANEXO†')
aAdd(_aLQd3,'+-------------------+------------------------+-----------------------+----------------+-----------------+-------+----------------+')
aAdd(_aLQd3,'|  UF Destinat·ria  | Qtd AEAC na Gasolina C |  Qtd proporcional de  |   PreÁo MÈdio† | Base de C·lculo | AlÌq.†|    ICMS        |')
aAdd(_aLQd3,'| da gasolina C ou  |   ou BIODIESEL - B100  | AEAC na Gasolina C ou |                |                 | MÈdia |    RECOLHER    |')
aAdd(_aLQd3,'|  mistura diesel   |      no Diesel         |  BIODIESEL - B100 no  |                |                 |       |                |')
aAdd(_aLQd3,'|   biodiesel-BX    |                        |         Diesel        |                |                 |       |                |')
aAdd(_aLQd3,'+-------------------+------------------------+-----------------------+----------------+-----------------+-------+----------------+')
aAdd(_aLQd3,'| ################# |  ####################  |        ######%        | ###########    |  #############  | ####% | ############## |')
aAdd(_aLQd3,'| TOTAL DO PERÕODO  |  ####################  |        ######%        | ###########    |  #############  | ####% | ############## |')
aAdd(_aLQd3,'+-------------------+------------------------+-----------------------+----------------+-----------------+-------+----------------+')


aAdd(_aLQd4,'                     QUADRO 4 - RELA«√O DOS RECEBIMENTOS (Entradas) DE AEAC OU BIODIESEL - B100 NO PERÕODO')
aAdd(_aLQd4,'+-------+---------------------------------------+------------------------------+--------------------+----------------------------------+')
aAdd(_aLQd4,'| CNPJ  | ##################################### |                              | INSCRICAO ESTADUAL | ##########################       |')
aAdd(_aLQd4,'+-------+------+--------------------------------+------------------------------+--------------------+----------------------------------+')
aAdd(_aLQd4,'| RAZAO SOCIAL | ###############################################################################################################       |')
aAdd(_aLQd4,'+----------+---+---------------------------------------------------------------------------------------------------------+----+--------+')
aAdd(_aLQd4,'| ENDERECO | ########################################################################################################    | UF |   ##   |')
aAdd(_aLQd4,'+----------+---------------+----------+---------+---------------+----------------+-------------+---------------+- -------+-------------+')   
aAdd(_aLQd4,'+         NOTA FISCAL      |          |         |   PLACAS DO   | QUANTIDADE DE  |  VALOR DA   |  BASE DE      |         |             |')   
aAdd(_aLQd4,'+--------------------------+   CFOP   |  FRETE  |    VEICULO    | AEAC BIODIESEL |  OPERA«√O   |  C¡LCULO      |  ALÕQ.  |    ICMS     |')   
aAdd(_aLQd4,'+    N⁄MERO    |    DATA   |          |         | TRANSPORTADOR |      B100      |             |               |         |             |')   
aAdd(_aLQd4,'| ############ | ########  |   #####  |    ##   | ############# | ############## | ########### | ############# | ##### % | ########### |')
aAdd(_aLQd4,'+------------------------------------------------------------- -+----------------+-------------+---------------+---------+-------------+')   
aAdd(_aLQd4,'+ ##################################                            | ############## | ########### | ############# | ##### % | ########### |')
aAdd(_aLQd4,'+---------------------------------------------------------------+----------------+-------------+---------------+---------+-------------+')   
aAdd(_aLQd4,'+ ##################################                            | ############## | ########### | ############# | ##### % | ########### |')
aAdd(_aLQd4,'+---------------------------------------------------------------+----------------+-------------+---------------+---------+-------------+')   



aAdd(_aLQd5,'                     QUADRO 5 - RELA«√O DAS REMESSAS (SaÌdas) DE AEAC OU BIODIESEL - B100 NO PERÕODO')
aAdd(_aLQd5,'+-------+---------------------------------------+------------------------------+--------------------+----------------------------------+')
aAdd(_aLQd5,'| CNPJ  | ##################################### |                              | INSCRICAO ESTADUAL | ##########################       |')
aAdd(_aLQd5,'+-------+------+--------------------------------+------------------------------+--------------------+----------------------------------+')
aAdd(_aLQd5,'| RAZAO SOCIAL | ###############################################################################################################       |')
aAdd(_aLQd5,'+----------+---+---------------------------------------------------------------------------------------------------------+----+--------+')
aAdd(_aLQd5,'| ENDERECO | ########################################################################################################    | UF |   ##   |')
aAdd(_aLQd5,'+----------+---------------+----------+---------+---------------+----------------+-------------+---------------+- -------+-------------+')   
aAdd(_aLQd5,'+         NOTA FISCAL      |          |         |   PLACAS DO   | QUANTIDADE DE  |  VALOR DA   |  BASE DE      |         |             |')   
aAdd(_aLQd5,'+--------------------------+   CFOP   |  FRETE  |    VEICULO    | AEAC BIODIESEL |  OPERA«√O   |  C¡LCULO      |  ALÕQ.  |    ICMS     |')   
aAdd(_aLQd5,'+    N⁄MERO    |    DATA   |          |         | TRANSPORTADOR |      B100      |             |               |         |             |')   
aAdd(_aLQd5,'| ############ | ########  |   #####  |    ##   | ############# | ############## | ########### | ############# | ##### % | ########### |')
aAdd(_aLQd5,'+------------------------------------------------------------- -+----------------+-------------+---------------+---------+-------------+')   
aAdd(_aLQd5,'+ ##################################            |               | ############## | ########### | ############# | ##### % | ########### |')
aAdd(_aLQd5,'+---------------------------------------------------------------+----------------+-------------+---------------+---------+-------------+')   
aAdd(_aLQd5,'+ ##################################            |               | ############## | ########### | ############# | ##### % | ########### |')
aAdd(_aLQd5,'+---------------------------------------------------------------+----------------+-------------+---------------+---------+-------------+')   


aAdd(_aLQd6,' QUADRO 6 - RESUMO DAS REMESSAS (SaÌdas) DE AEAC OU BIODIESEL - B100 NO PERÕODO ')
aAdd(_aLQd6,'+--------------------------------------------------+-----------------------------------+')
aAdd(_aLQd6,'| Remessas (SaÌdas) DE AEAC OU BIODIESEL - B100    |              Quantidade           |')
aAdd(_aLQd6,'| AO PR”PRIO ESTADO                                |             ####################  |')
aAdd(_aLQd6,'| - TransferÍncias                                 |             ####################  |')
aAdd(_aLQd6,'| - SaÌdas para congÍneres                         |             ####################  |')
aAdd(_aLQd6,'| - Outras saÌdas                                  |             ####################  |')
aAdd(_aLQd6,'| AO EXTERIOR                                      |             ####################  |')
aAdd(_aLQd6,'| ##                                               |             ####################  |')
aAdd(_aLQd6,'| TOTAL DO PERÕODO                                 |             ####################  |')
aAdd(_aLQd6,'+--------------------------------------------------+-----------------------------------+')


//Buscando o saldo final do mes anterior - iniciando montagem do quadro 1 e quadro 2
_cQuery := "SELECT LDZ_FILIAL, LDZ_ANOMES, LDZ_COD, LDZ_CNPJ, LDZ_QTDEFI, LDZ_BSTFIM, LDZ_MEDIA, LDZ_CODSEF, LDZ_UF, LDZ_IEF, B1_COD, B1_TIPO, B1_X_CT "
_cQuery += " FROM "+RetSQLName("LDZ")+" LDZ "       
_cQuery += " INNER JOIN "+RetSQLName("SB1")+" SB1 "
_cQuery += " ON (LDZ.LDZ_FILIAL = SB1.B1_FILIAL "
_cQuery += " AND LDZ.LDZ_COD = SB1.B1_COD " 
_cQuery += " AND SB1.D_E_L_E_T_ <> '*') " 
_cQuery += " WHERE LDZ.LDZ_ANOMES = '"+_cPeriodo+"'"
_cQuery += " AND LDZ_COD >= '"+mv_par03+"'"
_cQuery += " AND LDZ_COD <= '"+mv_par04+"'"
_cQuery += " AND LDZ.D_E_L_E_T_ <> '*'"
_cQuery += "ORDER BY "+SqlOrder(LDZ->(IndexKey()))

cAliasLDZ := GetNextAlias()
// Criando a tabela temporaria
_cQuery := ChangeQuery(_cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,_cQuery),cAliasLDZ, .F., .T.)

Do while !(cAliasLDZ)->(Eof())  
	
	If (cAliasLDZ)->LDZ_CNPJ <> 'MEDIA BASE-ST'		
        ////////////////////////////////////////////////////////////////////////////////////////////////////////////                 
		//QUADRO 1 - APURA«√O DA M…DIA PONDERADA DO VALOR E ALÕQUOTA DAS OPERA«’ES COM AEAC OU BIODIESEL - B100	  //
		//Inicio Quadro 1                                                                                         //  
		////////////////////////////////////////////////////////////////////////////////////////////////////////////
		If !Empty(cMvAEAC) .Or. !Empty(cMvB100)
			_aDQd1[1,1] += (cAliasLDZ)->LDZ_QTDEFI	
			_aDQd1[1,3] += (cAliasLDZ)->LDZ_BSTFIM
			_aDQd1[1,5] += (cAliasLDZ)->LDZ_QTDEFI     
		Endif			
		                                     
		//Inicio Quadro 2
		If !((cAliasLDZ)->B1_TIPO=="MP")
			_aDQd2[1,1] += (cAliasLDZ)->LDZ_QTDEFI
		Elseif (cAliasLDZ)->B1_TIPO=="MP"
			_aDQd2[1,2] += (cAliasLDZ)->LDZ_MEDIA			
		Elseif ((cAliasLDZ)->B1_X_CT$cMvB100 .Or. (cAliasLDZ)->B1_X_CT$cMvAEAC)		
			_aDQd2[1,3] += (cAliasLDZ)->LDZ_BSTFIM
		Endif
				
	endif			
           
	(cAliasLDZ)->(dbSkip())
Enddo


//////////////////////////////////////////////////////////////////
//Query principal do relatÛrio [ filtra os dados da tabela LDI ]//
//////////////////////////////////////////////////////////////////

_cQuery := " SELECT SB1.B1_COD, SB1.B1_X_CT, B1_TIPO, LDI.LDI_FILIAL, LDI.LDI_ANOMES, LDI.LDI_CFOP, " 
_cQuery += " LDI.LDI_TPMOV, LDI.LDI_TPDEST, LDI.LDI_CFOP, LDI_COD, LDI_CODORI, LDI_DOC, LDI_EMISSA, LDI.LDI_EST, LDI.LDI_CLIFOR,"
_cQuery += " LDI_TOTAL, LDI_BASEIC, LDI_VLUNIT, LDI_CTORIG, LDI_PERC, LDI_TPDORI, LDI_QTDEOR, LDI_ALIQD, LDI_FRETE, LDI_QTDE, LDI.LDI_CNPJOR, LDI_CNPJ,"
_cQuery += " LDI.LDI_ESPECI, LDI_VICMPP, LDI_VICMST, LDI_BASEST, LDI_PLACA,"
_cQuery += " (SELECT SUM(LDI_PERC) FROM "+ RetSQLName("LDI") +" WHERE LDI_FILIAL = LDI.LDI_FILIAL AND LDI_DOC = LDI.LDI_DOC AND"
_cQuery += " LDI_CODORI = LDI.LDI_CODORI AND D_E_L_E_T_<>'*') AS TOTALPRO "
_cQuery += " FROM " + RetSQLName("LDI") + " LDI, " + RetSQLName("SB1") + " SB1 " 
_cQuery += " WHERE  LDI.LDI_COD = SB1.B1_COD"
_cQuery += " AND LDI.LDI_FILIAL = '"+xFilial("SB1")+"'"
_cQuery += " AND LDI.LDI_ANOMES = '"+mv_par02+mv_par01+"'"
_cQuery += " AND SB1.B1_COD >= '"+mv_par03+"'"
_cQuery += " AND SB1.B1_COD <= '"+mv_par04+"'"
_cQuery += " AND LDI.D_E_L_E_T_ <> '*'"
_cQuery += " AND SB1.D_E_L_E_T_ <> '*'"
    
cAliasLDI := GetNextAlias()
// Criando a tabela temporaria
_cQuery := ChangeQuery(_cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,_cQuery),cAliasLDI, .F., .T.)

nI := 1   // Utilizado para o Sub Array de CNPJ 
nUF :=1   // Utilizado para o Sub Array de UF 

Do while !(cAliasLDI)->(Eof())
	
	If (cAliasLDI)->LDI_TPMOV = '1'	//entradas  
		////////////////////////////////////////////////////////
		// Quadro 1											  //
		//(+)Recebimentos (Entradas) de AEAC ou BIODIESEL-B100//	
		////////////////////////////////////////////////////////	
		If ((cAliasLDI)->B1_X_CT$cMvB100 .Or. (cAliasLDI)->B1_X_CT$cMvAEAC) .And. (cAliasLDI)->LDI_TPDEST == "F" 
			_aDQd1[2,1] += (cAliasLDI)->LDI_QTDE	
			_aDQd1[2,3] += (cAliasLDI)->LDI_BASEST  
			_aDQd1[2,5] += (cAliasLDI)->LDI_VICMST			
		
			///////////////////////////////////
	 		// Quadro 1                      //
			//(=)TOTAL DISPONÕVEL NO PERIODO // 
			///////////////////////////////////
			_aDQd1[3,1] := _aDQd1[1,1]+_aDQd1[2,1]	//Total disponivel no periodo qtde combustivel			
			_aDQd1[3,3] := _aDQd1[1,3]+_aDQd1[2,3]
			//Base de CalcLulo
	  		_aDQd1[3,5] := _aDQd1[1,5]+_aDQd1[2,5]	//Total ICMS               
  		Endif
		//////////////
		// QUADRO 2 //  
		//////////////		
  		nPos1 := 0
		If (nPos1:= Ascan(_aDQd2[2],{|x| x[1]==(cAliasLDI)->LDI_CNPJOR })) == 0
			Aadd(_aDQd2[2],{(cAliasLDI)->LDI_CNPJOR,0,0,0})			   					
			nPos1:= Len(_aDQd2[2])
		EndIf
				
		If (cAliasLDI)->LDI_TPDORI == "F" .And. !((cAliasLDI)->B1_TIPO=="MP")
			_aDQd2[2,nPos1,2] += (cAliasLDI)->LDI_QTDE
			_aDQd2[3,1] += (cAliasLDI)->LDI_QTDE
		Elseif (cAliasLDI)->B1_TIPO=="MP"
			_aDQd2[2,nPos1,3] += (cAliasLDI)->LDI_QTDE 
			_aDQd2[3,2] += (cAliasLDI)->LDI_QTDE                              
		Endif 			
		
		if Alltrim((cAliasLDI)->LDI_CODORI) <> Alltrim((cAliasLDI)->LDI_COD)				
			if (cAliasLDI)->B1_X_CT$cMvAEAC .Or. (cAliasLDI)->B1_X_CT$cMvB100
				_aDQd2[2,nPos1,4] += (cAliasLDI)->LDI_QTDE
				_aDQd2[3,3] += (cAliasLDI)->LDI_QTDE	
			Endif 
		Endif
	  	
	  	If (cAliasLDI)->B1_X_CT$cMvAEAC .Or. (cAliasLDI)->B1_X_CT$cMvB100	 		                    
	  		//QUADRO 4  
			aCad := GetAdvFVal("SA2",{"A2_INSCR","A2_NOME","A2_END","A2_X_CT"},xFilial("SA2")+(cAliasLDI)->LDI_CNPJ,3)
			(cAliasLDI)->(aAdd(_aDQd4,{	LDI_CNPJ,;
			aCad[1],;
			aCad[2],;
			aCad[3],;
			aCad[4],;
			LDI_EST,;
			LDI_DOC,;
			LDI_EMISSA,;
			LDI_CFOP,;
			LDI_FRETE,;
			LDI_PLACA,;
			LDI_QTDE,;
			LDI_TOTAL,;
			LDI_BASEST,;
			LDI_ALIQD,;
			LDI_VICMST}))  
		Endif
  		

	Elseif (cAliasLDI)->LDI_TPMOV = '2'	//OperaÁıes de saÌda	
                                                                              
                                                                              
		If ((cAliasLDI)->B1_X_CT$cMvB100 .Or. (cAliasLDI)->B1_X_CT$cMvAEAC) .And. (cAliasLDI)->LDI_TPDEST == "C" 
			_aDQd1[5,1] += (cAliasLDI)->LDI_QTDE	
			_aDQd1[5,3] += (cAliasLDI)->LDI_BASEST  
			_aDQd1[5,5] += (cAliasLDI)->LDI_VICMST	
		Endif
		
		If (cAliasLDI)->LDI_CODORI <> (cAliasLDI)->LDI_COD
			//(-)aeac mist. ‡ gasolina no periodo 
			If (cMvGasC$(cAliasLDI)->LDI_CTORIG) .And. (cAliasLDI)->B1_X_CT$cMvAEAC 
				_aDQd1[6,1] += (cAliasLDI)->LDI_QTDE                           
				_aDQd1[6,3] += (cAliasLDI)->LDI_BASEST
				_aDQd1[6,5] += (cAliasLDI)->LDI_VICMST		
			Endif
		Endif
        
		_aDQd1[7,1] := _aDQd1[5,1] + _aDQd1[6,1]	
		_aDQd1[7,3] := _aDQd1[5,3] + _aDQd1[6,3]
		_aDQd1[7,5] := _aDQd1[5,5] + _aDQd1[6,5]   
		

		// 	QUADRO 2 
		If Alltrim((cAliasLDI)->LDI_EST)==Alltrim(SM0->M0_ESTENT)  .And. Alltrim((cAliasLDI)->LDI_CFOP)$cCfopTrans
   		    If !((cAliasLDI)->B1_TIPO=="MP")
	   			_aDQd2[4,1] += (cAliasLDI)->LDI_QTDE
	 		Elseif (cAliasLDI)->B1_TIPO=="MP"
				_aDQd2[4,2] += (cAliasLDI)->LDI_QTDE 
			Elseif (cAliasLDI)->LDI_CODORI <> (cAliasLDI)->LDI_COD
	   			If ((cAliasLDI)->B1_X_CT$cMvB100 .Or. (cAliasLDI)->B1_X_CT$cMvAEAC)
		   			_aDQd2[4,3] += (cAliasLDI)->LDI_QTDE
		   		Endif
			Endif 
		Elseif !Empty(cMvConge)
   		   	If !((cAliasLDI)->B1_TIPO=="MP")
   		   		_aDQd2[5,1] += (cAliasLDI)->LDI_QTDE
   		   	Elseif (cAliasLDI)->B1_TIPO=="MP"
				_aDQd2[5,2] += (cAliasLDI)->LDI_QTDE 
			Elseif (cAliasLDI)->LDI_CODORI <> (cAliasLDI)->LDI_COD
				If ((cAliasLDI)->B1_X_CT$cMvB100 .Or. (cAliasLDI)->B1_X_CT$cMvAEAC) 
					_aDQd2[5,3] += (cAliasLDI)->LDI_QTDE  
				Endif
			Endif
		Elseif Alltrim((cAliasLDI)->LDI_EST)==Alltrim(SM0->M0_ESTENT) 
			If !((cAliasLDI)->B1_TIPO=="MP")
	   		   	_aDQd2[6,1] += (cAliasLDI)->LDI_QTDE
	  		Elseif (cAliasLDI)->B1_TIPO=="MP"
	  			_aDQd2[6,2] += (cAliasLDI)->LDI_QTDE           
	  		Elseif (cAliasLDI)->LDI_CODORI <> (cAliasLDI)->LDI_COD
	  			If ((cAliasLDI)->B1_X_CT$cMvB100 .Or. (cAliasLDI)->B1_X_CT$cMvAEAC)
	  				_aDQd2[6,3] += (cAliasLDI)->LDI_QTDE   
	  			Endif
			Endif
		Endif
		
		If  Substr(Alltrim((cAliasLDI)->LDI_CFOP),1,1)$"7" 
			If !((cAliasLDI)->B1_TIPO=="MP")
				_aDQd2[7,1] += (cAliasLDI)->LDI_QTDE                                   
			Elseif (cAliasLDI)->B1_TIPO=="MP"
		   		_aDQd2[7,2] += (cAliasLDI)->LDI_QTDE 
		 	Elseif (cAliasLDI)->LDI_CODORI <> (cAliasLDI)->LDI_COD
		 		If ((cAliasLDI)->B1_X_CT$cMvB100 .Or. (cAliasLDI)->B1_X_CT$cMvAEAC) 
		 			_aDQd2[7,3] += (cAliasLDI)->LDI_QTDE
		 		Endif
   			Endif
   		Endif  
   		
   		If !Empty((cAliasLDI)->LDI_EST)
			If (nPos2:= Ascan(_aDQd2[8],{|x| x[1]==(cAliasLDI)->LDI_EST })) == 0
				Aadd(_aDQd2[8],{(cAliasLDI)->LDI_EST,0,0,0})			   					
				nPos2 := Len(_aDQd2[8])
			EndIf  

			If !((cAliasLDI)->B1_TIPO=="MP")
				_aDQd2[8,nPos2,2] += (cAliasLDI)->LDI_QTDE
			Elseif (cAliasLDI)->B1_TIPO=="MP"
				_aDQd2[8,nPos2,3] += (cAliasLDI)->LDI_QTDE
			Elseif (cAliasLDI)->LDI_CODORI <> (cAliasLDI)->LDI_COD
				If ((cAliasLDI)->B1_X_CT$cMvB100 .Or. (cAliasLDI)->B1_X_CT$cMvAEAC)		
					_aDQd2[8,nPos2,4] += (cAliasLDI)->LDI_QTDE     			                
				Endif
			Endif
		Endif
		//////////////////////////////////////////////////////////
		// SaÌdas de GAS C ou Oleo DIE BX adquirida de terceiros//
		//////////////////////////////////////////////////////////
        If !((cAliasLDI)->B1_TIPO=="MP") .And. Alltrim((cAliasLDI)->LDI_CFOP)$cMvTerc
			_aDQd2[10,1] += (cAliasLDI)->LDI_QTDE  
		Endif                                                         

		//////////////////////////////////////////////////////////////
		// SaÌdas de GAS C ou Oleo DIE BX recebida em TransferÍncia///
		//////////////////////////////////////////////////////////////		
		If  !((cAliasLDI)->B1_TIPO=="MP") .And. Alltrim((cAliasLDI)->LDI_CFOP)$cCfopTrans
			_aDQd2[11,1] += (cAliasLDI)->LDI_QTDE  
		Endif                                               
		
		////////////////////////////////////////////////////
		// SaÌdas de GAS C ou Oleo DIE BX produÁ„o prÛpria//			  
		////////////////////////////////////////////////////
		If  !((cAliasLDI)->B1_TIPO=="MP") .And. Alltrim((cAliasLDI)->LDI_CFOP)$cCfProdPro
			_aDQd2[12,1] += (cAliasLDI)->LDI_QTDE  
		Endif    
		
		//////////////////////////
		//QUADRO 3 quebra por UF//  
		//////////////////////////
		If !Empty((cAliasLDI)->LDI_EST) .And. Alltrim((cAliasLDI)->LDI_CODORI) <> Alltrim((cAliasLDI)->LDI_COD)
			nPos3 := 0
			If (nPos3:= Ascan(_aDQd3[1],{|x| x[1]==(cAliasLDI)->LDI_EST })) == 0
				Aadd(_aDQd3[1],{(cAliasLDI)->LDI_EST,0,0,0,0,0,0})			   					
				nPos3 := Len(_aDQd3[1])
			EndIf  

			//////////////////////////////////////////////////////////////////
			// Filtra a porcentagem de AEAC ou Diesel B	100 no produto final//
			//////////////////////////////////////////////////////////////////			
			If ((cAliasLDI)->B1_X_CT$cMvAEAC .Or. (cAliasLDI)->B1_X_CT$cMvB100)
	    		_aDQd3[1,nPos3,2] += (cAliasLDI)->LDI_PERC
	    		_aDQd3[2,1] += (cAliasLDI)->LDI_PERC 
    		Endif  	
    		
    		///////////////////////////////////////////////////////////////////////////////////////////////////
    		//Se o realtorio apresentar valor zerado verificar os parametros cMvB100 e cMvAEAC,				 //
    		//pois somente ser· levado pro relatÛrio o AEAC ou Diesel B100 do produto final                  //
    		//Percentagem LDI_PERC / Total da porcentagem LDI_PERC do mesmo documento e produto na estrutura // 
			///////////////////////////////////////////////////////////////////////////////////////////////////
	  		if ((cAliasLDI)->B1_X_CT$cMvAEAC .Or. (cAliasLDI)->B1_X_CT$cMvB100)
				_aDQd3[1,nPos3,3] += Round((cAliasLDI)->LDI_PERC / (cAliasLDI)->TOTALPRO,2)
				_aDQd3[2,2] += Round((cAliasLDI)->LDI_PERC / (cAliasLDI)->TOTALPRO,2)					
			Endif                                    
			_aDQd3[1,nPos3,4] += (cAliasLDI)->LDI_VLUNIT
			_aDQd3[2,3] += (cAliasLDI)->LDI_VLUNIT
			
			_aDQd3[1,nPos3,5] += (cAliasLDI)->LDI_BASEST
			_aDQd3[2,4] += (cAliasLDI)->LDI_BASEST   
			
			_aDQd3[1,nPos3,7] += (cAliasLDI)->LDI_VICMST  
			_aDQd3[2,6] += (cAliasLDI)->LDI_VICMST   

			//Aliq Media quadro 3
			_aDQd3[1,nPos3,6] := Round((cAliasLDI)->LDI_VICMST / (cAliasLDI)->LDI_BASEST,2)
		 			
		Endif
			_aDQd3[2,5] := Round(_aDQd3[2,6]/_aDQd3[2,4],2)   
			
	   		////////////
	   		//QUADRO 5//  
	   		////////////
			If (cAliasLDI)->B1_X_CT$cMvAEAC .Or. (cAliasLDI)->B1_X_CT$cMvB100
				aCad := GetAdvFVal("SA1",{"A1_INSCR","A1_NOME","A1_END","A1_X_CT"},xFilial("SA1")+(cAliasLDI)->LDI_CNPJ,3)
				(cAliasLDI)->(aAdd(_aDQd5,{	LDI_CNPJ,;
				aCad[1],;
				aCad[2],;
				aCad[3],;
				aCad[4],;
				LDI_EST,;
				LDI_DOC,;
				LDI_EMISSA,;
				LDI_CFOP,;
				LDI_FRETE,;
				LDI_PLACA,;
				LDI_QTDE,;
				LDI_TOTAL,;
				LDI_BASEST,;
		 		LDI_ALIQD,;
				LDI_VICMST}))
			Endif
	         
  		If !Empty((cAliasLDI)->LDI_EST)
			If (nPos2:= Ascan(_aDQd2[8],{|x| x[1]==(cAliasLDI)->LDI_EST })) == 0
				Aadd(_aDQd2[8],{(cAliasLDI)->LDI_EST,0,0,0})			   					
				nPos2 := Len(_aDQd2[8])
			EndIf  

			If !((cAliasLDI)->B1_TIPO=="MP")
				_aDQd2[8,nPos2,2] += (cAliasLDI)->LDI_QTDE
			Elseif (cAliasLDI)->B1_TIPO=="MP"
				_aDQd2[8,nPos2,3] += (cAliasLDI)->LDI_QTDE
			Elseif ((cAliasLDI)->B1_X_CT$cMvB100 .Or. (cAliasLDI)->B1_X_CT$cMvAEAC)		
				_aDQd2[8,nPos2,4] += (cAliasLDI)->LDI_QTDE     			
			Endif
		Endif

  		If !Empty((cAliasLDI)->LDI_EST)
	  		nPos4 := 0
			If (nPos4:= Ascan(_aDQd6[6],{|x| x[1]==(cAliasLDI)->LDI_EST })) == 0
				Aadd(_aDQd6[6],{(cAliasLDI)->LDI_EST,0})			   					
				nPos4 := Len(_aDQd6[6])
			EndIf  
			
			If ((cAliasLDI)->B1_X_CT$cMvB100 .Or. (cAliasLDI)->B1_X_CT$cMvAEAC)
				If Alltrim((cAliasLDI)->LDI_EST)==Alltrim(SM0->M0_ESTENT) 
					_aDQd6[1,1] += 	(cAliasLDI)->LDI_QTDE
					_aDQd6[7,1] +=  (cAliasLDI)->LDI_QTDE
				Elseif Alltrim((cAliasLDI)->LDI_CFOP)$cCfopTrans
					_aDQd6[2,1] += 	(cAliasLDI)->LDI_QTDE  
					_aDQd6[7,1] +=  (cAliasLDI)->LDI_QTDE
				Elseif aCad[4]$cMvConge
					_aDQd6[3,1] += 	(cAliasLDI)->LDI_QTDE 
					_aDQd6[7,1] +=  (cAliasLDI)->LDI_QTDE
				Elseif Substr(Alltrim((cAliasLDI)->LDI_CFOP),1,1)$"7" 
					_aDQd6[5,1] += 	(cAliasLDI)->LDI_QTDE  
					_aDQd6[7,1] +=  (cAliasLDI)->LDI_QTDE
				Endif  
			Endif
			_aDQd6[6,nPos4,2] += (cAliasLDI)->LDI_QTDE   
			_aDQd6[7,1] +=  (cAliasLDI)->LDI_QTDE  
		Endif

	Elseif (cAliasLDI)->LDI_TPMOV = '3'  // Ganhos
	
		_aDQd1[9,1] += (cAliasLDI)->LDI_QTDE 
		_aDQd1[9,3] += (cAliasLDI)->LDI_BASEST
		_aDQd1[9,5] += (cAliasLDI)->LDI_VICMST 
		
    Elseif  (cAliasLDI)->LDI_TPMOV = '4'   // Perdas   
   
		_aDQd1[8,1] += (cAliasLDI)->LDI_QTDE 
		_aDQd1[8,3] += (cAliasLDI)->LDI_BASEST
		_aDQd1[8,5] += (cAliasLDI)->LDI_VICMST
		
	Endif    
			
	(cAliasLDI)->(dbSkip())                                                               
Enddo 
  
If !Empty(cMvAEAC) .Or. !Empty(cMvGasC)      
   	_aDQd1[6,4] := Round(_aDQd1[6,5]/_aDQd1[6,3],2)      
Endif

If !Empty(cMvAEAC) .Or. !Empty(cMvB100)
	
	_aDQd1[1,2] := Round(_aDQd1[1,3]/_aDQd1[1,1],2)
	_aDQd1[2,2] := Round(_aDQd1[2,3]/_aDQd1[2,1],2)
	_aDQd1[3,2] := Round(_aDQd1[3,3]/_aDQd1[3,1],2)
	_aDQd1[4,2] := Round(_aDQd1[4,3]/_aDQd1[4,1],2)
	_aDQd1[5,2] := Round(_aDQd1[5,3]/_aDQd1[5,1],2)
	_aDQd1[6,2] := Round(_aDQd1[6,3]/_aDQd1[6,1],2)
	_aDQd1[7,2] := Round(_aDQd1[7,3]/_aDQd1[7,1],2)
	_aDQd1[8,2] := Round(_aDQd1[8,3]/_aDQd1[8,1],2)
	_aDQd1[9,2] := Round(_aDQd1[9,3]/_aDQd1[9,1],2)
	
	_aDQd1[1,4] := Round(_aDQd1[1,5]/_aDQd1[1,3],2)
	_aDQd1[2,4] := Round(_aDQd1[2,5]/_aDQd1[2,3],2)
	_aDQd1[3,4] := Round(_aDQd1[3,5]/_aDQd1[3,3],2)	//Aliquota MÈdia
	_aDQd1[5,4] := Round(_aDQd1[5,5]/_aDQd1[5,3],2) 
	_aDQd1[7,4] := Round(_aDQd1[7,5]/_aDQd1[7,3],2) // Total de SaÌdas 
	_aDQd1[8,4] := Round(_aDQd1[8,5]/_aDQd1[8,3],2)                        
	_aDQd1[9,4] := Round(_aDQd1[9,5]/_aDQd1[9,3],2)

Endif


_aDQd1[10,1] := _aDQd1[1,1] + _aDQd1[3,1] + _aDQd1[7,1] + _aDQd1[9,1] - _aDQd1[8,1] 
_aDQd1[10,2] := _aDQd1[1,2] + _aDQd1[3,2] + _aDQd1[7,2] + _aDQd1[9,2] - _aDQd1[8,2] 
_aDQd1[10,3] := _aDQd1[1,3] + _aDQd1[3,3] + _aDQd1[7,3] + _aDQd1[9,3] - _aDQd1[8,3] 
_aDQd1[10,4] := _aDQd1[1,4] + _aDQd1[3,4] + _aDQd1[7,4] + _aDQd1[9,4] - _aDQd1[8,4] 
_aDQd1[10,5] := _aDQd1[1,5] + _aDQd1[3,5] + _aDQd1[7,5] + _aDQd1[9,5] - _aDQd1[8,5] 

	
If (cAliasLDI)->LDI_TPMOV <> '1'      
	For nUF:= 1 To Len(_aDQd2[8])
		nUfs1  += _aDQd2[8,nUF,2]  
		nUfs2  += _aDQd2[8,nUF,3]
		nUfs3  += _aDQd2[8,nUF,4]
	Next
	_aDQd2[9,1] += _aDQd2[4,1] + _aDQd2[5,1] + _aDQd2[6,1] + _aDQd2[7,1] + nUfs1
	_aDQd2[9,2] += _aDQd2[4,2] + _aDQd2[5,2] + _aDQd2[6,2] + _aDQd2[7,2] + nUfs2
	_aDQd2[9,3] += _aDQd2[4,3] + _aDQd2[5,3] + _aDQd2[6,3] + _aDQd2[7,3] + nUfs3   
Endif         

_aDQd2[13,1] += _aDQd2[12,1] + _aDQd2[11,1]
_aDQd2[14,1] += _aDQd2[12,1] / _aDQd2[11,1]   
		

//////////////////////////
//imprimindo o cabecalho//  
//////////////////////////
ImpCab(_aLCab)            

//////////////////////////
//imprimindo o quadro 1//  
/////////////////////////
FmtLin({},													_aLQd1[01],,,@nLin)
FmtLin({},													_aLQd1[02],,,@nLin)
FmtLin({},													_aLQd1[03],,,@nLin)
FmtLin({},													_aLQd1[04],,,@nLin)
FmtLin({},													_aLQd1[02],,,@nLin)
FmtLin({Transf(_aDQd1[1,1],"@E 999,999,999"),;
Alltrim(Transf(_aDQd1[1,2],"@E 99999999999999.99")),;
Transf(_aDQd1[1,3],"@E 999,999,999"),;
Alltrim(Transf(_aDQd1[1,4],"@E 9999999999999.99")),;
Transf(_aDQd1[1,5],"@E 999,999,999")},	_aLQd1[05],,,@nLin)
FmtLin({},											_aLQd1[02],,,@nLin)
FmtLin({Transf(_aDQd1[2,1],"@E 999,999,999"),;
Alltrim(Transf(_aDQd1[2,2],"@E 99999999999999.99")),;
Transf(_aDQd1[2,3],"@E 999,999,999"),;
Alltrim(Transf(_aDQd1[2,4],"@E 99999999999999.99")),;
Transf(_aDQd1[2,5],"@E 999,999,999")},	_aLQd1[06],,,@nLin)
FmtLin({},											_aLQd1[02],,,@nLin)
FmtLin({Transf(_aDQd1[3,1],"@E 999,999,999"),;
Alltrim(Transf(_aDQd1[3,2],"@E 99999999999999.99")),;
Transf(_aDQd1[3,3],"@E 999,999,999"),;
Alltrim(Transf(_aDQd1[3,4],"@E 99999999999999.99")),;
Transf(_aDQd1[3,5],"@E 999,999,999")},	_aLQd1[07],,,@nLin)
FmtLin({},											_aLQd1[02],,,@nLin)
FmtLin({Transf(_aDQd1[4,1],"@E 999,999,999"),;
Alltrim(Transf(_aDQd1[4,2],"@E 99999999999999.99")),;
Transf(_aDQd1[4,3],"@E 999,999,999"),;
Alltrim(Transf(_aDQd1[4,4],"@E 99999999999999.99")),;
Transf(_aDQd1[4,5],"@E 999,999,999")},	_aLQd1[08],,,@nLin)
FmtLin({},											_aLQd1[02],,,@nLin)
FmtLin({Transf(_aDQd1[5,1],"@E 999,999,999"),;
Alltrim(Transf(_aDQd1[5,2],"@E 99999999999999.99")),;
Transf(_aDQd1[5,3],"@E 999,999,999"),;
Alltrim(Transf(_aDQd1[5,4],"@E 99999999999999.99")),;
Transf(_aDQd1[5,5],"@E 999,999,999")},	_aLQd1[09],,,@nLin)
FmtLin({},											_aLQd1[02],,,@nLin)
FmtLin({Transf(_aDQd1[6,1],"@E 999,999,999"),;
Alltrim(Transf(_aDQd1[6,2],"@E 99999999999999.99")),;
Transf(_aDQd1[6,3],"@E 999,999,999"),;
Alltrim(Transf(_aDQd1[6,4],"@E 99999999999999.99")),;
Transf(_aDQd1[6,5],"@E 999,999,999")},	_aLQd1[10],,,@nLin)
FmtLin({},											_aLQd1[02],,,@nLin)
FmtLin({Transf(_aDQd1[7,1],"@E 999,999,999"),;
Alltrim(Transf(_aDQd1[7,2],"@E 99999999999999.99")),;
Transf(_aDQd1[7,3],"@E 999,999,999"),;
Alltrim(Transf(_aDQd1[7,4],"@E 99999999999999.99")),;
Transf(_aDQd1[7,5],"@E 999,999,999")},	_aLQd1[11],,,@nLin)
FmtLin({},											_aLQd1[02],,,@nLin)
FmtLin({Transf(_aDQd1[8,1],"@E 999,999,999"),;
Alltrim(Transf(_aDQd1[8,2],"@E 99999999999999.99")),;
Transf(_aDQd1[8,3],"@E 999,999,999"),;
Alltrim(Transf(_aDQd1[8,4],"@E 99999999999999.99")),;
Transf(_aDQd1[8,5],"@E 999,999,999")},	_aLQd1[12],,,@nLin)
FmtLin({},											_aLQd1[02],,,@nLin)
FmtLin({Transf(_aDQd1[9,1],"@E 999,999,999"),;
Alltrim(Transf(_aDQd1[9,2],"@E 99999999999999.99")),;
Transf(_aDQd1[9,3],"@E 999,999,999"),;
Alltrim(Transf(_aDQd1[9,4],"@E 99999999999999.99")),;
Transf(_aDQd1[9,5],"@E 999,999,999")},	_aLQd1[13],,,@nLin)
FmtLin({},											_aLQd1[02],,,@nLin) 
FmtLin({Transf(_aDQd1[10,1],"@E 999,999,999"),;
Alltrim(Transf(_aDQd1[10,2],"@E 99999999999999.99")),;
Transf(_aDQd1[10,3],"@E 999,999,999"),;
Alltrim(Transf(_aDQd1[10,4],"@E 9999999999999.99")),;
Transf(_aDQd1[10,5],"@E 999,999,999")},	_aLQd1[14],,,@nLin)
FmtLin({},											_aLQd1[15],,,@nLin)

T_IRodAnexo(_aLRod)  

nLin := 1 
ImpCab(_aLCab)

//////////////////////////
//Imprimindo o quadro 2 //
//////////////////////////
FmtLin({},													_aLQd2[01],,,@nLin)
FmtLin({},													_aLQd2[02],,,@nLin)
FmtLin({},													_aLQd2[03],,,@nLin)
FmtLin({},													_aLQd2[04],,,@nLin)
FmtLin({},													_aLQd2[05],,,@nLin)
FmtLin({Transf(_aDQd2[1,1],"@E 99,999,999.99"),;
Transf(_aDQd2[1,2],"@E 99,999,999.99"),;
Transf(_aDQd2[1,3],"@E 99,999,999.99")},	_aLQd2[06],,,@nLin)
FmtLin({},									   				_aLQd2[07],,,@nLin)
FmtLin({},													_aLQd2[08],,,@nLin)
  
For nI:= 1 To Len(_aDQd2[2])
	FmtLin({Transf(_aDQd2[2,nI,1],"@R 99.999.999/9999-99"),;
	Transf(_aDQd2[2,nI,2],"@E 99,999,999.99"),;
	Transf(_aDQd2[2,nI,3],"@E 99,999,999.99"),;
	Transf(_aDQd2[2,nI,4],"@E 99,999,999.99")},	_aLQd2[09],,,@nLin)     
Next           

FmtLin({Transf(_aDQd2[3,1],"@E 99,999,999.99"),;
Transf(_aDQd2[3,2],"@E 99,999,999.99"),;
Transf(_aDQd2[3,3],"@E 99,999,999.99")},	_aLQd2[10],,,@nLin)
FmtLin({},													_aLQd2[11],,,@nLin)

FmtLin({},													_aLQd2[12],,,@nLin)

FmtLin({Transf(_aDQd2[4,1],"@E 99,999,999.99"),;
Transf(_aDQd2[4,2],"@E 99,999,999.99"),;
Transf(_aDQd2[4,3],"@E 99,999,999.99")},	_aLQd2[13],,,@nLin)

FmtLin({Transf(_aDQd2[5,1],"@E 99,999,999.99"),;
Transf(_aDQd2[5,2],"@E 99,999,999.99"),;
Transf(_aDQd2[5,3],"@E 99,999,999.99")},	_aLQd2[14],,,@nLin)
                  
FmtLin({Transf(_aDQd2[6,1],"@E 99,999,999.99"),;
Transf(_aDQd2[6,2],"@E 99,999,999.99"),;
Transf(_aDQd2[6,3],"@E 99,999,999.99")},	_aLQd2[15],,,@nLin)
                
FmtLin({Transf(_aDQd2[7,1],"@E 99,999,999.99"),;
Transf(_aDQd2[7,2],"@E 99,999,999.99"),;
Transf(_aDQd2[7,3],"@E 99,999,999.99")},	_aLQd2[16],,,@nLin)

For nUF:= 1 To Len(_aDQd2[8])
	FmtLin({Transf(_aDQd2[8,nUF,1],"@!"),;
	Transf(_aDQd2[8,nUF,2],"@E 99,999,999.99"),;
	Transf(_aDQd2[8,nUF,3],"@E 99,999,999.99"),;
	Transf(_aDQd2[8,nUF,4],"@E 99,999,999.99")},	_aLQd2[17],,,@nLin)
Next
               
FmtLin({Transf(_aDQd2[9,1],"@E 999,999,999.99"),;
Transf(_aDQd2[9,2],"@E 999,999,999.99"),;
Transf(_aDQd2[9,3],"@E 999,999,999.99")},	_aLQd2[18],,,@nLin)

FmtLin({},													_aLQd2[19],,,@nLin)               
FmtLin({Transf(_aDQd2[10,1],"@E 99,999,999.99"),;
Transf(_aDQd2[10,2],"@E 99,999,999.99"),;
Transf(_aDQd2[10,3],"@E 99,999,999.99")},	_aLQd2[20],,,@nLin)              
FmtLin({},													_aLQd2[21],,,@nLin)
FmtLin({},													_aLQd2[19],,,@nLin) 


FmtLin({Transf(_aDQd2[11,1],"@E 99,999,999.99"),;
Transf(_aDQd2[11,2],"@E 99,999,999.99"),;
Transf(_aDQd2[11,3],"@E 99,999,999.99")},	_aLQd2[22],,,@nLin) 
FmtLin({},													_aLQd2[23],,,@nLin)
FmtLin({},													_aLQd2[19],,,@nLin) 

FmtLin({Transf(_aDQd2[12,1],"@E 99,999,999.99"),;
Transf(_aDQd2[12,2],"@E 99,999,999.99"),;
Transf(_aDQd2[12,3],"@E 99,999,999.99")},	_aLQd2[24],,,@nLin)
FmtLin({},													_aLQd2[25],,,@nLin) 
FmtLin({},													_aLQd2[19],,,@nLin)  


FmtLin({Transf(_aDQd2[13,1],"@E 99,999,999.99"),;
Transf(_aDQd2[13,2],"@E 99,999,999.99"),;
Transf(_aDQd2[13,3],"@E 99,999,999.99")},	_aLQd2[26],,,@nLin)
FmtLin({},													_aLQd2[27],,,@nLin) 
FmtLin({},													_aLQd2[19],,,@nLin) 

FmtLin({},													_aLQd2[28],,,@nLin)
FmtLin({Transf(_aDQd2[14,1],"@E 99,999,999.99"),;
Transf(_aDQd2[14,2],"@E 99,999,999.99"),;
Transf(_aDQd2[14,3],"@E 99,999,999.99")},	_aLQd2[29],,,@nLin) 
FmtLin({},													_aLQd2[30],,,@nLin)
FmtLin({},													_aLQd2[31],,,@nLin)

T_IRodAnexo(_aLRod)  
nLin := 1 
ImpCab(_aLCab) 

/////////////////////
//Imprimir quadro 3//
/////////////////////
FmtLin({},													_aLQd3[01],,,@nLin)
FmtLin({},													_aLQd3[02],,,@nLin)
FmtLin({},													_aLQd3[03],,,@nLin)
FmtLin({},													_aLQd3[04],,,@nLin)
FmtLin({},													_aLQd3[05],,,@nLin)
FmtLin({},													_aLQd3[06],,,@nLin)
FmtLin({},													_aLQd3[07],,,@nLin)

For nUF:= 1 To Len(_aDQd3[1])
	FmtLin({Transf(_aDQd3[1,nUF,1],"@!"),;
	Transf(_aDQd3[1,nUF,2],"@E 999,999,999"),;
	Alltrim(Transf(_aDQd3[1,nUF,3],"@E 99999999999999.99")),;
	Transf(_aDQd3[1,nUF,4],"@E 999,999,999"),;
	Transf(_aDQd3[1,nUF,5],"@E 999,999,999"),;
	Alltrim(Transf(_aDQd3[1,nUF,6],"@E 99999999999999.99")),;
	Transf(_aDQd3[1,nUF,7],"@E 999,999,999")},	_aLQd3[8],,,@nLin)
Next
               
FmtLin({Transf(_aDQd3[2,1],"@E 999,999,999"),;
Alltrim(Transf(_aDQd3[2,2],"@E 999,999,999")),;
Transf(_aDQd3[2,3],"@E 999,999,999"),;
Transf(_aDQd3[2,4],"@E 999,999,999"),;
Alltrim(Transf(_aDQd3[2,5],"@E 99999999999999.99")),;
Transf(_aDQd3[2,6],"@E 999,999,999")},	_aLQd3[9],,,@nLin) 
FmtLin({},													_aLQd3[10],,,@nLin)


T_IRodAnexo(_aLRod)  

nLin := 1 
ImpCab(_aLCab) 

_aDQd4 := aSort(_aDQd4,,,{|x,y| x[1]+x[7] < y[1]+y[7] })

//////////////////////////
//Imprimindo o Quadro 4///
//////////////////////////
FmtLin({},	_aLQd4[01],,,@nLin)
if len(_aDQd4) >= 1
	_cCNPJ := "@@@@"
	for i:=1 to len(_aDQd4)
		if _aDQd4[i,1] <> _cCNPJ
			if Alltrim(_cCNPJ)<>"@@@@"
				FmtLin({"TOTAL DO REMETENTE",;
				Transf(_aSTot3[1],"@E 999,999,999"),;
				Transf(_aSTot3[2],"@E 999,999,999"),;
				Transf(_aSTot3[3],"@E 999,999,999"),;  
			    Alltrim(Transf(_aSTot3[4],"@E 99999999999999.99")),; 
				Transf(_aSTot3[5],"@E 999,999,999")},	_aLQd4[14],,,@nLin)
				FmtLin({},											_aLQd4[15],,,@nLin)
			endif 

			
			FmtLin({},				_aLQd4[02],,,@nLin)
			FmtLin({Transf(_aDQd4[i,1],"@R 99.999.999/9999-99"),;
			_aDQd4[i,2],;
			""},			_aLQd4[03],,,@nLin)	//
			FmtLin({},				_aLQd4[04],,,@nLin)
			FmtLin({_aDQd4[i,3]},	_aLQd4[05],,,@nLin)	//
			FmtLin({},				_aLQd4[06],,,@nLin)
			FmtLin({_aDQd4[i,4],;
			_aDQd4[i,6]},	_aLQd4[07],,,@nLin)	//
			FmtLin({},				_aLQd4[08],,,@nLin)
			FmtLin({},				_aLQd4[09],,,@nLin)
			FmtLin({},				_aLQd4[10],,,@nLin)
			FmtLin({},				_aLQd4[11],,,@nLin)
			FmtLin({},				_aLQd4[13],,,@nLin)
			_cCNPJ := _aDQd4[i,1]
			_aSTot3 := {0,0,0,0,0,0}
		endif
		FmtLin({_aDQd4[i,7],;
		_aDQd4[i,8],;
		_aDQd4[i,9],;
		_aDQd4[i,10],;
		_aDQd4[i,11],;
		Transf(_aDQd4[i,12],"@E 999,999,999"),;
		Transf(_aDQd4[i,13],"@E 999,999,999"),;
		Transf(_aDQd4[i,14],"@E 999,999,999"),;
		Alltrim(Transf(_aDQd4[i,15],"@E 99999999999999.99")),;
		Transf(_aDQd4[i,16],"@E 999,999,999")},	_aLQd4[12],,,@nLin)
		FmtLin({},											_aLQd4[13],,,@nLin)
		
		//////////////////////////////////////
		//incremento dos totais e subtotais///   
		//////////////////////////////////////
		_aSTot3[1] += _aDQd4[i,12]
		_aSTot3[2] += _aDQd4[i,13]
		_aSTot3[3] += _aDQd4[i,14]
		_aSTot3[4] += Round(_aDQd4[i,15],2)
		_aSTot3[5] += _aDQd4[i,16]
		                          
		_aGTot3[1] += _aDQd4[i,12]
		_aGTot3[2] += _aDQd4[i,13]
		_aGTot3[3] += _aDQd4[i,14]   
		_aGTot3[4] += Round(_aDQd4[i,15],2)
		_aGTot3[5] += _aDQd4[i,16]
		
		if nLin+13 > 70
					
			
			ImpCab(_aLCab)
			FmtLin({},				_aLQd4[01],,,@nLin)
			FmtLin({},				_aLQd4[02],,,@nLin)
			FmtLin({Transf(_aDQd4[i,1],"@R 99.999.999/9999-99"),;
			_aDQd4[i,2],;
			""},			_aLQd4[03],,,@nLin)	//
			FmtLin({},				_aLQd4[04],,,@nLin)
			FmtLin({_aDQd4[i,3]},	_aLQd4[05],,,@nLin)	//
			FmtLin({},				_aLQd4[06],,,@nLin)
			FmtLin({_aDQd4[i,4],;
			_aDQd4[i,6]},	_aLQd4[07],,,@nLin)	//
			FmtLin({},				_aLQd4[08],,,@nLin)
			FmtLin({},				_aLQd4[09],,,@nLin)
			FmtLin({},				_aLQd4[10],,,@nLin)
			FmtLin({},				_aLQd4[11],,,@nLin)
		endif

	next
	
	FmtLin({"TOTAL DO REMETENTE",;
	Transf(_aSTot3[1],"@E 999,999,999"),;
	Transf(_aSTot3[2],"@E 999,999,999"),;
	Transf(_aSTot3[3],"@E 999,999,999"),; 
	Alltrim(Transf(_aSTot3[4],"@E 99999999999999.99")),;
	Transf(_aSTot3[5],"@E 999,999,999")},	_aLQd4[14],,,@nLin)
	FmtLin({},											_aLQd4[15],,,@nLin)
	
	FmtLin({"TOTAL DO RECEBIMENTOS",;
	Transf(_aGTot3[1],"@E 999,999,999"),;
	Transf(_aGTot3[2],"@E 999,999,999"),;
	Transf(_aGTot3[3],"@E 999,999,999"),;
	Alltrim(Transf(_aGTot3[4],"@E 99999999999999.99")),;         
	Transf(_aGTot3[5],"@E 999,999,999")},	_aLQd4[14],,,@nLin)
	FmtLin({},		   									_aLQd4[15],,,@nLin)
else
	T_ISemMovAnexo()
endif 
T_IRodAnexo(_aLRod)


nLin := 1 
ImpCab(_aLCab) 

_aDQd5 := aSort(_aDQd5,,,{|x,y| x[1]+x[7] < y[1]+y[7] })

///////////////////////////
//Imprimindo o Quadro 5 ///  
///////////////////////////
FmtLin({},	_aLQd5[01],,,@nLin)
if len(_aDQd5) >= 1
	_cCNPJ := "@@@@"
	for i:=1 to len(_aDQd5)
		if _aDQd5[i,1] <> _cCNPJ
			if Alltrim(_cCNPJ)<>"@@@@"
				FmtLin({"TOTAL DO REMETENTE",;
				Transf(_aSTot3[1],"@E 999,999,999"),;
				Transf(_aSTot3[2],"@E 999,999,999"),;
				Transf(_aSTot3[3],"@E 999,999,999"),;
				Alltrim(Transf(_aSTot3[4],"@E 99999999999999.99")),;
				Transf(_aSTot3[5],"@E 999,999,999")},	_aLQd5[14],,,@nLin)
				FmtLin({},											_aLQd5[15],,,@nLin)
			endif 

				FmtLin({},				_aLQd5[02],,,@nLin)
				FmtLin({Transf(_aDQd5[i,1],"@R 99.999.999/9999-99"),;
				_aDQd5[i,2],;
				""},			_aLQd5[03],,,@nLin)	//
				FmtLin({},				_aLQd5[04],,,@nLin)
				FmtLin({_aDQd5[i,3]},	_aLQd5[05],,,@nLin)	//
				FmtLin({},				_aLQd5[06],,,@nLin)
				FmtLin({_aDQd5[i,4],;
				_aDQd5[i,6]},	_aLQd5[07],,,@nLin)	//
				FmtLin({},				_aLQd5[08],,,@nLin)
				FmtLin({},				_aLQd5[09],,,@nLin)
				FmtLin({},				_aLQd5[10],,,@nLin)
				FmtLin({},				_aLQd5[11],,,@nLin)
				FmtLin({},				_aLQd5[13],,,@nLin)
				_cCNPJ := _aDQd5[i,1]
				_aSTot3 := {0,0,0,0,0,0}   
			endif

		FmtLin({_aDQd5[i,7],;
		_aDQd5[i,8],;
		_aDQd5[i,9],;
		_aDQd5[i,10],;
		_aDQd5[i,11],;
		Transf(_aDQd5[i,12],"@E 999,999,999"),;
		Transf(_aDQd5[i,13],"@E 999,999,999"),;
		Transf(_aDQd5[i,14],"@E 999,999,999"),;
		Alltrim(Transf(_aDQd5[i,15],"@E 99999999999999.99")),;
		Transf(_aDQd5[i,16],"@E 999,999,999")},	_aLQd5[12],,,@nLin)
		FmtLin({},											_aLQd5[13],,,@nLin)    
		
		///////////////////////////////////////
		//incremento dos totais e subtotais ///   
		///////////////////////////////////////
		_aSTot3[1] += _aDQd5[i,12]
		_aSTot3[2] += _aDQd5[i,13]
		_aSTot3[3] += _aDQd5[i,14]
		_aSTot3[4] += Round(_aDQd5[i,15],2)
		_aSTot3[5] += _aDQd5[i,16]
		                          
		_aGTot3[1] += _aDQd5[i,12]
		_aGTot3[2] += _aDQd5[i,13]
		_aGTot3[3] += _aDQd5[i,14]
		_aGTot3[4] += Round(_aDQd5[i,15],2)
		_aGTot3[5] += _aDQd5[i,16]
   

		if nLin+13 > 70
					
			
			ImpCab(_aLCab)
			FmtLin({},				_aLQd5[01],,,@nLin)
			FmtLin({},				_aLQd5[02],,,@nLin)
			FmtLin({Transf(_aDQd5[i,1],"@R 99.999.999/9999-99"),;
			_aDQd5[i,2],;
			""},			_aLQd5[03],,,@nLin)	//
			FmtLin({},				_aLQd5[04],,,@nLin)
			FmtLin({_aDQd5[i,3]},	_aLQd5[05],,,@nLin)	//
			FmtLin({},				_aLQd5[06],,,@nLin)
			FmtLin({_aDQd5[i,4],;
			_aDQd5[i,6]},	_aLQd5[07],,,@nLin)	//
			FmtLin({},				_aLQd5[08],,,@nLin)
			FmtLin({},				_aLQd5[09],,,@nLin)
			FmtLin({},				_aLQd5[10],,,@nLin)
			FmtLin({},				_aLQd5[11],,,@nLin)
			FmtLin({},				_aLQd5[13],,,@nLin)
		endif

	next
	
	FmtLin({"TOTAL DO REMETENTE",;       
	Transf(_aSTot3[1],"@E 999,999,999"),;
	Transf(_aSTot3[2],"@E 999,999,999"),;
	Transf(_aSTot3[3],"@E 999,999,999"),; 
	Alltrim(Transf(_aSTot3[4],"@E 99999999999999.99")),; 
	Transf(_aSTot3[5],"@E 999,999,999")},	_aLQd5[14],,,@nLin)
	FmtLin({},											_aLQd5[15],,,@nLin)
	
	FmtLin({"TOTAL DO RECEBIMENTOS",;
	Transf(_aGTot3[1],"@E 999,999,999"),;
	Transf(_aGTot3[2],"@E 999,999,999"),;
	Transf(_aGTot3[3],"@E 999,999,999"),;
	Alltrim(Transf(_aGTot3[4],"@E 99999999999999.99")),;         
	Transf(_aGTot3[5],"@E 999,999,999")},	_aLQd5[14],,,@nLin)
	FmtLin({},		   									_aLQd5[15],,,@nLin)
else
	T_ISemMovAnexo()
endif 
T_IRodAnexo(_aLRod)

nLin := 1 
ImpCab(_aLCab)         

///////////////////////
// imprime guadro 6 ///    
///////////////////////
FmtLin({},													_aLQd6[01],,,@nLin)
FmtLin({},													_aLQd6[02],,,@nLin)
FmtLin({},													_aLQd6[03],,,@nLin)
FmtLin({Transf(_aDQd6[1,1],"@E 9,999,999.99")},	_aLQd6[04],,,@nLin)
FmtLin({Transf(_aDQd6[2,1],"@E 9,999,999.99")},	_aLQd6[05],,,@nLin)
FmtLin({Transf(_aDQd6[3,1],"@E 9,999,999.99")},	_aLQd6[06],,,@nLin)
FmtLin({Transf(_aDQd6[4,1],"@E 9,999,999.99")},	_aLQd6[07],,,@nLin)
FmtLin({Transf(_aDQd6[5,1],"@E 9,999,999.99")},	_aLQd6[08],,,@nLin)

For nUF:= 1 To Len(_aDQd6[6])
	FmtLin({Transf(_aDQd6[6,nUF,1],"@!"),;
	Transf(_aDQd6[6,nUF,2],"@E 9,999,999.99")},	_aLQd6[09],,,@nLin)
Next
FmtLin({Transf(_aDQd6[7,1],"@E 9,999,999.99")},	_aLQd6[10],,,@nLin)
FmtLin({},													_aLQd6[11],,,@nLin)


T_IRodAnexo(_aLRod)


//////////////////////////////////////////
//≥ Finaliza a execucao do relatorio...///
//////////////////////////////////////////
Set Device to Screen

////////////////////////////////////////////////////////////////
//≥ Se impressao em disco, chama o gerenciador de impressao...//
////////////////////////////////////////////////////////////////

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao≥ ImpCab       ≥                               ≥      ≥          ≥±±
±±¿ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function ImpCab(_aLCab)
Local aTpEmp := {"","","",""}
if mv_tpemp == 1	//TRR
	aTpEmp[1] := "X"
elseif mv_tpemp == 2	//Distribuidora
	aTpEmp[2] := "X"
elseif mv_tpemp == 3	//Importador
	aTpEmp[3] := "X"
else		//Outros
	aTpEmp[4] := "X"
endif
nLin := 0
FmtLin({},															_aLCab[01],,,@nLin)
FmtLin({},															_aLCab[02],,,@nLin)
FmtLin({},															_aLCab[03],,,@nLin)
FmtLin({},															_aLCab[04],,,@nLin)
FmtLin({T_NomeMes(Val(mv_par01)),;
mv_par02,;
"AEAC MISTURA",;
"DIS - DISTRIBUIDOR",;
Str(nPag++,2)},														_aLCab[05],,,@nLin)
FmtLin({},															_aLCab[06],,,@nLin)
FmtLin({},															_aLCab[07],,,@nLin)
FmtLin({},															_aLCab[08],,,@nLin)
FmtLin({Transf(SM0->M0_CGC,"@R 99.999.999/9999-99"),;
SM0->M0_INSC},												_aLCab[09],,,@nLin)
FmtLin({},															_aLCab[10],,,@nLin)
FmtLin({SM0->M0_NOMECOM},											_aLCab[11],,,@nLin)
FmtLin({},															_aLCab[12],,,@nLin)
FmtLin({AllTrim(SM0->M0_ENDENT)+" - "+AllTrim(SM0->M0_COMPENT)+" - "+AllTrim(SM0->M0_CIDENT),;
SM0->M0_ESTENT},											_aLCab[13],,,@nLin)
FmtLin({},															_aLCab[14],,,@nLin)
Return()
       