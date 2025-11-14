
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PLSR731.CH"
#INCLUDE "TOPCONN.CH"

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSR731 Ё Autor Ё Natie Sugahara         Ё Data Ё 01/09/03 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё CUSTO DE CONSULTA POR ESPECIALIDADE                        Ё╠╠╠
╠╠Ё          Ё                                                            Ё╠╠╠
╠╠Ё          Ё                                                            Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSR731()                                                  Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Uso      Ё Advanced Protheus                                          Ё╠╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Alteracoes desde sua construcao inicial                               Ё╠╠╠
╠╠цддддддддддбддддддбдддддддддддддбддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Data     Ё BOPS Ё Programador Ё Breve Descricao                       Ё╠╠╠
╠╠цддддддддддеддддддедддддддддддддеддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё          |      |             |                                       Ё╠╠╠
╠╠юддддддддддаддддддадддддддддддддаддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/                                
Function PLSR731()
/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Define variaveis padroes para todos os relatorios...                     Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
PRIVATE wnRel
PRIVATE cNomeProg   := "PLSR731"
PRIVATE nLimite     := 080
PRIVATE nTamanho    := "P"
PRIVATE nQtdeClas	:= 0
PRIVATE Titulo		:= oEmToAnsi(STR0001)
PRIVATE cDesc1      := oEmToAnsi(STR0001)
PRIVATE cDesc2      := ""
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BBD"
PRIVATE cPerg       := "PLR731"
PRIVATE Li         	:= 0
PRIVATE m_pag       := 1
PRIVATE lCompres    := .F.
PRIVATE lDicion     := .F.
PRIVATE lFiltro     := .T.
PRIVATE lCrystal    := .F.
PRIVATE aReturn     := { oEmToAnsi(STR0002), 1,oEmToAnsi(STR0003) , 1, 1, 1, "",1 }
PRIVATE aOrd		:= { STR0004 }
PRIVATE lAbortPrint := .F.
PRIVATE cCabec1     := ""
PRIVATE cCabec2     := ""

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis Utilizadas na funcao IMPR                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE cCabec
PRIVATE Colunas		:= 080
PRIVATE AT_PRG  	:= "PLSR731"
PRIVATE wCabec0 	:= 1
PRIVATE wCabec1		:= space(3) + oemToAnsi(STR0008)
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

fCriaSX1(cPerg)
Pergunte(cPerg,.F.)

/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Envia controle para a funcao SETPRINT                        Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
wnrel:="Plsr731"					           //Nome Default do relatorio em Disco
wnrel:=SetPrint(cAlias,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,nTamanho)

/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  | Verifica se foi cancelada a operacao                                     Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
If nLastKey  == 27
	Return
Endif
/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Configura impressora                                                     Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
SetDefault(aReturn,cAlias)
If nLastKey = 27
	Return
Endif 

MsAguarde({|lEnd| R731Imp( @lEnd,wnRel,cAlias ) },Titulo )

Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё R731Imp  Ё Autor Ё Natie Sugahara        Ё Data Ё 27/07/03 Ё╠╠
╠╠цдддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Emite relatorio                                            Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
/*/
Static Function R731Imp()
Local   cSQL			:= ""
Local   cSQLMain		:= ""
Local   cSQLQ			:= ""
Local   cDet			:= ""
Local   nOrdem  		:= aReturn[8]
Local   cCodEspec		:= ""
Local   dDataAux		:= ctod("//")
Local   nPercent		:= 0 				//-- Percentual  de Procedimentos p/Especialidade


Local 	nTotCons		:= 0				//-- Total Geral de Consultas por Especialidade
Local   nTotProc		:= 0 				//-- Total Geral de procedimentos por Especialidade
Local   nVlrProc		:= 0 				//-- Total Geral Vlr por Especialidade                   
Local nx

Private nTotConsEsp		:= 0 				//-- Total de Consultas por Especialidade
Private nTotProcEsp		:= 0 				//-- Total de procedimentos por Especialidade
Private nVLrProcedi		:= 0 				//-- Total Vlr por Especialidade                   
Private aData 			:= {}

/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Acessa parametros do relatorio...                                        Ё
  Ё Variaveis utilizadas para parametros                                     Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
cOperadora	:= mv_par01					//-- codigo da Operadora
cCodEspDe	:= mv_par02					//-- Codigo de Especialidade De
cCodEspAte	:= mv_par03					//-- Codigo de Especialidade Atec
cCodMedDe	:= mv_par04					//-- Codigo Medico De
cCodMedAte	:= mv_par05					//-- Codigo Medico Ate
cDataDe 	:= mv_par06  				//-- mes/ano Inicial
cDataAte 	:= mv_par07  				//-- mes/ano Final

dDataDe 	:= CtoD( "01/" + substr(cDataDe ,1,2) + "/" + substr(cDataDe ,3,4) )
dDataAux	:= ctoD( "01/" + substr(cDataAte,1,2) + "/" + substr(cDataAte,3,4) )
dDataAte	:= CtoD(strzero(f_UltDia(dDataAux),02)+ "/" + substr(cDataAte,1,2) + "/" + substr(cDataAte,3,4) )

/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Faz filtro no arquivo...                                                 Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
cSQLMain := "SELECT BBD_CODESP, BBD_CODIGO, COUNT(*)NCONSULTA "
cSQLMain += "FROM  " + RetSQLName("BBD")    + " WHERE "
cSQLMain += "BBD_FILIAL = '"+xFilial("BBD") + "' AND "
cSQLMain += "D_E_L_E_T_ = ' ' AND "	
cSQLMain += "BBD_STATUS = '4' AND "															//-- Consultas Efetuadas
cSQLMain += "BBD_CODINT =  '"       + cOperadora                                              +"' AND "
cSQLMain += "BBD_CODESP >= '"       + cCodEspDe       +"' AND BBD_CODESP <= '"+ cCodEspAte    +"' AND "
cSQLMain += "BBD_CODIGO >= '"       + cCodMedDe       +"' AND BBD_CODIGO <= '"+ cCodMedAte    +"' AND "
cSQLMain += "BBD_DATA   >= '"       + dtos(dDataDe)   +"' AND BBD_DATA   <= '"+ dtos(dDataAte)+"' "

/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Se houver filtro executa parse para converter expressoes adv para SQL    Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
If ! Empty(aReturn[7])
	cSQLMain += " and " + PLSParSQL( aReturn[7] )
Endif
/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Define order by de acordo com a ordem...                                 Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
cSQLMain += " GROUP BY BBD_CODESP , BBD_CODIGO "
cSQLMain += " ORDER BY BBD_CODESP , BBD_CODIGO "
cSQLMain := PLSAvaSQL(cSQLMain)

PLSQuery(cSQLMain,"BBDTrb")

/*      10        20        30        40        50        60        70        80
12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
  Codigo Medico               Consulta Procedimento         Valor        % 
  999999 xxxxxxxxxxxxxxxxxxxx   99,999       99,999 99,999,999.99   999.99
  _____________________________________________________________________
  Total <Especialidade> .....  999,999      999,999 99,999,999.99 
              TOTAL GERAL ...
  _____________________________________________________________________ 
*/

If BBDTrb->(Eof())
   BBDTrb->(DbCloseArea())
   Help("",1,"PLSCRIGEN")
   Return
Endif
                  
BBDTrb->(DbGoTop())
While !(BBDTrb->( Eof() ) )
   	/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
 	  Ё Exibe mensagem...                                                  Ё
	  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
	MsProcTXT("Processando Consultas " +  BBDTrb->BBD_CODIGO + "..." )

	aAdd(aData, { BBDTrb->BBD_CODESP, BBDTrb->BBD_CODIGO, left(fDesc("BAU", BBDTrb->BBD_CODIGO, "BAU_NOME"),20) , BBDTrb->NCONSULTA,0,0  }  )
	BBDTrb->(DbSkip())
Enddo

/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Fecha arquivo...                                                   Ё
  юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд-|*/
BBDTrb->(DbCloseArea())

/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Query : Totaliza todos os procedimentos da Especialidade                 Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
PLSProcEsp()
aSort(aDAta,,,{|x,y| x[1]+strzero(x[6]) > y[1]+strzero(y[6]) } ) 

/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Impressao cabecalho                                                      Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Impr("","C")
Impr(oEmToAnsi(STR0005) + cOperadora + "-" + fDesc("BA0", cOperadora ,"BA0_NOMINT" ) , "C",,,01,.T. )  	//-- Operadora
Impr(oemToAnsi(STR0006) + DTOC(dDataDe) + " a " + DTOC(dDataAte), "C",,,01,.T. ) 							//-- Periodo
Impr("","C")
cCodEspec 	:= aData[1,1]
/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Especialidade Medica                                                     Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Impr("","C",,,03)
Impr(oemToAnsi(STR0007) + SPACE(1) + cCodEspec  + SPACE(1) + fDesc("BAQ" ,cOperadora + cCodEspec ,  "BAQ_DESCRI"),"C",,,03) 
Impr("","C")

For nX := 1 to Len(aData)
	/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  Ё Verifica se foi abortada a impressao ...                           Ё
	  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
	If Interrupcao(lAbortPrint)
		Exit
	Endif
   	/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
 	  Ё Exibe mensagem...                                                  Ё
	  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
	MsProcTXT("Imprimindo " +  fDesc("BAQ" ,cOperadora + aData[nx,1],  "BAQ_DESCRI") + "..." )


	If cCodEspec <> aData[nX,1]
		/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		  Ё Total da Especialidade                                                   Ё
		  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
		PLSImpTotEsp(cCodEspec) 
		/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		  Ё Especialidade Medica                                                     Ё
		  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
		If li + 4 >= 58
			li := 0
		Endif
		Impr("","C",,,03)
		Impr(oemToAnsi(STR0007) + SPACE(1) + cCodEspec  + SPACE(1) +fDesc("BAQ" ,cOperadora + aData[nX,1] ,  "BAQ_DESCRI"),"C",,,03) 
		Impr("","C")
		cCodEspec 	:= aData[nX,1]
	Endif
	/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  Ё Imprime linha de Detalhe p/Medico                                  Ё
	  юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд-|*/
	nVLrProcedi	:= 0
	Aeval(aData, {|x| If(x[1]= cCodEspec, nVLrProcedi+= x[6],0)  } ) 
	nPercent:= If( nVLrProcedi > 0 , (aData[nx,6] / nVLrProcedi ) * 100, 0 )
	cDet 	:= aData[nX,2]	 + SPACE(1) + left(aData[nX,3],20)+ SPACE(3)
	cDet 	+= Transform( aData[nx,4]         , "@E     99,999") + SPACE(7)
	cDet 	+= Transform( aData[nx,5]         , "@E     99,999") + SPACE(1)
	cDet 	+= Transform( aData[nx,6]         , "@E 99,999,999.99") + SPACE(3)
	cDet 	+= Transform( nPercent			   , "@E     999.99")
	Impr(cDet,"C",,,03)
	nTotConsEsp	+= aData[nX,4]
	nTotCons	+= aData[nX,4]
	nTotProcEsp	+= aData[nX,5]
	nTotProc	+= aData[nX,5]
	nVlrProc	+= aDAta[nX,6] 
	
Next nX
/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Total da Especialidade                                                   Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
PLSImpTotEsp(cCodEspec)

/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Total Geral da Operadora                                           Ё
  юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд-|*/
cDet := SPACE(13) + "TOTAL GERAL ... "
cDet += Transform( nTotCons   ,"@E 999,999"    ) + SPACE(6)
cDet += Transform( nTotProc   , "@E 999,999"   ) + SPACE(1)
cDet += Transform( nVlrProc   , "@E 99,999,999.99") + SPACE(3)
Impr(cDet,"C",,,03)	
Impr(__PrtThinLine() ,"C")	


/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Libera impressao                                                         Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
m_pag := 0
Impr("","F")
If  aReturn[5] == 1
	Set Printer To
	Ourspool(wnRel)
EndIf
/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Fim do Relat╒rio                                                         Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Return




Static Function  PLSProcEsp()
Local cSQLQ	:= ""

/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Procedimentos gerados por Medico / Especialidade                         Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
cSQL := "SELECT BD6_CODESP, BD6_CODRDA, BD6_NOMSOL,  SUM(BD6_QTDPRO)nQtdeProcedi,  SUM(BD6_VLRPAG)nVlrProcedimento "
cSQL += "FROM " + RetSQLName("BD6")+" WHERE "
cSQL += "BD6_FILIAL = '" + xFilial("BD6") + "' AND "
cSQL += "D_E_L_E_T_ = ''  AND "
cSQL += "BD6_FASE   = '4' AND "									//-- Somente Faturado
cSQL += "BD6_SITUAC = '1' AND " 								//-- Ativo 
/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Filtra pelos parametros selecionados ...                                 Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
cSQL += "BD6_CODOPE  = '" + cOperadora    +"' AND "
cSQL += "BD6_CODESP >= '" + cCodEspDe     +"' AND BD6_CODESP <= '"+ cCodEspAte    +"' AND "
cSQL += "BD6_CODRDA >= '" + cCodMedDe     +"' AND BD6_CODRDA <= '"+ cCodMedAte    +"' AND "
//cSQL += "BD6_CDPFSO <> '' AND "
cSQL += "BD6_DATPRO >= '" + dtos(dDataDe )+"' AND BD6_DATPRO <= '" + dtos(dDataAte) +"' "
cSQL += "GROUP BY BD6_CODESP, BD6_CODRDA, BD6_NOMSOL "
cSQL := PLSAvaSQL(cSQL)
PLSQuery(cSQL,"BD6Trb")

BD6Trb->(dbGoTop())
While !BD6Trb->(eof() )
	/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  Ё Verifica se foi abortada a impressao...                            Ё
	  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
	If Interrupcao(lAbortPrint)
		Exit
	Endif
   	/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
 	  Ё Exibe mensagem...                                                  Ё
	  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
	MsProcTXT("Processando RDA " +  BD6Trb->BD6_NOMSOL + "..." )

	nPos 	:= 	Ascan(aData, {|x| x[1] + x[2] = BD6Trb->(BD6_CODESP + BD6_CODRDA) } )
	If nPos > 0 
		aData[nPos,5]:= aData[nPos,5] + Bd6Trb->nQtdeProcedi
		aData[nPos,6]:= aData[nPos,6] + Bd6Trb->nVlrProcedimento
	Else
		aAdd(aData, { BD6Trb->BD6_CODESP , BD6Trb->BD6_CODRDA, BD6Trb->BD6_NOMSOL ,0,Bd6Trb->nQtdeProcedi,nVlrProcedimento  }  )
	Endif
	BD6Trb->(dbSkip()) 
Enddo
BD6Trb->( dbCloseArea() )
Return



Static Function  PLSImpTotEsp(cCodEspec)  
Local cDet	:= ""		

If li + 4 >= 58
	li := 0
Endif			
Impr("","C")
Impr(__PrtThinLine() ,"C")
cDet := "Total   " + LEFT(fDesc("BAQ"  ,cOperadora + cCodEspec ,  "BAQ_DESCRI") , 15) + "..... "
cDet += Transform( nTotConsEsp         ,"@E 999,999"    ) + SPACE(6)				//-- Total de Consulta p/ Especialidade
cDet += Transform( nTotProcEsp         , "@E 999,999"   ) + SPACE(1)				//-- Total de Procedimentos p/ Especialidade
cDet += Transform( nVLrProcedi         , "@E 99,999,999.99") + SPACE(3)				//-- Total Pagamento por Especialidade
Impr(cDet,"C",,,03)	
Impr(__PrtThinLine() ,"C")
Impr("","C")

nTotConsEsp	:= 0
nTotProcEsp := 0 
nVLrProcedi := 0

Return

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбдддддддддддддддддддддддбддддддбддддддддд©╠╠
╠╠ЁFun┤└o    Ё fCriaSX1  Ё Autor Ё Sandro Hoffman Lopes  Ё Data Ё 05/04/06Ё╠╠
╠╠цддддддддддедддддддддддадддддддадддддддддддддддддддддддаддддддаддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Verifica Grupo do Pergunte no SX1 e cria se necessario     Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function fCriaSX1(cPerg)

   Local aRegs	:=	{}
   
   aadd(aRegs,{cPerg,"01","Operadora              ?","","","mv_ch1","C", 4,0,0,"G",""        ,"mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","B89","","",""})
   aadd(aRegs,{cPerg,"02","Especialidade De       ?","","","mv_ch2","C", 3,0,0,"G",""        ,"mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","BAP","","",""})
   aadd(aRegs,{cPerg,"03","Especialidade Ate      ?","","","mv_ch3","C", 3,0,0,"G","naovazio","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","BAP","","",""})
   aadd(aRegs,{cPerg,"04","RDA De                 ?","","","mv_ch4","C", 6,0,0,"G",""        ,"mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","BAU","","",""})
   aadd(aRegs,{cPerg,"05","RDA Ate                ?","","","mv_ch5","C", 6,0,0,"G","naovazio","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","BAU","","",""})
   aadd(aRegs,{cPerg,"06","Mes/Ano Inicial        ?","","","mv_ch6","C", 6,0,0,"G",""        ,"mv_par06","","","","","","","","","","","","","","","","","","","","","","","","",""   ,"","",""})
   aadd(aRegs,{cPerg,"07","Mes/Ano Final          ?","","","mv_ch7","C", 6,0,0,"G","naovazio","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","",""   ,"","",""})
  
   PlsVldPerg( aRegs )
     
Return
