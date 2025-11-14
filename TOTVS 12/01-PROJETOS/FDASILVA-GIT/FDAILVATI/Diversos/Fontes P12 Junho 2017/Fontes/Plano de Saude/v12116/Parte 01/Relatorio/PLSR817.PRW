
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PLSR817.CH"
#INCLUDE "TOPCONN.CH"

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSR817 Ё Autor Ё Natie Sugahara         Ё Data Ё 12/07/03 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Encaminhamentos Internos                                   Ё╠╠╠
╠╠Ё          Ё                                                            Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSR817()                                                  Ё╠╠╠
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
Function PLSR817()
/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Define variaveis padroes para todos os relatorios...                     Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
PRIVATE wnRel         
PRIVATE cNomeProg   := "PLSR817"
PRIVATE nLimite     := 132
PRIVATE nTamanho    := "M"
PRIVATE Titulo		:= oEmToAnsi(STR0001)				//-- Encaminhamentos Internos
PRIVATE cDesc1      := oEmToAnsi(STR0001)
PRIVATE cDesc2      := ""
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BBD"
PRIVATE cPerg       := "PLR817"
PRIVATE Li         	:= 0
PRIVATE m_pag       := 1
PRIVATE lCompres    := .F.
PRIVATE lDicion     := .F.
PRIVATE lFiltro     := .T.
PRIVATE lCrystal    := .F.
PRIVATE aReturn     := { oEmToAnsi(STR0002), 1,oEmToAnsi(STR0003) , 1, 1, 1, "",1 }
PRIVATE aOrd		:= { STR0004 }														//-- Medico solicitante
PRIVATE lAbortPrint := .F.
PRIVATE cCabec1     := ""
PRIVATE cCabec2     := ""

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis Utilizadas na funcao IMPR                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE cCabec
PRIVATE Colunas		:= 132
PRIVATE AT_PRG  	:= "PLSR817"
PRIVATE wCabec0 	:= 1
PRIVATE wCabec1		:= ""
PRIVATE wCabec2		:= ""
PRIVATE wCabec3		:= ""
PRIVATE wCabec4		:=""
PRIVATE wCabec5		:=""
PRIVATE wCabec6		:=""
PRIVATE wCabec7		:=""
PRIVATE wCabec8		:=""
PRIVATE wCabec9		:=""
PRIVATE CONTFL		:=1
PRIVATE cPathPict	:= ""


Pergunte(cPerg,.F.)

/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Envia controle para a funcao SETPRINT                        Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
wnrel:="Plsr817"					           //Nome Default do relatorio em Disco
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

MsAguarde({|lEnd| R817Imp(@lEnd,wnRel,cAlias)},Titulo)

Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё R817Imp  Ё Autor Ё Natie Sugahara        Ё Data Ё 12/07/03 Ё╠╠
╠╠цдддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Emite relatorio                                            Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
/*/
Static Function R817Imp()
Local   cSQL			:= ""
Local   cPict			:= "@E 999"
Local   cDEt			:= ""
//Local   cCodSolic		:= ""
//Local   cCodMed			:= ""
Local   cCodUni			:= ""
local   cCodOpe			:= ""
//Local   cCodEspec		:= ""
//Local   nOrdem  		:= aReturn[8]
//Local   aSolicitante	:= {}
//Local   aConsultas		:= {}

Local   nConsultas		:= 0
Local   nTotConsulta	:= 0
Local   nSolicit		:= 0
Local   nTotSolicit		:= 0

/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Acessa parametros do relatorio...                                        Ё
  Ё Variaveis utilizadas para parametros                                     Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
cOpeDe   	:= mv_par01					//-- Codigo da Operadora De
cOpeAte  	:= mv_par02					//-- Codigo da Operadora Ate
cUnidaDe	:= mv_par03					//-- Codigo da Unidade de Atendimento De
cUnidaAte	:= mv_par04					//-- Codigo da Unidade de Atendimento Ate
cCodMedDe	:= mv_par05					//-- Codigo Medico De
cCodMedAte	:= mv_par06					//-- Codigo Medico Ate
dDataDe		:= mv_par07  				//-- Periodo De
dDataAte	:= mv_par08					//-- Periodo Ate
nSinAnal  	:= mv_par09					//-- 1- Sintetico 2- Analitico
If nSinAnal = 1				//-- Modo sintetico
	wCabec1		:= space(3) + oEmToAnsi(STR0009)
Else
	wCabec1		:= space(3) + oEmToAnsi(STR0008)
Endif	

/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Faz filtro no arquivo...                                                 Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
#IFDEF TOP
	cSQL := "SELECT * FROM "+BBD->(RetSQLName("BBD"))+" WHERE "
	cSQL += "BBD_FILIAL = '"+xFilial("BBD")+"' "
	cSQL += "AND D_E_L_E_T_ = ' '   AND " 
	cSQL += "BBD_CODSOL <> '999999' AND "
	cSQL += "BBD_CODSOL <> ''       AND "
	cSQL += "BBD_CODINT >= '" + cOpeDe         +"' AND BBD_CODINT <= '"+ cOpeAte        +"' AND "
	cSQL += "BBD_CODLOC >= '" + cUnidaDe       +"' AND BBD_CODLOC <= '"+ cUnidaAte      +"' AND "
	cSQL += "BBD_CODIGO >= '" + cCodMedDe      +"' AND BBD_CODIGO <= '"+ cCodMedAte     +"' AND "
	cSQL += "BBD_DATA   >= '" + DTOS(dDataDe)  +"' AND BBD_DATA   <= '"+ DTOS(dDataAte) +"' "
	/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  Ё Se houver filtro executa parse para converter expressoes adv para SQL    Ё
	  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
	If ! Empty(aReturn[7])
		cSQL += " and " + PLSParSQL(aReturn[7])
	Endif
	/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  Ё Define order by de acordo com a ordem...                                 Ё
      юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды */
	cSQL += " ORDER BY BBD_FILIAL + BBD_CODINT + BBD_CODLOC + BBD_CODSOL "
	cSQL := PLSAvaSQL(cSQL)
	TCQUERY cSQL NEW ALIAS "BBDTrb"
#ENDIF
BBDTrb->(dbgoTop())
Li 		:= 0
While  !( BBDTrb->(Eof()) )
	/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  Ё Verifica se foi abortada a impressao...                            Ё
	  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
	If Interrupcao(lAbortPrint)
		Exit
	Endif
	cCodOpe	:= 	BBDTrb->BBD_CODINT
	While  !( BBDTrb->(Eof()) ) .AND. cCodOpe = BBDTrb->BBD_CODINT
		cCodOpe	:= 	BBDTrb->BBD_CODINT
		cCodUni	:= 	BBDTrb->BBD_CODLOC
		cCodSol	:=  BBDTrb->BBD_CODSOL
		/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		  Ё Consultas Efetuadas                                                Ё
		  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
		nConsultas	:= PLR817EFETUA( cCodOpe,  cCodUni , cCodSol )
		nTotConsulta+= nConsultas
		While  !( BBDTrb->(Eof()) ) .And. cCodOpe + cCodUni + cCodSol = BBDTrb->( BBD_CODINT+ BBD_CODLOC+ BBD_CODSOL )
		
		   	/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		 	  Ё Exibe mensagem...                                                  Ё
	    	  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
			MsProcTXT("Imprimindo " +  cCodSol + "..." )
			/* 34567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
			   Codigo Solicitante                    CR                       Codigo Solicitado                     Especialid  Dt Atendto
			   999999 xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx xx-99999                 999999 xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx xxxxxxxxxx  99/99/9999
            */
			If nSinAnal = 2																//--  Modo Analitico
				//-- Medico solicitante
				BAU->( dbSetOrder(1) )
				BAU->( dbSeek(xFilial("BAU")+ BBDTrb->(BBD_CODSOL)  ) )
				cDet	:= BBDTrb->(BBD_CODSOL)     + SPACE(1)																						//-- Medico Solicitante
				cDet	+= LEFT(BAU->BAU_NOME,30)   + SPACE(1) + BAU->(BAU_SIGLCR + SPACE(1) + BAU_ESTCR  + "-" + BAU_CONREG ) + SPACE(4)
		        cDet	+= BBDTrb->(BBD_CODIGO)     + SPACE(1) + left(fDesc("BAU",BBDTrb->(BBD_CODIGO), "BAU_NOME"),30) + SPACE(1)				//-- Medico Solicitado
				cDet    += substr(fDesc("BAQ", BBDTrb->(BBD_CODINT + BBD_CODIGO ) ,"BAQ_DESCRI"),1,10) 				   + SPACE(2) 				//-- Especialidade  / Det Atdto
				cDet	+= ConvertData(BBDTrb->BBD_DATA)
				Impr(cDet ,"C",,,03,.T.)
			Endif
			nSolicit ++
			nTotSolicit ++
			BBDTrb->( dbSkip() ) 
		Enddo
		/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		  Ё Impressao do Total por Medico solicitante                          Ё
	  	  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
		If nSinAnal = 2 								//-- Modo Analitico
			Impr(""   ,"C")
			cDet	:= "Encaminhamentos ...............: " + space(3) + Transform( nSolicit   ,cPict ) + space(24)
			cDet 	+= "No de Consultas ...............: " + space(1) + Transform( nConsultas ,cPict )
			Impr(cDet ,"C",,,03,.T.)
			Impr(""   ,"C",,,03,.T.)
		Else 
			BAU->(dbSetOrder(1) )
			BAU->( dbSeek(xFilial("BAU")+ cCodSol  ) )
			cDet	:=  cCodSol     + SPACE(1)																						//-- Medico Solicitnate
			cDet	+= LEFT(BAU->BAU_NOME,30)   + SPACE(1) + BAU->(BAU_SIGLCR + SPACE(1) + BAU_ESTCR  + "-" + BAU_CONREG ) + SPACE(7)
			cDet	+= Transform( nSolicit ,cPict ) + space(8)
			cDet 	+= Transform( nConsultas ,cPict )
			Impr(cDet ,"C",,,03,.T.)
		Endif	
		nSolicit	:= 0
		nConsultas	:= 0
	Enddo
	Impr("","C")
	If nSinAnal = 1 									//-- Modo Sintetico
		Impr( __PrtThinLine() ,"C") 
		cDet := "Totais ........................: " + Space(33) + Transform(nTotSolicit  ,cPict) + space(8) + Transform( nTotConsulta ,cPict )
	Else
		cDet := "Total de Encaminhamentos ......: " + space(3) + Transform( nTotSolicit  ,cPict) + Space(24)
		cDet += "Total Consultas ...............: " + space(1) + Transform( nTotConsulta ,cPict )
	Endif
	Impr(cDet	, "C",,,03,.T.)
	Impr(""     , "C",,,03,.T.)
	nTotConsulta 	:= 0
	nTotSolicit		:= 0
Enddo
Impr("","F")
/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Fecha arquivo...                                                   Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
BBDTrb->(DbCloseArea())

/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Libera impressao                                                         Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
If  aReturn[5] == 1
	Set Printer To
	Ourspool(wnRel)
EndIf
/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Fim do Relat╒rio                                                         Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Return
  

Static Function ConvertData(cData )
Return ( substr(cData,7,2) + "/" + substr( cData,5,2) + "/" + substr(cData,1,4) )


/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPLR817EFETUA╨Autor  ЁMicrosiga           ╨ Data Ё  07/11/03   ╨╠╠
╠╠лммммммммммьммммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁConsultas Efetudas    s                                       ╨╠╠
╠╠╨          Ё                                                              ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                           ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function  PLR817EFETUA( cCodOpe,  cCodUni , cCodSol)  
					
Local cSQL		:= 0
Local nConsultas:= 0
Local aAreaBBDtrb:= BBDTrb->( GetArea() )

cSQL := "SELECT  BBD_FILIAL , BBD_CODINT , BBD_CODLOC, BBD_CODIGO,BBD_STATUS, COUNT(*) BBDAUX "
cSQL += "FROM "+BBD->(RetSQLName("BBD")) +" WHERE "
cSQL += "BBD_FILIAL = '"+xFilial("BBD")+"' "
cSQL += "AND D_E_L_E_T_ = ' ' AND "
cSQL += "BBD_STATUS = '4' AND "
cSQL += "BBD_CODINT = '"  + cCodOpe +"' AND "
cSQL += "BBD_CODLOC = '"  + cCodUni +"' AND "
cSQL += "BBD_CODIGO =  '" + cCodSol +"' AND "
cSQL += "BBD_DATA   >= '" + DTOS(dDataDe)   +"' AND BBD_DATA   <= '"+ DTOS(dDataAte)+"' "
/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Se houver filtro executa parse para converter expressoes adv para SQL    Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
If ! Empty(aReturn[7])
	cSQL += " and " + PLSParSQL( aReturn[7] )
Endif
cSQL  += "GROUP BY	 BBD_FILIAL , BBD_CODINT , BBD_CODLOC, BBD_CODIGO, BBD_STATUS "
cSQL := PLSAvaSQL(cSQL)
TCQUERY cSQL NEW ALIAS "BBDAux3"

/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё numero de Consultas Eftuadas                                             Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
nConsultas := BBDAux3->BBDAUX

BBDAux3->(dbCloseArea())

/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Restaura Area anterior                                                   Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
RestArea(aAreaBBDTrb)

Return(nConsultas)
