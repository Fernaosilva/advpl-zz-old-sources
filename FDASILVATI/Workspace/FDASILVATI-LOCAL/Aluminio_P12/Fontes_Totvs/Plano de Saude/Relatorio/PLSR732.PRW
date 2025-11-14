#INCLUDE "PROTHEUS.CH"
#INCLUDE "PLSR732.CH"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSR732 ³ Autor ³ Natie Sugahara         ³ Data ³ 05/09/03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ RANKING POR RDA                                            ³±±±
±±³          ³                                                            ³±±±
±±³          ³                                                            ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSR732()                                                  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial                               ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³          |      |             |                                       ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                
Function PLSR732()
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Define variaveis padroes para todos os relatorios...                     ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
PRIVATE wnRel
PRIVATE cNomeProg   := "PLSR732"
PRIVATE nLimite     := 080
PRIVATE nTamanho    := "P"
PRIVATE nQtdeClas	:= 0
PRIVATE Titulo		:= oEmToAnsi(STR0001)
PRIVATE cDesc1      := oEmToAnsi(STR0004)
PRIVATE cDesc2      := ""
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BD7"
PRIVATE cPerg       := "PLR732"
PRIVATE Li         	:= 0
PRIVATE m_pag       := 1
PRIVATE lCompres    := .F.
PRIVATE lDicion     := .F.
PRIVATE lFiltro     := .T.
PRIVATE lCrystal    := .F.
PRIVATE aReturn     := { oEmToAnsi(STR0002), 1,oEmToAnsi(STR0003) , 1, 1, 1, "",1 }
PRIVATE aOrd		:= {}
PRIVATE lAbortPrint := .F.
PRIVATE cCabec1     := ""
PRIVATE cCabec2     := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis Utilizadas na funcao IMPR                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCabec
PRIVATE Colunas		:= 080
PRIVATE AT_PRG  	:= "PLSR732"
PRIVATE wCabec0 	:= 1
PRIVATE wCabec1		:= oemToAnsi(STR0008)
PRIVATE wCabec2		:= ""
PRIVATE wCabec3		:= ""
PRIVATE wCabec4		:= ""
PRIVATE wCabec5		:= ""
PRIVATE wCabec6		:= ""
PRIVATE wCabec7		:= ""
PRIVATE wCabec8		:= ""
PRIVATE wCabec9		:= ""
PRIVATE CONTFL		:= 1
PRIVATE cPathPict	:= ""

AtuSXB()
fCriaSX1(cPerg)

Pergunte(cPerg,.F.)

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Envia controle para a funcao SETPRINT                        ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
wnrel:="Plsr732"					           //Nome Default do relatorio em Disco
wnrel:=SetPrint(cAlias,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,nTamanho)

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  | Verifica se foi cancelada a operacao                                     ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If nLastKey  == 27
	Return
Endif
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Configura impressora                                                     ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
SetDefault(aReturn,cAlias)
If nLastKey = 27
	Return
Endif 

MsAguarde({|lEnd| R732Imp( @lEnd,wnRel,cAlias ) },Titulo )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ R732Imp  ³ Autor ³ Natie Sugahara        ³ Data ³ 05/09/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Emite relatorio                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Static Function R732Imp()
Local   cSQL			:= ""
Local   cDet			:= ""
Local   cTipPre			:= ""
Local   nCont			:= 1
Local   nTotVLrPer		:= 0				//-- Total Acumulado no Periodo
Local   nTotMes			:= 0				//-- Total do mes
Local   nOrdem  		:= aReturn[8]
Local   nX				:= 1
Local   dDataDe			:= ctod('//')
Local   dDataAte		:= ctod('//')
Local 	nTotGerMes		:= 0
Local 	nTotGerPer		:= 0

Private cSQLCond		:= ""
Private aData			:= {}


/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Acessa parametros do relatorio...                                        ³
  ³ Variaveis utilizadas para parametros                                     ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cCodOpe  	:= mv_par01					//-- Codigo da Operadora
cCodRDADe	:= mv_par02					//-- Codigo Rede Credenciada De
cCodRDAAte	:= mv_par03 				//-- Codigo Rede Credenciada Ate
cGrupoDe	:= mv_par04					//-- Codigo Grupo Empresa De
cGrupoAte	:= mv_par05					//-- Codigo Grupo Empresa Ate 
cCodContDe	:= mv_par06					//-- Codigo Contrato de
cCodContAte := mv_par07					//-- Codigo Contrato Ate
cCodSubCDe	:= mv_par08					//-- Codigo Sub-Contrato De
cCodSubCAte	:= mv_par09					//-- Codigo Sub-contrato Ate
cMesAnoRef	:= mv_par10					//-- Med/Ano Referencia
cDataDe 	:= mv_par11  				//-- Mes/ano Acum. Inicial
cDataAte 	:= mv_par12  				//-- Mes/ano Acum. Final 

If Empty(cMesAnoRef)
   cMesAnoRef := SubStr(DtoS(ddatabase), 5, 2) + SubStr(DtoS(ddatabase), 1, 4)
EndIf

If Empty(cDataDe)
   cDataDe := cMesAnoRef
EndIf

If Empty(cDataAte)
   cDataAte := cMesAnoRef
EndIf

dDataDe 	:= CtoD( "01/" + substr(cMesAnoRef ,1,2) + "/" + substr(cMesAnoRef ,3,4) )
dDataAte	:= CtoD(strzero(f_UltDia(dDataDe),02)    + "/" + substr(cMesAnoRef,1,2) + "/" + substr(cMesAnoRef,3,4) )
fQueryConf()

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Faz filtro no arquivo...                                                 ³
  ³ Totaliza os valores do Mes para cada RDA                                 ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cSQL 	:= "SELECT  BAU.BAU_TIPPRE, "
cSQL 	+= "BD7.BD7_CODOPE,BD7.BD7_CODRDA,BD7.BD7_NOMRDA, SUM(BD7.BD7_VLRPAG) NTOTRDA "
cSQL	+= cSQLCond
cSQL    += "BD7.BD7_DATPRO >='" + dtos(dDataDe)  +"'  AND BD7.BD7_DATPRO  <= '"+ dtos(dDataAte)+"' "
cSQL    += "GROUP BY BAU.BAU_TIPPRE,BD7.BD7_CODOPE,BD7.BD7_CODRDA,BD7.BD7_NOMRDA "

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Se houver filtro executa parse para converter expressoes adv para SQL    ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If ! Empty(aReturn[7])
	cSQL += " and " + PLSParSQL( aReturn[7] )
Endif
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Define order by de acordo com a ordem...                                 ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cSQL += "ORDER BY BAU.BAU_TIPPRE , NTOTRDA DESC "
cSQL := PLSAvaSQL(cSQL)
TCQUERY cSQL NEW ALIAS "BD7Trb"

/*      10        20        30        40        50        60        70        80        90       100       110
12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Rank Codigo RDA                          Vlr Mes   % Mes   Vlr Acumulado  % Acum
9999 999999 xxxxxxxxxxxxxxxxxxxxxxx   999,999.99  999.99  999,999,999.99  999.99
                                    9.999,999.99        9,999,999,999.99    
*/
BD7Trb->(DbGoTop())
While !( BD7Trb->(EOF() ) )
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Verifica se foi abortada a impressao...                            ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If Interrupcao(lAbortPrint)
		Exit
	Endif
   	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 	  ³ Exibe mensagem...                                                  ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	MsProcTXT("Processando " +  BD7Trb->BD7_NOMRDA + "..." )             
	aadd(aData  ,{ BD7Trb->BAU_TIPPRE , BD7Trb->(BD7_CODOPE+BD7_CODRDA), BD7Trb->BD7_NOMRDA, BD7Trb->(NTOTRDA) , 0 } )
	BD7Trb->(dbSkip())
Enddo

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Totalizadores                                                      ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
PLSTotPer( )
aSort(aData,,, {|x,y| x[1] + strZero(x[4]) + strzero(x[5]) > y[1] + strzero(y[4])  + strzero( y[5])   } )
Impr("","C")
cDet := OemToansi(STR0009) + SUBSTR(cMesAnoRef,1,2) + "/"+ SUBSTR(cMesAnoRef,3,4) + space(2) 	//-- Mes Referencia
cDet += OemToAnsi(STR0006) + SUBSTR(cDataDe,1,2 )   + "/"+ SUBSTR(cDataDe,3,4 )   + " a "
cDet +=                      SUBSTR(cDataAte,1,2)   + "/"+ SUBSTR(cDataAte,3,4)				//-- Periodo
Impr(cDet, "C",,,03) 
Impr("","C")
If Len(aData) > 0
   Impr(oemtoAnsi(STR0010) + space(1) + aData[1,1] + "-" + fDesc("BAG",  aData[1,1],  "BAG_DESCRI" ) ,,,03) 
Endif   
Impr(__PrtThinLine() ,"C")
If Len(aData) > 0
   cTipPre	:= aData[1,1]
Endif   

For nX := 1 To Len(aData)

	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Verifica se foi abortada a impressao...                            ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If Interrupcao(lAbortPrint)
		Exit
	Endif
	
	If 	cTipPre	<> aData[nX,1]
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  ³ Impressao dos totais                                               ³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-|*/
			Impr("","C")
			If li + 3 >= 58
				Li := 0
			Endif
			Impr(__PrtThinLine() ,"C")
			cDet := space(21) + left(fDesc("BAG",  cTipPre,  "BAG_DESCRI" ),14) + space(1) + Transform(nTotMes      , "@E     9,999,999.99" ) + space(08)
			cDet +=                                                                            Transform(nTotVLrPer   , "@E 9,999,999,999.99" ) 
			Impr(cDet,"C",,,00)
			Impr(__PrtThinLine() ,"C")
			Impr("","C")
			Impr(oemtoAnsi(STR0010) + space(1) + aData[nX,1] + "-" + fDesc("BAG",  aData[nX,1],  "BAG_DESCRI" ) ,,,03)
			Impr(__PrtThinLine() ,"C")
			cTipPre		:= aData[nX,1]
			nCont		:= 1
	Endif
	nTotVLrPer	:= 0
	nTotMes		:= 0
	aEval(aData, {|x| If(cTipPre = x[1] , nTotVLrPer+= x[5],0  )} ) 
	aEval(aData, {|x| If(cTipPre = x[1] , nTotMes   += x[4],0  )} )				//-- Total Geral do Periodo

   	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 	  ³ Exibe mensagem...                                                  ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	MsProcTXT("Imprimindo " +  aData[nX,3] + "..." )
	cDet	:= Transform(nCont,"@E 9999") + space(1)
	cDet	+= substr(aData[nX,2],5,6) + space(1) + Left(aData[nX,3] ,23) + space(3)
	cDet	+= Transform(aData[nX,4]                                          , "@E    999,999.99") + space(2)		//-- Valor Acumulado do Mes
	cDet	+= If(nTotMes > 0 ,Transform( (aData[nX,4]  / nTotMes) * 100     , "@E        999.99"), Transform(nTotMes,"@E  999.99" )  )  + space(2) 
	cDet 	+= Transform( aData[nX,5]                                         , "@E 999,999,999.99") + space(2)		//-- Valor Acumulado do Periodo
	cDet 	+= If(nTotVLrPer > 0 , ;
					Transform( (aData[nX,5]   / nTotVLrPer) *100 ,"@E 999.99" ) , ;
	                Transform(nTotVLrPer,"@E 999.99" ) ; 
	              ) + space(2)
	Impr(cDet,"C",,,00)
	nTotGerPer	+= aData[nX,5] 
	nTotGerMes	+= aData[nX,4]
	nCont ++
Next nX

Impr("","C")
If li + 3 >= 58
	Li := 0
Endif

Impr(__PrtThinLine() ,"C")
cDet := space(21) + left(fDesc("BAG",  cTipPre,  "BAG_DESCRI" ),14) + space(1) + Transform(nTotMes      , "@E     9,999,999.99" ) + space(08)
cDet +=                                                                            Transform(nTotVLrPer   , "@E 9,999,999,999.99" ) 
Impr(cDet,"C",,,00)
Impr("","C")

If li + 3 >= 58
	Li := 0
Endif
Impr(__PrtThinLine() ,"C")
cDet := space(21) + oemToAnsi(STR0011) + Transform(nTotGerMes, "@E     9,999,999.99" ) + space(08)
cDet +=                                   Transform(nTotGerPer, "@E 9,999,999,999.99" ) 
Impr(cDet,"C",,,00)
Impr(__PrtThinLine() ,"C")	

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Fecha arquivo...                                                   ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-|*/
BD7Trb->(DbCloseArea())
m_pag := 0
Impr("","F")

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Libera impressao                                                         ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If  aReturn[5] == 1
	Set Printer To
	Ourspool(wnRel)
EndIf
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Fim do Relat¢rio                                                         ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSTotPER ºAutor  ³Microsiga           º Data ³  09/08/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Totaliza valores do Acumulado no periodo                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function  PLSTotPer(cTipPre )
Local cSQLQ		:= ""
Local nPos		:= 0
Local dDataDe 	:= CtoD( "01/" + substr(cDataDe ,1,2) + "/" + substr(cDataDe ,3,4) )
Local dDataAux	:= CtoD( "01/" + substr(cDataAte,1,2) + "/" + substr(cDataAte,3,4) )
Local dDataAte	:= CtoD(strzero(f_UltDia(dDataAux),02)+ "/" + substr(cDataAte,1,2) + "/" + substr(cDataAte,3,4) )

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Faz filtro no arquivo...                                                 ³
  ³ Totaliza os valores do Periodo                                           ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cSQLQ 	:= "SELECT BAU.BAU_TIPPRE, "
cSQLQ 	+= "BD7.BD7_CODOPE,BD7.BD7_CODRDA,BD7.BD7_NOMRDA , SUM(BD7.BD7_VLRPAG)NVLRPGMA  "
cSQLQ   += cSQLCond
cSQLQ   += "BD7.BD7_DATPRO >='" + dtos(dDataDe)  + "' AND BD7.BD7_DATPRO <= '"+ dtos(dDataAte)+"' "
cSQLQ   += "GROUP BY BAU.BAU_TIPPRE, BD7.BD7_CODOPE , BD7.BD7_CODRDA, BD7.BD7_NOMRDA "

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Se houver filtro executa parse para converter expressoes adv para SQL    ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If ! Empty(aReturn[7])
	cSQLQ += " and " + PLSParSQL( aReturn[7] )
Endif
cSQLQ := PLSAvaSQL(cSQLQ)
TCQUERY cSQLQ NEW ALIAS "BD7Aux"


BD7Aux->(dbgotop() )
While !BD7Aux->(eof())
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Verifica se foi abortada a impressao...                            ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If Interrupcao(lAbortPrint)
		Exit
	Endif
   	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 	  ³ Exibe mensagem...                                                  ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	MsProcTXT("Processando Acumulado ..." +  BD7Trb->BD7_NOMRDA + "..." )
	nPos:= ascan(aData,{|x| x[1]+ x[2] = BD7Aux->(BAU_TIPPRE)+ BD7Aux->(BD7_CODOPE + BD7_CODRDA) }   ) 
	If nPos > 0
		aData[nPos,5] := BD7Aux->NVLRPGMA 
	Else 
		aadd(aData, {BD7Aux->(BAU_TIPPRE),BD7Aux->(BD7_CODOPE + BD7_CODRDA),BD7Aux->BD7_NOMRDA,0,BD7Aux->NVLRPGMA   } )	
	Endif
	BD7Aux->(dbSkip())
Enddo

BD7Aux->( dbCloseArea() )

Return

                           
Static Function fQueryConf()

cSQLCond:= "FROM  " + RetSQLName("BAU")+" BAU," +  RetSQLName("BD6") +" BD6, " + RetSqlName("BD7") + " BD7 WHERE "
cSQLCond+= "BD7.BD7_FILIAL = '" + xFilial("BD7") + "' AND "
cSQLCond+= "BAU.BAU_FILIAL = '" + xFilial("BAU") + "' AND "
cSQLCond+= "BD7.D_E_L_E_T_ = ' '                      AND "
cSQLCond+= "BAU.D_E_L_E_T_ = ' '                      AND "
cSQLCond+= "BAU.BAU_CODIGO = BD7.BD7_CODRDA           AND "
cSQLCond+= "BD7.BD7_FILIAL = BD6.BD6_FILIAL AND "
cSQLCond+= "BD7.BD7_CODOPE = BD6.BD6_CODOPE AND "
cSQLCond+= "BD7.BD7_CODLDP = BD6.BD6_CODLDP AND "
cSQLCond+= "BD7.BD7_CODPEG = BD6.BD6_CODPEG AND "
cSQLCond+= "BD7.BD7_NUMERO = BD6.BD6_NUMERO AND "
cSQLCond+= "BD7.BD7_ORIMOV = BD6.BD6_ORIMOV AND "
cSQLCond+= "BD7.BD7_SEQUEN = BD6.BD6_SEQUEN AND "
cSQLCond+= "BD6.D_E_L_E_T_ = ' '            AND "
cSQLCond+= "BD7.BD7_FASE   = '4' AND "									//-- somente Faturado
cSQLCond+= "BD7.BD7_SITUAC = '1' AND " 									//-- Ativo 
cSQLCond+= "BD7.BD7_BLOPAG <> '1' AND " 								//-- Nao Bloqueado
cSQLCond+= "BD7.BD7_CODOPE = '" + cCodOpe    +"' AND "
cSQLCond+= "BD7.BD7_CODRDA >='" + cCodRDADe  +"' AND BD7.BD7_CODRDA  <= '"+ cCodRDAAte  + "' AND "
cSQLCond+= "BD6.BD6_CODEMP >='" + cGrupoDe   +"' AND BD6.BD6_CODEMP  <= '"+ cGrupoAte   + "' AND "
cSQLCond+= "BD6.BD6_CONEMP >='" + cCodContDe +"' AND BD6.BD6_CONEMP  <= '"+ cCodContAte + "' AND "
cSQLCond+= "BD6.BD6_SUBCON >='" + cCodSubCDe +"' AND BD6.BD6_SUBCON  <= '"+ cCodSubCAte + "' AND "

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ fCriaSX1  ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 10/01/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica Grupo do Pergunte no SX1 e cria se necessario     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fCriaSX1(cPerg)
Local aRegs	  := {}

DbSelectArea("SXB")
SX1->(DbSetOrder(1))

If SX1->(MsSeek(cPerg))
	If SX1->X1_ORDEM == "01" .And. AllTrim(SX1->X1_PERGUNT) <> "Operadora. ?"
		While AllTrim(SX1->X1_GRUPO) == cPerg
			SX1->(RecLock("SX1",.F.))
			SX1->(dbDelete())
			SX1->(msUnLock())
			SX1->( DbSkip() )
		EndDo
	EndIf
EndIf

aadd(aRegs,{cPerg,"01","Operadora. ?        ","","","mv_ch1","C", 4,0,0,"G",""        ,"mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B89PLS","B89"),"","",""})
aadd(aRegs,{cPerg,"02","Credenciado De ?    ","","","mv_ch2","C", 6,0,0,"G",""        ,"mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"BAUPLS","BAU"),"","",""})
aadd(aRegs,{cPerg,"03","Credenciado Ate ?   ","","","mv_ch3","C", 6,0,0,"G","naovazio","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"BAUPLS","BAU"),"","",""})
aadd(aRegs,{cPerg,"04","Grupo/Empresa De ?  ","","","mv_ch4","C", 4,0,0,"G",""        ,"mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"BYIPLS","BYI"),"","",""})
aadd(aRegs,{cPerg,"05","Grupo/Empresa Ate ? ","","","mv_ch5","C", 4,0,0,"G","naovazio","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"BYIPLS","BYI"),"","",""})
aadd(aRegs,{cPerg,"06","Contrato De ?       ","","","mv_ch6","C",12,0,0,"G",""        ,"mv_par06","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B7BPLS","B7B"),"","",""})
aadd(aRegs,{cPerg,"07","Contrato Ate ?      ","","","mv_ch7","C",12,0,0,"G",""        ,"mv_par07","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B7BPLS","B7B"),"","",""})
aadd(aRegs,{cPerg,"08","Sub-Contrato De ?   ","","","mv_ch8","C", 9,0,0,"G",""        ,"mv_par08","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B7CPLS","B7C"),"","",""})
aadd(aRegs,{cPerg,"09","Sub-Contrato Ate ?  ","","","mv_ch9","C", 9,0,0,"G",""        ,"mv_par09","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B7CPLS","B7C"),"","",""})
aadd(aRegs,{cPerg,"10","Mes Ano (MMAAAA) ?  ","","","mv_cha","C", 6,0,0,"G","naovazio","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","",""   ,"","",""})
aadd(aRegs,{cPerg,"11","Mes Ano Acumul De ? ","","","mv_chb","C", 6,0,0,"G","naovazio","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","",""   ,"","",""})
aadd(aRegs,{cPerg,"12","Mes Ano Acumul Ate ?","","","mv_chc","C", 6,0,0,"G","naovazio","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","",""   ,"","",""})
 
PlsVldPerg( aRegs )
     
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtuSXB    ºAutor  ³Microsiga           º Data ³  04/29/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza o SXB de acordo com a FNC SCCXJE.                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLSR732                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuSXB()
Local cXBAlias := "BYIPLS"
Local cXBTipo  := "6"

DbSelectArea("SXB")
DbSetOrder(1)

If !DbSeek(cXBAlias+cXBTipo)
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := cXBAlias
	SXB->XB_TIPO    := cXBTipo
	SXB->XB_SEQ     := "01"
	SXB->XB_COLUNA  := ""
	SXB->XB_DESCRI  := "Grupo Empresa"
	SXB->XB_DESCSPA := "Grupo Empresa"
	SXB->XB_DESCENG  := "Group Company"
	SXB->XB_CONTEM  := 'PlsFilTp6("BG9")'
	SXB->XB_WCONTEM := ""
	MsUnLock()
EndIf   

Return()