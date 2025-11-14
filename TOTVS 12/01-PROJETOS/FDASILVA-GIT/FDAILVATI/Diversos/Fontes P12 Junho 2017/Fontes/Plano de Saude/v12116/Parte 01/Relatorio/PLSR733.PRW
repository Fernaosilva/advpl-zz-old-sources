#INCLUDE "PROTHEUS.CH"
#INCLUDE "PLSR733.CH"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSR733 ³ Autor ³ Natie Sugahara         ³ Data ³ 09/09/03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ RANKING POR BENEFICIARIO                                   ³±±±
±±³          ³ Comparativo dos custos gerados a partir de um  Mes/ano em  ³±±±
±±³          ³ relacao a um  periodo  p/ Beneficiario                     ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSR733()                                                  ³±±±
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
Function PLSR733()
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Define variaveis padroes para todos os relatorios...                     ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
PRIVATE wnRel
PRIVATE cNomeProg   := "PLSR733"
PRIVATE nLimite     := 132
PRIVATE nTamanho    := "M"
PRIVATE nQtdeClas	:= 0
PRIVATE Titulo		:= FunDesc() //"Ranking por Beneficiários"
PRIVATE cDesc1      := oEmToAnsi(STR0004)
PRIVATE cDesc2      := ""
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BD6"
PRIVATE cPerg       := "PLR733"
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
PRIVATE Colunas		:= 132
PRIVATE AT_PRG  	:= "PLSR733"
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
wnrel:="Plsr733"					           //Nome Default do relatorio em Disco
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

MsAguarde({|lEnd| R733Imp( @lEnd,wnRel,cAlias ) },Titulo )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ R733Imp  ³ Autor ³ Natie Sugahara        ³ Data ³ 09/09/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Emite relatorio                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Static Function R733Imp()
Local   cSQL			:= ""
Local   cDet			:= ""
Local   nCont			:= 1
Local   nPos 			:= 0	
Local   nTotVLrMes		:= 0
Local   nTotPer			:= 0
Local   nOrdem  		:= aReturn[8]
Local   dDataDe			:= ctod('//')
Local   dDataAte		:= ctod('//')
Local  nx := 0

Private cSQLCond		:= ""
Private aData			:= {} 					//-- Array Total RDA 


/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Acessa parametros do relatorio...                                        ³
  ³ Variaveis utilizadas para parametros                                     ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cCodOpe     := mv_par01                 //-- Codigo da Operadora
cCodRDADe	:= mv_par02					//-- Codigo RDA De
cCodRDAAte	:= mv_par03 				//-- Codigo RDA Ate
cGrupoDe	:= mv_par04					//-- Codigo Grupo Empresa De
cGrupoAte	:= mv_par05					//-- Codigo Grupo Empresa Ate 
cCodContDe	:= mv_par06					//-- Codigo Contrato de
cCodContAte := mv_par07					//-- Codigo Contrato Ate
cCodSubCDe	:= mv_par08					//-- Codigo Sub-Contrato De
cCodSubCAte	:= mv_par09					//-- Codigo Sub-contrato Ate
cMesAnoRef	:= If(!Empty(mv_par10),mv_par10,"012000")//-- Med/Ano Referencia
cDataDe 	:= If(!Empty(mv_par11),mv_par11,"012000")//-- Mes/ano Acum. Inicial
cDataAte 	:= If(!Empty(mv_par12),mv_par12,"122000")//-- Mes/ano Acum. Final

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Acumulado pelo Periodo  (cDataDe/cDataAte)                               ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

dDataDe 	:= CtoD( "01/" + substr(cDataDe ,1,2) + "/" + substr(cDataDe ,3,4) )
dDataAux	:= CtoD( "01/" + substr(cDataAte,1,2) + "/" + substr(cDataAte,3,4) )
dDataAte	:= CtoD(strzero(f_UltDia(dDataAux),02)+ "/" + substr(cDataAte,1,2) + "/" + substr(cDataAte,3,4) )
fQueryConf()

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Faz filtro no arquivo...                                                 ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cSQL 	:= "SELECT  BD6_OPEUSR,BD6_CODEMP,BD6_MATRIC ,BD6_NOMUSR, SUM(BD6_VLRPAG) AS NTOTPGMA "
cSQL	+= cSQLCond
cSQL    += "BD6_DATPRO >='" + dtos(dDataDe)  +"'  AND BD6_DATPRO  <= '"+ dtos(dDataAte)+"' "
cSQL    += "GROUP BY BD6_OPEUSR,BD6_CODEMP,BD6_MATRIC,BD6_NOMUSR "

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Se houver filtro executa parse para converter expressoes adv para SQL    ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If ! Empty(aReturn[7])
	cSQL += " and " + PLSParSQL( aReturn[7] )
Endif
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Define order by de acordo com a ordem...                                 ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cSQL += "ORDER BY NTOTPGMA DESC "
cSQL := PLSAvaSQL(cSQL)
PLSQuery(cSQL,"BD6Trb")

BD6Trb->(DbGoTop())
While !( BD6Trb->(EOF() ) )
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Verifica se foi abortada a impressao...                            ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If Interrupcao(lAbortPrint)
		Exit
	Endif
   	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 	  ³ Exibe mensagem...                                                  ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	MsProcTXT("Processando " + BD6Trb->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC) + "..." )
	aadd(aData, {BD6Trb->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC) ,left(BD6Trb->BD6_NOMUSR,25), 0 , BD6Trb->NTOTPGMA } )
	BD6Trb->( dbSkip() )
Enddo
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Query Totais da RDA do Mes    e por Periodo                              ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
PLSTotMes( )
aSort(aData,,, {|x,y| x[3]+ x[4] > y[3]+ y[4]  } )
aEval(aData ,  {|x| nTotVLrMes+= x[3] , nTotPer += x[4]  } ) 

/*      10        20        30        40        50        60        70        80        90       100       110
12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Rank Codigo              Beneficiario                   Vlr Mes   % Mes   Vlr Acumulado  % Acum
9999 9999.9999.999999-99 xxxxxxxxxxxxxxxxxxxxxxxxx   999,999.99  999.99  999,999,999.99  999.99
                                                   9.999,999.99        9,999,999,999.99    
*/


Impr("","C")
cDet := OemToansi(STR0009) + SUBSTR(cMesAnoRef,1,2) + "/"+ SUBSTR(cMesAnoRef,3,4) + space(2) 	//-- Mes Referencia
cDet += OemToAnsi(STR0006) + SUBSTR(cDataDe,1,2 )   + "/"+ SUBSTR(cDataDe,3,4 )   + " a "
cDet +=                      SUBSTR(cDataAte,1,2)   + "/"+ SUBSTR(cDataAte,3,4)				//-- Periodo
Impr(cDet, "C",,,03)
Impr("","C")
Impr(__PrtThinLine() ,"C")
For nX := 1 to Len(aData)
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Verifica se foi abortada a impressao...                            ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If Interrupcao(lAbortPrint)
		Exit
	Endif
   	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 	  ³ Exibe mensagem...                                                  ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	MsProcTXT("Imprimindo " + aData[nX,1] + "..." )
	cDet	:= Transform(nCont,"@E 9999") + space(1)
	cDet    += Transform(aData[nX,1], "@R ####.####.######") + space(4) + aData[nX,2] + space(3)
	cDet 	+= Transform(aData[nX,3], "@E 999,999.99") + space(2)			//-- Valor Acumulado do Mes
	cDet 	+= If(nTotVLrMes > 0 , ;
					Transform(( aData[nX ,3] / nTotVLrMes) *100   , "@E 999.99" ),;
                    Transform(  nTotVlrMes                         , "@E 999.99" ) )      + space(2)
	cDet	+= Transform(aData[nX,4]                              , "@E 999,999,999.99" ) + space(2)		//-- Valor Acumulado do  Periodo
	cDet	+= If(nTotPer > 0 ,;
	                Transform( (aData[nX,4] / nTotPer) * 100      , " @E 999.99"),;
	                Transform(  nTotPer                            , "@E  999.99") ) 
	Impr(cDet,"C",,,00)
	nCont ++ 
Next 

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Impressao dos totais                                               ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-|*/
Impr("","C")
Impr(__PrtThinLine() ,"C")
cDet := space(51) + Transform(nTotVLrMes, "@E     9,999,999.99" ) + space(08)
cDet +=             Transform(nTotPer   , "@E 9,999,999,999.99" ) 
Impr(cDet,"C",,,00)
Impr(__PrtThinLine() ,"C")

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Fecha arquivo...                                                   ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-|*/
BD6Trb->(DbCloseArea())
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
±±ºPrograma  ³PLSTotMES ºAutor  ³Microsiga           º Data ³  09/09/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Totaliza valores do Mes                                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function  PLSTotMES( )
Local cSQLQ		:= ""
Local nPos 		:= 0 
Local dDataDe 	:= CtoD( "01/" + substr(cMesAnoRef ,1,2) + "/" + substr(cMesAnoRef ,3,4) )
Local dDataAte	:= CtoD(strzero(f_UltDia(dDataDe),02)+ "/" + substr(cMesAnoRef,1,2) + "/" + substr(cMesAnoRef,3,4) )

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Faz filtro no arquivo...                                                 ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cSQLQ 	:= "SELECT  BD6_OPEUSR,BD6_CODEMP,BD6_MATRIC,BD6_NOMUSR, SUM(BD6_QTDPRO)NPROCEDI , SUM(BD6_VLRPAG) AS NVLRPGMA "
cSQLQ   += cSQLCond
cSQLQ   += "BD6_DATPRO >='" + dtos(dDataDe)  +"'  AND BD6_DATPRO <= '"+ dtos(dDataAte)+"' "
cSQLQ   += "GROUP BY BD6_OPEUSR,BD6_CODEMP,BD6_MATRIC,BD6_NOMUSR "

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Se houver filtro executa parse para converter expressoes adv para SQL    ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If ! Empty(aReturn[7])
	cSQLQ += " and " + PLSParSQL( aReturn[7] )
Endif
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Define order by de acordo com a ordem...                                 ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cSQLQ += "ORDER BY NVLRPGMA DESC "
cSQLQ := PLSAvaSQL(cSQLQ)
PLSQuery(cSQLQ,"BD6Aux")

BD6Aux->(dbgotop() )
While !BD6Aux->(eof())
	nPos:= Ascan(aData,{|x| x[1] = BD6Aux->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC)   } )
	If nPos > 0 	
		aData[nPos,3]	:= aData[nPos,3] + BD6Aux->NVLRPGMA 
	Else 	
		aadd(aData, {BD6Aux->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC),left(BD6Aux->BD6_NOMUSR,25),  BD6Aux->NVLRPGMA ,0  } )
	Endif
	BD6Aux->(dbSkip())
Enddo 

BD6Aux->( dbCloseArea() )
Return


Static Function fQueryConf()

cSQLCond:= "FROM  " + RetSQLName("BD6") + " WHERE "	
cSQLCond+= "BD6_FILIAL = '" + xFilial("BD6") + "' AND "
cSQLCond+= "D_E_L_E_T_ = ' '                      AND "
cSQLCond+= "BD6_FASE   = '4' AND "									//-- Somente Faturado
cSQLCond+= "BD6_SITUAC = '1' AND " 									//-- Ativo
cSQLCond+= "BD6_BLOPAG = '0' AND " 									//-- Pagamento Bloqueado / 0 = Nao
cSQLCond+= "BD6_CODOPE = '" + cCodOpe    +"' AND "
cSQLCond+= "BD6_CODRDA >='" + cCodRDADe  +"' AND BD6_CODRDA  <= '"+ cCodRDAAte  + "' AND "
cSQLCond+= "BD6_CODEMP >='" + cGrupoDe   +"' AND BD6_CODEMP  <= '"+ cGrupoAte   + "' AND "
cSQLCond+= "BD6_CONEMP >='" + cCodContDe +"' AND BD6_CONEMP  <= '"+ cCodContAte + "' AND "
cSQLCond+= "BD6_SUBCON >='" + cCodSubCDe +"' AND BD6_SUBCON  <= '"+ cCodSubCAte + "' AND "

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

DbSelectArea("SX1")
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

aadd(aRegs,{cPerg,"01","Operadora. ?         ","","","mv_ch1","C", 4,0,0,"G",""       ,"mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B89PLS","B89"),"","",""})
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
±±ºUso       ³ PLSR733                                                    º±±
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