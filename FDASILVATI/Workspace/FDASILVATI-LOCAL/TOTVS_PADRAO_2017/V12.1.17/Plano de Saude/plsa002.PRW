#INCLUDE "plsa002.ch"
#include "PLSMGER.CH"
#include "PROTHEUS.CH"
#include "PLSMCCR.CH"                                               
STATIC aVetSE2  := {}
STATIC aDadSE2  := {}
STATIC aCabSE2  := {}
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA002 ³ Autor ³ Daher				  ³ Data ³ 27.02.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ NFSS					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA002
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aRotina   := { 	{ STR0042        , 'AxPesqui' , 0 , K_Pesquisar  	},; 
                        { STR0043       , 'PL002MOV' , 0 , K_Visualizar 	},; 
                        { STR0044          , 'PL002MOV' , 0 , K_Incluir    	},; 
                        { STR0045          , 'PL002MOV' , 0 , K_Alterar    	},;
                        { STR0046          , 'PL002MOV' , 0 , K_Excluir    	},;
                        { STR0047			, 'PL002VIN' , 0 , K_Excluir 		},;
                        { STR0048  , 'PL002REP' , 0 , K_Excluir }}
                         
Private cFilter	  := ""                
Private cCadastro := STR0001 //"NFSS - Nota Fiscal de Serviços de Saúde"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
P002HLP()
B48->(DbSetOrder(1))
B48->(DbGoTop())
B48->(mBrowse(006,001,022,075,"B48",,,,,,))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PL002MOV ³ Autor ³ Daher					³ Data ³ 29.02.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Movimentacao do NFSS					                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PL002MOV(cAlias,nReg,nOpc)
LOCAL I__f      := 0
Local nOpca	    := 0
LOCAL aChave 	:= {}
LOCAL aButtons	:= {}
LOCAL bOk		:= {|| nOpca:=1,If(P002Final(oEnchoice:aGets,oEnchoice:aTela,oEnchoice,nOpc),oDlg:End(),nOpca:=2),If(nOpca==1,oDlg:End(),.F.) }
LOCAL bCancel	:= {|| oDlg:End() }
LOCAL aSize 	:= MsAdvSize()
LOCAL aObjects  := {}
LOCAL aInfo 	:= {} 
LOCAL aPosObj 	:= {}
LOCAL oDlg       
LOCAL oEnchoice  
LOCAL oFolder  

If nOpc == K_Alterar .or. nOpc == K_Excluir
	BD6->(DbSetOrder(15))
	BD7->(DbSetOrder(7))
	BE4->(DbSetOrder(12))
	BD5->(DbSetOrder(10))
	If BD6->(MsSeek(xFilial("BD6")+B48->B48_SEQNFS)) .OR. BD7->(MsSeek(xFilial("BD7")+B48->B48_SEQNFS)) .OR.;
	   BD5->(MsSeek(xFilial("BD5")+B48->B48_SEQNFS)) .OR. BE4->(MsSeek(xFilial("BE4")+B48->B48_SEQNFS)) 
    	Help(" ",1,"PLSA002003")                                         
    	return
	Endif
Endif

AAdd( aObjects, { 100, 200, .T., .T. } )
AAdd( aObjects, { 200, 100, .T., .T.,.T. } )

aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Dialogo...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],0 To aSize[6],aSize[5] OF oMainWnd PIXEL 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta dados do cabecalho...                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == K_Incluir
	Copy "B48" TO Memory Blank
Else
	Copy "B48" TO MEMORY
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Enchoice...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ          
Store Header "SE2" TO aCabSE2 For .T.
Store COLS Blank "SE2" TO aDadSE2 FROM aCabSE2
	
Zero()
oEnchoice := MsMGet():New(cAlias,nReg,nOpc,,,,,aPosObj[1],,,,,,oDlg,,,.F.)
oFolder   := TFolder():New(aPosObj[2,1],aPosObj[2,2],{STR0002},{""},oDlg,,,,.T.,.F.,aPosObj[2,3],aPosObj[2,4]+15)  //"Últimos Pagamentos Efetuados"
oBrwSE2 := TPLSBrw():New(002,001,aPosObj[2][3],aPosObj[2][4],nil  ,oFolder:aDialogs[1],nil    , nil      ,nil    ,nil  , nil, .T.  ,nil   ,.T.   ,nil   ,aCabSE2 ,aDadSE2 ,.F.      ,"SE2" ,K_Visualizar,STR0003,nil,nil,nil,aVetSE2) //"Pagamentos"

If nOpc == K_Visualizar .OR. nOpc == K_Alterar .OR. nOpc == K_Excluir
	PL002RDA(M->B48_CODRDA,.F.)//carga no acols do se2
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa o Dialogo...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE MSDIALOG oDlg ON INIT Eval({ || EnchoiceBar(oDlg,bOk,bCancel,.F.,aButtons)  })
	
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PL002RDA ³ Autor ³ Daher					³ Data ³ 29.02.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao campo						                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
                            
Function PL002RDA(cCodRDA,lValid)

LOCAL lRet     := .F.
LOCAL nI	   := 1 
LOCAL nJ	   := 1           
LOCAL nValTot  := 0
LOCAL cAnoBase := ""
LOCAL cMesBase := ""
LOCAL cAnoMesA := ""
LOCAL cCodFor  := ""
LOCAL cCodLoja := ""
LOCAL aVetBKP  := {}           
LOCAL aDadBKP  := {}

If Empty(cCodRDA)
	aDadSE2  := {}    
	aVetSE2  := {}    
	lRet     := .T.
	Store COLS Blank "SE2" TO aDadSE2 FROM aCabSE2
	oBrwSE2:SetArray(aDadSE2)            
	oBrwSE2:aVetTrab := aClone(aVetSE2)
	oBrwSE2:nQtdLin  := Len(aDadSE2)
	oBrwSE2:ForceRefresh()
	M->B48_VLRMED := 0
Else
 	If lValid
 		lRet  := BAU->(ExistCpo("BAU"))
	Else     
		BAU->(DbSetOrder(1))
		lRet  := BAU->(MsSeek(xFilial("BAU")+cCodRDA))
	Endif
	If lRet
		aDadSE2  := {}    
		aVetSE2  := {}    
		cCodFor  := BAU->BAU_CODSA2
		cCodLoja := BAU->BAU_LOJSA2 
		If Empty(M->B48_EMISSA)
			cAnoBase := subs(dtos(dDataBase),1,4)
			cMesBase := subs(dtos(dDataBase),5,2)
	    Else
	    	cAnoBase := subs(dtos(M->B48_EMISSA),1,4)
			cMesBase := subs(dtos(M->B48_EMISSA),5,2)
	    Endif
	                
		
		SE2->(DbSetOrder(10))          
		              
		If SE2->(MsSeek(xFilial("SE2")+cCodFor+cCodLoja))
	    	//busco os ultimos 12 meses
	    	For nI:=1 to 12
				                                            
		    	If SE2->(MsSeek(xFilial("SE2")+cCodFor+cCodLoja+cAnoBase+cMesBase))
			    	                                                         
			    	aVetBKP := {}           
			    	aDadBKP := {}                                              
			    	                                                                 
			    	Store COLS "SE2" TO aDadBKP FROM aCabSE2 VETTRAB aVetSE2 While ;
			    	SE2->(E2_FILIAL+E2_FORNECE+E2_LOJA+E2_ANOBASE+E2_MESBASE) == ;
			    	xFilial("SE2")+cCodFor+cCodLoja+cAnoBase+cMesBase
		                          
		        	For nJ:=1 to Len(aDadBKP) 	
		        	   aadd(aDadSE2,aDadBKP[nJ])                      		                  		 
		        	Next
		        	
		        Endif
		           
		        cAnoMesA := PLSDIMAM(cAnoBase,cMesBase,"0")
				cAnoBase := subs(cAnoMesA,1,4)
				cMesBase := subs(cAnoMesA,5,2)
				
		    Next    
		    
	    Else
	    	Store COLS Blank "SE2" TO aDadSE2 FROM aCabSE2
	    Endif
		oBrwSE2:SetArray(aDadSE2)            
		oBrwSE2:aVetTrab := aClone(aVetSE2)
		oBrwSE2:nQtdLin  := Len(aDadSE2)
		oBrwSE2:ForceRefresh()
		For nI:=1 to Len(aDadSE2) 
			nValTot += aDadSE2[nI][PLRETPOS("E2_VALOR",aCabSE2,.F.)]
		Next         
		M->B48_VLRMED := nValTot/(nI-1)
	Endif
Endif

Return lRet          

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ P002Final³ Autor ³ Daher					³ Data ³ 29.02.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina final	de validacao			                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function P002Final(aGets,aTela,oEncAut,nOpc)

If nOpc == K_Visualizar
	Return(.T.)
Endif        

If !Obrigatorio(oEncAut:aGets,oEncAut:aTela)
   Return(.F.)
Endif

If ExistBlock("PLS002OK")
	If !ExecBlock("PLS002OK",.F.,.F., {nOpc})
		Return(.F.)
	Endif	
Endif	                                   
//inicio a gravacao  
nH  := PLSAbreSem("PL002PAR.SMF")
If nOpc == K_Incluir
	M->B48_SEQNFS := PLSA625Cd("B48_SEQNFS","B48",1,"D_E_L_E_T_"," ")
Endif
PLUPTENC("B48",nOpc)
PLSFechaSem(nH,"PL002PAR.SMF")   

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³P002HLP   ºAutor  ³Daher			     º Data ³  04/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ 											                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static function P002HLP()
PutHelp("PPLSA002001",{STR0004,"",},{},{},.f.)   //"Não foi possível utilizar a pesquisa."
PutHelp("SPLSA002001",{STR0005,STR0006,STR0007},{},{},.f.)   //"Os campos BD7_CODOPE,BD7_CODLDP,"###"BD7_CODPEG,BD7_NUMERO,BD7_SEQUEN"###"e BD7_NUMIMP devem estar no browse."

PutHelp("PPLSA002002",{STR0008},{},{},.f.)   //"Não foi possível vincular guias."
PutHelp("SPLSA002002",{STR0009},{},{},.f.)   //"O período informado não é válido."

PutHelp("PPLSA002003",{STR0010,STR0011},{},{},.f.)   //"Não foi possível alterar/excluir"###"a NFSS selecionada."
PutHelp("SPLSA002003",{STR0012,STR0013,STR0014},{},{},.f.)   //"Existem vínculos nas contas médicas"###"para o sequencial da NFSS "###"selecionada."

PutHelp("PPLSA002004",{STR0015,STR0016},{},{},.f.)   //"Não será possível a manipulação dos"###"vínculos da NFSS selecionada."
PutHelp("SPLSA002004",{STR0017,"",""},{},{},.f.)   //"A nota já se encontra fechada."

Return					    
					                                           


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PL002VIN  ºAutor  ³Daher			     º Data ³  04/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ 											                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PL002VIN()   
LOCAL nInd     := 0
LOCAL aCampos  := {}         
LOCAL aAuxFld  := {}
LOCAL bEnd     := { || oDlg:End() }      
LOCAL aPeriod  := GetPeriod()     
LOCAL cTitulo  := STR0018 //"Vinculação de subitens"
LOCAL cCampos  := "BD7_CODOPE,BD7_CODLDP,BD7_CODPEG,BD7_NUMERO,BD7_SEQUEN,BD7_CODPRO,BD7_NOMUSR,BD7_NUMIMP,BD7_CODUNM,BD7_OK,BD7_SEQNFS,BD7_VLRPAG,BD7_BLOPAG"

LOCAL cSeqNFS  := B48->B48_SEQNFS
LOCAL cCodRDA  := B48->B48_CODRDA
LOCAL cStatus  := B48->B48_STATUS
LOCAL dDatDe
LOCAL dDatAte
LOCAL lFlag	   := .F.

PRIVATE lCheck   := .T.
PRIVATE oBrowse
PRIVATE oDlg                               
PRIVATE oCheck
PRIVATE cMarkBr  

while !aPeriod[1] 
	aPeriod := GetPeriod()
enddo        
dDatDe  := aPeriod[2]
dDatAte := aPeriod[3]                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca campos que serao exibidos no browse...                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
STORE FIELDS "BD7" TO aAuxFld FOR AllTrim(SX3->X3_CAMPO) $ cCampos

SX3->(DbSetOrder(2))
For nInd := 1 To Len(aAuxFld)
    If SX3->(MsSeek(aAuxFld[nInd]))
       aadd(aCampos,{SX3->X3_CAMPO,X3TITULO()})
    Endif   
Next
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Dialog...                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize := MsAdvSize()
aObjects := {}       
AAdd( aObjects, { 100, 1, .F., .T., .F. } )
AAdd( aObjects, { 1, 1, .T., .T., .F. } )

aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects, .t., .t. )	
aPosObj[1][1] += 10
aPosObj[2][3] -= 14

DEFINE MSDIALOG oDlg TITLE cTitulo FROM aSize[7],0 TO aSize[6],aSize[5] OF GetWndDefault() Pixel
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Botoes de opcoes...                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TButton():New(007,008, STR0019          , , { || BD7->(AxPesqui()) , oBrowse:oBrowse:Refresh() } , 052, 010 ,,,,.T.)  //"Pesquisar"
TGroup():New(aPosObj[1][1],aPosObj[1][2],aPosObj[1][3],aPosObj[1][4],STR0020,, , ,.T.)  //"Opções"
TButton():New(036,008, STR0021 , , { || Proc2BarGauge ( { || A002TitMar(.T.,cSeqNFS,cCodRDA,dDatDe,dDatAte,cMarkBr,@lFlag,cStatus)},STR0022 ) } , 085, 010 ,,,,.T.)   //"Vincular Subitens Selecionados"###"Vinculando subitens selecionados"
TButton():New(051,008, STR0023 , , { || Proc2BarGauge ( { || A002TitMar(.F.,cSeqNFS,cCodRDA,dDatDe,dDatAte,cMarkBr,@lFlag,cStatus)},STR0024 ) } , 085, 010 ,,,,.T.)   //"Desvincular Subitens Selecionados"###"Desvinculado subitens selecionados"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Botoes no final do dialogo...                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SButton():New(aPosObj[2][3] + 3, aPosObj[2][4] - 30 , 01 , { || oDlg:End() }, oDlg, .T. )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta CheckBox. Marcar desmarcar todos...                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lCheck := .T.
oCheck := IW_CheckBox(005,aPosObj[2][2],STR0025,"lCheck")  //"Desmarca/Marca Todos"
oCheck:bChange := {|| MsAguarde( {|| A002Mark(.F.,cSeqNFS,cCodRDA,dDatDe,dDatAte,.T.) } ) }
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta MarkBrowse...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBrowse := IW_Browse(aPosObj[2][1],aPosObj[2][2],aPosObj[2][3],aPosObj[2][4],"BD7","BD7_OK",nil,aCampos)
oBrowse:oBrowse:bAllMark := {|| MsAguarde( {|| A002Mark(.F.,cSeqNFS,cCodRDA,dDatDe,dDatAte,.T.) } ) } 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa o Dialogo...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE DIALOG oDlg ON INIT Eval({|| MsAguarde({|| A002IND(cSeqNFS,cCodRDA,dDatDe,dDatAte,.T.)}) , MsAguarde( {|| cMarkBr := ThisMark(),A002Mark(.T.,cSeqNFS,cCodRDA,dDatDe,dDatAte,.T.) } ) })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
BD7->(DbClearFilter())
BD7->(DbSetOrder(1))
BD7->(MsSeek(xFilial("BD7")))

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³GetPeriod  ³ Autor ³ Daher		        | Data ³ 08.02.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
        
static Function GetPeriod(cAlias)
LOCAL aRet    := {}
LOCAL aSXB    := {}
LOCAL nJ      :=1
LOCAL nI      :=1        
LOCAL dDatAte := ctod('')               
LOCAL dDatDe  := ctod('')             
LOCAL oDlg,oSBtn1,oGrp2,oGet3,oGet4,oGet5,oSay6,oSay7,oSay8
LOCAL bValid  := {|| PLSVLDDAT(dDatDe,'',dDatAte,'') }          

oDlg := MSDIALOG():Create()
oDlg:cName := "oDlg"
oDlg:cCaption := STR0026 //"Informe o período de seleção dos dados."
oDlg:nLeft := 0
oDlg:nTop := 0
oDlg:nWidth := 286
oDlg:nHeight := 193

oGrp2 := TGROUP():Create(oDlg)
oGrp2:cName := "oGrp2"
oGrp2:cCaption := ""
oGrp2:nLeft := 11
oGrp2:nTop := 6
oGrp2:nWidth := 257
oGrp2:nHeight := 151

@ 14,80 MSGET oGet3 VAR dDatDe  PICTURE "@D"  SIZE 040,010 PIXEL OF oDlg 
@ 30,80 MSGET oGet4 VAR dDatAte PICTURE "@D"  SIZE 040,010 PIXEL OF oDlg 

oSay6 := TSAY():Create(oDlg)
oSay6:cName := "oSay6"
oSay6:cCaption := STR0027 //"Data de Procedimento de :"
oSay6:nLeft := 23
oSay6:nTop := 31
oSay6:nWidth := 130
oSay6:nHeight := 17

oSay7 := TSAY():Create(oDlg)
oSay7:cName := "oSay7"
oSay7:cCaption := STR0028 //"Data de Procedimento até:"
oSay7:nLeft := 23
oSay7:nTop := 65
oSay7:nWidth := 130
oSay7:nHeight := 17

oSBtn1 := SBUTTON():Create(oDlg)
oSBtn1:cName := "oSBtn1"
oSBtn1:cCaption := ""
oSBtn1:nLeft := 207
oSBtn1:nTop := 120
oSBtn1:nWidth := 52
oSBtn1:nHeight := 22
oSBtn1:bAction := {|| oDlg:End() }

ACTIVATE MSDIALOG oDlg CENTERED

If Eval(bValid) 
	aRet := {.T.,dDatDe,dDatAte}
Else
	Help(' ',1,"PLSA002002")
	aRet := {.F.}
Endif

Return aRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ A002MARK³ Autor ³ Daher		          ³ Data ³ 06.02.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Marca/Desmarca todos os itens do Browse...                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A002Mark(lForce,cSeqNFS,cCodRDA,dDatDe,dDatAte,lMsg)
LOCAL cSql   := ""
//se ta marcado, na base nao tem nada. se ta desmarcado na base tem o cMarkBr 
If lMsg
	MsProcTXT(If(lCheck,STR0029,STR0030)+" subitens...") //"Marcando"###"Desmarcando"
	ProcessMessages()    
Endif
               
If lForce		
	cSql := "UPDATE "+RetSqlName("BD7")+" SET BD7_OK = '"+cMarkBr+"' WHERE "   
	cSql += " BD7_FILIAL = '"+xFilial("BD7")+"'"                                    
	cSql += " And BD7_SEQNFS <> '" + cSeqNFS + "' "
	cSql += " And BD7_CODRDA = '" + cCodRDA + "' " 
	If !Empty(dDatDe)
		cSql += " And BD7_DATPRO >= '" + dtos(dDatDe) + "' "
	Endif
	If !Empty(dDatAte)
		cSql += " And BD7_DATPRO <= '" + dtos(dDatAte) + "'"
	Endif
	cSql += " And BD7_FASE <> '4'" //que ainda nao foram pagas		
	TcSqlExec(cSql)    
Else	
	If !lCheck 			
		cSql := "UPDATE "+RetSqlName("BD7")+" SET BD7_OK = '"+cMarkBr+"' WHERE "
		cSql += " BD7_FILIAL = '"+xFilial("BD7")+"'"                                    
		cSql += " And (BD7_SEQNFS = '" + cSeqNFS + "' OR BD7_SEQNFS = ' ')"
		cSql += " And BD7_CODRDA = '" + cCodRDA + "' " 
		If !Empty(dDatDe)
			cSql += " And BD7_DATPRO >= '" + dtos(dDatDe) + "' "
		Endif
		If !Empty(dDatAte)
			cSql += " And BD7_DATPRO <= '" + dtos(dDatAte) + "'"
		Endif
		cSql += " And BD7_FASE <> '4'" //que ainda nao foram pagas		
		TcSqlExec(cSql)    
	Else                   
		cSql := "UPDATE "+RetSqlName("BD7")+" SET BD7_OK = '' WHERE "  
		cSql += " BD7_FILIAL = '"+xFilial("BD7")+"'"                                    
		cSql += " And (BD7_SEQNFS = '" + cSeqNFS + "' OR BD7_SEQNFS = ' ')"
		cSql += " And BD7_CODRDA = '" + cCodRDA + "' " 
		If !Empty(dDatDe)
			cSql += " And BD7_DATPRO >= '" + dtos(dDatDe) + "' "
		Endif
		If !Empty(dDatAte)
			cSql += " And BD7_DATPRO <= '" + dtos(dDatAte) + "'"
		Endif
		cSql += " And BD7_FASE <> '4'" //que ainda nao foram pagas		
		TcSqlExec(cSql)    			
	Endif
Endif
                
BD7->(DbSetOrder(1))
BD7->(DbGoTop())

oBrowse:oBrowse:Refresh()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ A002IND  ³ Autor ³ Daher		          ³ Data ³ 08.02.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Remonta indice/filtro no arquivo de subitens    ...        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A002IND(cSeqNFS,cCodRDA,dDatDe,dDatAte,lMsg)
LOCAL cFor := ''
LOCAL cSql := ''                      

cFor := " BD7_FILIAL = '"+xFilial("BD7")+"'"                                    
cFor += " .And. (BD7_SEQNFS = '" + cSeqNFS + "' .or. BD7_SEQNFS = ' ')"
cFor += " .And. BD7_CODRDA = '" + cCodRDA + "' " 
If !Empty(dDatDe)
	cFor += " .And. dtos(BD7_DATPRO) >= '" + dtos(dDatDe) + "' "
Endif
If !Empty(dDatAte)
	cFor += " .And. dtos(BD7_DATPRO) <= '" + dtos(dDatAte) + "'"
Endif
cFor += " .And. BD7_FASE <> '4'" //que ainda nao foram pagas

If lMsg
	MsProcTXT(STR0031)   //"Selecionando Registros..."
	ProcessMessages()    
Endif

cSql := "UPDATE "+RetSqlName("BD7")+" SET BD7_OK = '' WHERE "  
cSql += PLSParSQL(strtran(UPPER(cFor),"DTOS",""))			
TcSqlExec(cSql)

BD7->(DbSetOrder(7))
BD7->(DbSetFilter({||&cFor},cFor))
BD7->(DbSetOrder(1))
BD7->(DbGoTop())

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ A002IND  ³ Autor ³ Daher		          ³ Data ³ 08.02.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Remonta indice/filtro no arquivo de subitens    ...        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A002TitMar(lVincular,cSeqNFS,cCodRDA,dDatDe,dDatAte,cMarkBr,lFlag,cStatus)

LOCAL aGuias   := {}
LOCAL aProcs   := {}
LOCAL cGuias   := ""
LOCAL cProcs   := ""
LOCAL cSqlBD6  := ""
LOCAL cSqlBD7  := ""
LOCAL cAlias   := ""
LOCAL nI	   := 1
LOCAL cFiltro  := ""
LOCAL cFor     := ""
lFlag := .T. 

If cStatus == '2'
    Help("",1,"PLSA002004") 
	Return
Endif
//tiro o filtro
cFiltro := BD7->(DbFilter())
BD7->(DbClearFilter())
//faço novo filtro
cFor := " BD7_FILIAL = '"+xFilial("BD7")+"'"                                    
cFor += " .And. (BD7_SEQNFS = '" + cSeqNFS + "' .or. BD7_SEQNFS = ' ')"
cFor += " .And. BD7_CODRDA = '" + cCodRDA + "' " 
If !Empty(dDatDe)
	cFor += " .And. dtos(BD7_DATPRO) >= '" + dtos(dDatDe) + "' "
Endif
If !Empty(dDatAte)
	cFor += " .And. dtos(BD7_DATPRO) <= '" + dtos(dDatAte) + "'"
Endif
cFor += " .And. BD7_FASE <> '4'" //que ainda nao foram pagas
cFor += " .And. BD7_OK = ' '" //itens marcados no browse
BD7->(DbSetOrder(7))
BD7->(DbSetFilter({||&cFor},cFor))
	
BD7->(DbSetOrder(1))
BD7->(DbGoTop())
//processamento dos BD7
While !BD7->(Eof())   
	    
     If cGuias <> BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)
       	cGuias := BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)
       	
        cSqlBD6  := " SELECT COUNT(*) QTD FROM "+RetSqlName("BD6")+" "
	    cSqlBD6  += " WHERE "
	    cSqlBD6  += " BD6_FILIAL = '"+BD7->BD7_FILIAL+"' AND "
	    cSqlBD6  += " BD6_CODOPE = '"+BD7->BD7_CODOPE+"' AND "
	    cSqlBD6  += " BD6_CODLDP = '"+BD7->BD7_CODLDP+"' AND "
	    cSqlBD6  += " BD6_CODPEG = '"+BD7->BD7_CODPEG+"' AND "
	    cSqlBD6  += " BD6_NUMERO = '"+BD7->BD7_NUMERO+"' AND "
	    cSqlBD6  += " BD6_ORIMOV = '"+BD7->BD7_ORIMOV+"' AND "
	    cSqlBD6  += " D_E_L_E_T_ = ' ' "
	                                        
    	PLSQUERY(cSqlBD6,"BD6REC")
	    aadd(aGuias,{BD7->BD7_FILIAL,BD7->BD7_CODOPE,BD7->BD7_CODLDP,BD7->BD7_CODPEG,BD7->BD7_NUMERO,BD7->BD7_ORIMOV,BD6REC->QTD})//guardo a quantidade de procedimentos de cada guia 
		BarGauge1Set(BD6REC->QTD)   
		BD6REC->(DbCloseArea())
	
	    cSqlBD7  := " SELECT COUNT(*) QTD FROM "+RetSqlName("BD7")+" "
	    cSqlBD7  += " WHERE "
	    cSqlBD7  += " BD7_FILIAL = '"+BD7->BD7_FILIAL+"' AND "
	    cSqlBD7  += " BD7_CODOPE = '"+BD7->BD7_CODOPE+"' AND "
	    cSqlBD7  += " BD7_CODLDP = '"+BD7->BD7_CODLDP+"' AND "
	    cSqlBD7  += " BD7_CODPEG = '"+BD7->BD7_CODPEG+"' AND "
	    cSqlBD7  += " BD7_NUMERO = '"+BD7->BD7_NUMERO+"' AND "
	    cSqlBD7  += " BD7_ORIMOV = '"+BD7->BD7_ORIMOV+"' AND "
	    cSqlBD7  += " D_E_L_E_T_ = ' ' "    
	    
		PLSQUERY(cSqlBD7,"BD7REC")
		BarGauge2Set(BD7REC->QTD)   
	    BD7REC->(DbCloseArea())
	 Endif	    
	    
	 If cProcs <> BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_SEQUEN)  
	   	cProcs := BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_SEQUEN)  
		    
	    cSqlBD7  := " SELECT COUNT(*) QTD FROM "+RetSqlName("BD7")+" "
	    cSqlBD7  += " WHERE "
	    cSqlBD7  += " BD7_FILIAL = '"+BD7->BD7_FILIAL+"' AND "
	    cSqlBD7  += " BD7_CODOPE = '"+BD7->BD7_CODOPE+"' AND "
	    cSqlBD7  += " BD7_CODLDP = '"+BD7->BD7_CODLDP+"' AND "
	    cSqlBD7  += " BD7_CODPEG = '"+BD7->BD7_CODPEG+"' AND "
	    cSqlBD7  += " BD7_NUMERO = '"+BD7->BD7_NUMERO+"' AND "
	    cSqlBD7  += " BD7_ORIMOV = '"+BD7->BD7_ORIMOV+"' AND "
	    cSqlBD7  += " BD7_SEQUEN = '"+BD7->BD7_SEQUEN+"' AND "
	    cSqlBD7  += " D_E_L_E_T_ = ' ' "
	    
		PLSQUERY(cSqlBD7,"BD7REC")    
	    aadd(aProcs,{BD7->BD7_FILIAL,BD7->BD7_CODOPE,BD7->BD7_CODLDP,BD7->BD7_CODPEG,BD7->BD7_NUMERO,BD7->BD7_ORIMOV,BD7->BD7_SEQUEN,BD7REC->QTD})//guardo a quantidade de subitens de cada procedimento
	    BD7REC->(DbCloseArea())                                                                                                                            
	    
	    IncProcG1(STR0032+BD7->BD7_CODOPE+'.'+BD7->BD7_CODLDP+'.'+BD7->BD7_CODPEG+'.'+BD7->BD7_NUMERO+'.'+BD7->BD7_SEQUEN+"]")    //"Processando item ["
	   	ProcessMessage()
	Endif                         
		
	IncProcG2(STR0033+BD7->BD7_CODOPE+'.'+BD7->BD7_CODLDP+'.'+BD7->BD7_CODPEG+'.'+BD7->BD7_NUMERO+'.'+BD7->BD7_SEQUEN+'.'+BD7->BD7_CODUNM+"]") //"Processando subitem ["
	ProcessMessage()
		
	BD7->(Reclock("BD7",.F.))
		If lVincular
			If Empty(BD7->BD7_OK)
				BD7->BD7_SEQNFS := cSeqNFS
			Endif
		Else
			If Empty(BD7->BD7_OK)
				BD7->BD7_SEQNFS := ''
			Endif
		Endif
	BD7->(Msunlock())
	    
	BD7->(DbSkip())
Enddo                                    
	                     
BarGauge1Set(Len(aProcs)+Len(aGuias))   	    	
BarGauge2Set(Len(aProcs))   	    	
//processamento de BD6
For nI:=1 to len(aProcs)                        
	
	IncProcG1(STR0034)             //"Atualizações finais."
	IncProcG2(STR0032+aProcs[nI][2]+'.'+aProcs[nI][3]+'.'+aProcs[nI][4]+'.'+aProcs[nI][5]+'.'+aProcs[nI][7]+"]") //"Processando item ["
	ProcessMessage()

    cSqlBD7  := " SELECT COUNT(*) QTD FROM "+RetSqlName("BD7")+" "
    cSqlBD7  += " WHERE "
    cSqlBD7  += " BD7_FILIAL = '"+aProcs[nI][1]+"' AND "
    cSqlBD7  += " BD7_CODOPE = '"+aProcs[nI][2]+"' AND "
    cSqlBD7  += " BD7_CODLDP = '"+aProcs[nI][3]+"' AND "
    cSqlBD7  += " BD7_CODPEG = '"+aProcs[nI][4]+"' AND "
    cSqlBD7  += " BD7_NUMERO = '"+aProcs[nI][5]+"' AND "
    cSqlBD7  += " BD7_ORIMOV = '"+aProcs[nI][6]+"' AND "
    cSqlBD7  += " BD7_SEQUEN = '"+aProcs[nI][7]+"' AND "
    If lVincular
    	cSqlBD7  += " BD7_SEQNFS = '"+cSeqNFS+"' AND "
    Else
    	cSqlBD7  += " BD7_SEQNFS = ' ' AND "
    Endif
    cSqlBD7  += " D_E_L_E_T_ = ' ' "
	PLSQUERY(cSqlBD7,"BD7REC")
	
	If BD7REC->QTD == aProcs[nI][8]
		DbSelectArea("BD6")                              
		DbSetorder(1)                              
		MsSeek(aProcs[nI][1]+aProcs[nI][2]+aProcs[nI][3]+aProcs[nI][4]+aProcs[nI][5]+aProcs[nI][6]+aProcs[nI][7])
		
		If lVincular
			BD6->(Reclock("BD6",.F.))
				BD6->BD6_SEQNFS := cSeqNFS
			BD6->(Msunlock())
		Else
			BD6->(Reclock("BD6",.F.))
				BD6->BD6_SEQNFS := ''
			BD6->(Msunlock())
		Endif
	Endif 
	BD7REC->(DbCloseArea())                
Next                                    

BarGauge2Set(len(aGuias))   	    	
//processamento de BD5
For nI:=1 to len(aGuias)
        
	IncProcG1(STR0034)             //"Atualizações finais."
	IncProcG2(STR0035+aGuias[nI][2]+'.'+aGuias[nI][3]+'.'+aGuias[nI][4]+'.'+aGuias[nI][5]+"]") //"Processando guia ["
	ProcessMessage()

    cSqlBD6  := " SELECT COUNT(*) QTD FROM "+RetSqlName("BD6")+" "
    cSqlBD6  += " WHERE "
    cSqlBD6  += " BD6_FILIAL = '"+aGuias[nI][1]+"' AND "
    cSqlBD6  += " BD6_CODOPE = '"+aGuias[nI][2]+"' AND "
    cSqlBD6  += " BD6_CODLDP = '"+aGuias[nI][3]+"' AND "
    cSqlBD6  += " BD6_CODPEG = '"+aGuias[nI][4]+"' AND "
    cSqlBD6  += " BD6_NUMERO = '"+aGuias[nI][5]+"' AND "
    cSqlBD6  += " BD6_ORIMOV = '"+aGuias[nI][6]+"' AND "
    If lVincular
    	cSqlBD6  += " BD6_SEQNFS = '"+cSeqNFS+"' AND "
    Else
    	cSqlBD6  += " BD6_SEQNFS = ' ' AND "
    Endif
    cSqlBD6  += " D_E_L_E_T_ = ' ' "
	PLSQUERY(cSqlBD6,"BD6REC")
	cAlias := If(aGuias[nI][6]=='3',"BE4","BD5")
	
	If BD6REC->QTD == aGuias[nI][7]
		DbSelectArea(cAlias)                              
		DbSetorder(1)                              
		MsSeek(aGuias[nI][1]+aGuias[nI][2]+aGuias[nI][3]+aGuias[nI][4]+aGuias[nI][5])
		
		If lVincular					        
		    Reclock(cAlias,.F.)
		    	&(cAlias+"_SEQNFS") := cSeqNFS
			MsUnlock()
		Else
			Reclock(cAlias,.F.)
				&(cAlias+"_SEQNFS") := ''
			MsUnlock()
		Endif
	Endif 
	
	BD6REC->(DbCloseArea())                
Next

//atualizacoes finais
IncProcG1(STR0034)             //"Atualizações finais."
IncProcG2(STR0036+RetSqlName("BD7")+"]") //"Atualizando marcador na tabela ["
	
cSql := "UPDATE "+RetSqlName("BD7")+" SET BD7_OK = '' WHERE "  
cSql += " BD7_FILIAL = '"+xFilial("BD7")+"'"                                    
cSql += " And (BD7_SEQNFS = '" + cSeqNFS + "' OR BD7_SEQNFS = ' ')"
cSql += " And BD7_CODRDA = '" + cCodRDA + "' " 
If !Empty(dDatDe)
	cSql += " And BD7_DATPRO >= '" + dtos(dDatDe) + "' "
Endif
If !Empty(dDatAte)
	cSql += " And BD7_DATPRO <= '" + dtos(dDatAte) + "'"
Endif
cSql += " And BD7_FASE <> '4'" //que ainda nao foram pagas		
TcSqlExec(cSql)
	
A002Mark(.T.,cSeqNFS,cCodRDA,dDatDe,dDatAte,.F.)
//refaz o filtro
BD7->(DbSetOrder(7))
BD7->(DbSetFilter({||&cFiltro},cFiltro))
BD7->(DbSetOrder(1))
BD7->(Dbgotop())
lCheck := .T.
MsgInfo(STR0037) //"Processo concluído com sucesso."

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ A002ALIC ³ Autor ³ Daher		          ³ Data ³ 08.02.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Aliemnta os campos do cabeçcalho							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±         
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
                                                                                      
static Function A002ALIC(cSeqNFS,cCodRDA,lFlag)
LOCAL cSql := ""

If lFlag
	MsProcTXT(STR0038) //"Totalizando campos informativos no cabeçalho."
	ProcessMessages()    

    cSql  := " SELECT SUM(BD7_VLRPAG) VLRPAG FROM "+RetSqlName("BD7")+" "
    cSql  += " WHERE "
    cSql  += " BD7_FILIAL = '"+xFilial("BD7")+"' AND "
    cSql  += " BD7_SEQNFS = '"+cSeqNFS+"' AND "  
    cSql  += " BD7_CODRDA = '"+cCodRDA+"' AND "  
    cSql  += " D_E_L_E_T_ = ' ' "
	PLSQUERY(cSql,"BD7REC")
	
	cSql  := " SELECT COUNT(*) TOTEVE FROM "+RetSqlName("BD6")+" "
    cSql  += " WHERE "
    cSql  += " BD6_FILIAL = '"+xFilial("BD6")+"' AND "
    cSql  += " BD6_SEQNFS = '"+cSeqNFS+"' AND "  
    cSql  += " BD6_CODRDA = '"+cCodRDA+"' AND "  
    cSql  += " D_E_L_E_T_ = ' ' "
	PLSQUERY(cSql,"BD6REC")

	cSql  := " SELECT COUNT(*) TOTGUI FROM "+RetSqlName("BD5")+" "
    cSql  += " WHERE "
    cSql  += " BD5_FILIAL = '"+xFilial("BD6")+"' AND "
    cSql  += " BD5_SEQNFS = '"+cSeqNFS+"' AND "  
    cSql  += " BD5_CODRDA = '"+cCodRDA+"' AND "  
    cSql  += " D_E_L_E_T_ = ' ' "
	PLSQUERY(cSql,"BD5REC")
	
	cSql  := " SELECT COUNT(*) TOTGUI FROM "+RetSqlName("BE4")+" "
    cSql  += " WHERE "
    cSql  += " BE4_FILIAL = '"+xFilial("BE4")+"' AND "
    cSql  += " BE4_SEQNFS = '"+cSeqNFS+"' AND "  
    cSql  += " BE4_CODRDA = '"+cCodRDA+"' AND "  
    cSql  += " D_E_L_E_T_ = ' ' "
	PLSQUERY(cSql,"BE4REC")
	
    cSql  := " SELECT * FROM "+RetSqlName("BD7")+" "
    cSql  += " WHERE "
    cSql  += " BD7_FILIAL = '"+xFilial("BD7")+"' AND "
    cSql  += " BD7_SEQNFS = '"+cSeqNFS+"' AND "  
    cSql  += " BD7_CODRDA = '"+cCodRDA+"' AND "
    cSql  += " BD7_FASE = '4' AND "   
    cSql  += " D_E_L_E_T_ = ' ' "
	PLSQUERY(cSql,"BD7FAT")
		               

	B48->(Reclock("B48",.f.))
	    B48->B48_VLRVIN := BD7REC->VLRPAG  
		B48->B48_EVEVIN := BD6REC->TOTEVE
		B48->B48_GUIVIN := BD5REC->TOTGUI+BE4REC->TOTGUI
		If !BD7FAT->(Eof())
			B48->B48_STATUS := '2'
		Else 
			B48->B48_STATUS := '1'
		Endif
	B48->(MsUnlock())   
	   
   
	BE4REC->(DbCloseArea())
	BD5REC->(DbCloseArea())
	BD6REC->(DbCloseArea())
	BD7REC->(DbCloseArea())
	BD7FAT->(DbCloseArea())
Endif  

Return





/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ PLSEQNFI ³ Autor ³ Daher		          ³ Data ³ 08.02.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validação de campos										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±         
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSEQNFI(cAlias)
LOCAL lRet     := Empty(&("M->"+cAlias+"_SEQNFS")) .or. ExistCpo("B48",&("M->"+cAlias+"_SEQNFS"))
LOCAL nFor     := 1
       

If lRet .and. !Empty(&("M->"+cAlias+"_SEQNFS")) .and. Type('oBrwBD7') == "O" .and. Type('oBrwBD6') == "O" 
	If cAlias $ "BD5,BE4"
		If MsgYesNo(STR0039) //"Deseja replicar o sequencial para os itens e subitens já digitados na guia?"
		    
			If oBrwBD6:FieldPos("BD6_SEQNFS") > 0
				oBrwBD6:RetAcols()//tira o filtro
				For nFor := 1 To Len(oBrwBD6:aCols)
				   	oBrwBD6:FieldPut("BD6_SEQNFS",&("M->"+cAlias+"_SEQNFS"),nFor)       
				Next
			Endif
			
			If oBrwBD7:FieldPos("BD7_SEQNFS") > 0
				oBrwBD7:RetAcols()//tira o filtro
				For nFor := 1 To Len(oBrwBD7:aCols)
				   	oBrwBD7:FieldPut("BD7_SEQNFS",&("M->"+cAlias+"_SEQNFS"),nFor)       
				Next                               
			Endif
		Endif
	Else
		If cAlias $ "BD6" .and. MsgYesNo(STR0040) //"Deseja replicar o sequencial para os subitens deste procedimento?"
	        If PLRETPOS("BD7_SEQUEN",oBrwBD7:aHeader,.F.) > 0
		        For nFor := 1 To Len(oBrwBD7:aCols)
				   	If oBrwBD7:FieldGet("BD7_SEQUEN",nFor) == &("M->"+cAlias+"_SEQUEN")
				   		oBrwBD7:FieldPut("BD7_SEQNFS",M->BD6_SEQNFS,nFor)       
					Endif
				Next                               
            Endif
		Endif
	Endif
	
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ PLSEQNFR ³ Autor ³ Daher		          ³ Data ³ 08.02.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validação de campos										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±         
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSEQNFR(cAliaSup)
LOCAL cRet 		  := ""     
DEFAULT cAliaSup  := ""

If Empty(cAliaSup)
	If Type("M->BE4_SEQNFS") <> 'U'
		cRet := M->BE4_SEQNFS
	Endif
	If Type("M->BD5_SEQNFS") <> 'U'
		cRet := M->BD5_SEQNFS
	Endif             
Endif

Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ PLBBZFil ³ Autor ³ Daher		          ³ Data ³ 08.02.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filtro do pergunte										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±         
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLBBZFil()
LOCAL lRet := .T.
//nao pode vincular nfss fechadas
If Type("M->BE4_SEQNFS") <> "U" .or. Type("M->BD5_SEQNFS") <> "U" .or. Type("M->BD6_SEQNFS") <> "U" .or. Type("M->BD7_SEQNFS") <> "U" .or. Funname() $ "PLSA973" .or. Funname() $ "PLSR673"
       lRet :=  B48->B48_STATUS <> '2'
Endif

Return lRet                 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ PL002REP ³ Autor ³ Daher		          ³ Data ³ 08.02.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Reprocessa o status										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±         
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PL002REP()
MsAguarde({|| A002ALIC(B48->B48_SEQNFS,B48->B48_CODRDA,.T.)})
Msgalert(STR0041) //"Reprocessamento Conculido com sucesso!!"
Return


















