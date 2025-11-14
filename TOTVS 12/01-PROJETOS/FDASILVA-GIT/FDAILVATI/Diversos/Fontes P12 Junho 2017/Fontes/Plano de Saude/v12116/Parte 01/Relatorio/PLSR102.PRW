
#include "PLSR102.CH"
#IFDEF TOP
   #INCLUDE "TOPCONN.CH"
#ENDIF

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSR102 Ё Autor Ё Natie Sugahara         Ё Data Ё 17/06/03 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Pacotes                                                    Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSR102()                                                  Ё╠╠╠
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
Function PLSR102()
/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Define variaveis padroes para todos os relatorios...                     Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
PRIVATE wnRel         
PRIVATE cNomeProg   := "PLSR102"
PRIVATE nLimite     := 132
PRIVATE nTamanho    := "M"
PRIVATE Titulo		:= oEmToAnsi(STR0001)
PRIVATE cDesc1      := oEmToAnsi(STR0001)
PRIVATE cDesc2      := ""
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BLD"
PRIVATE cPerg       := "PLS102"
PRIVATE Li         	:= 0
PRIVATE m_pag       := 1
PRIVATE lCompres    := .F.
PRIVATE lDicion     := .F.
PRIVATE lFiltro     := .T.
PRIVATE lCrystal    := .F.
PRIVATE aReturn     := { oEmToAnsi(STR0002), 1,oEmToAnsi(STR0003) , 1, 1, 1, "",1 }
PRIVATE aOrd		:= { STR0004}														//-- pacote
PRIVATE lAbortPrint := .F.
PRIVATE cCabec1     := ""
PRIVATE cCabec2     := ""

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis Utilizadas na funcao IMPR                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE cCabec
PRIVATE Colunas		:= 132
PRIVATE AT_PRG  	:= "PLSR102"
PRIVATE wCabec0 	:= 1
PRIVATE wCabec1		:= space(3) + oemtoAnsi(STR0009)					//-- Cabecalho do Detalhe
PRIVATE wCabec2		:=""
PRIVATE wCabec3		:=""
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
wnrel:="Plsr102"					           //Nome Default do relatorio em Disco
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

RptStatus({|lEnd| R102Imp(@lEnd,wnRel,cAlias)},Titulo)

Return


/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё R102Imp  Ё Autor Ё Natie Sugahara        Ё Data Ё 17/06/03 Ё╠╠
╠╠цдддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Emite relatorio                                            Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
/*/
Static Function R102Imp()
Local   cSQL			:= ""
Local   cPict			:= "@E    9,999.9999"
Local   cPictVL			:= "@E  9,999,999.99"
Local   cCodOperadora	:= ""
Local   cProcedi		:= ""
Local   nX				:= 0
Local   nOrdem  		:= aReturn[8]
Local 	nTotUs      	:= nTotUsProc  	:= 0
Local   nTotVlr     	:= nTotVlrProc	:= 0
Local   aProcedi		:= {}
Local   aTpProcedi		:= { ;
							  {"0",	"Procedimento"  },;
                              {"1", "Material"      },;
                              {"2", "Medicamento"   },;
                              {"3", "Taxas"         },;
                              {"4", "Diarias"       },;
                              {"5", "Ortese/Protese"} ;
                           }

/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  Ё Acessa parametros do relatorio...                                        Ё
  Ё Variaveis utilizadas para parametros                                     Ё
  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
cOpeDe		:= mv_par01					//-- Codigo da operadora Inicial
cOpeAte		:= mv_par02					//-- Codigo da operadora Final
cPadDe		:= mv_par03					//-- Codigo Tab. Padrao Inicial 
cPadAte		:= mv_par04					//-- codigo Tab. Padrao Final 
cProcDe		:= mv_par05					//-- codigo Procedimento Inicial
cProcAte	:= mv_par06 				//-- codigo Procedimento Final
cPacDe		:= mv_par07 				//-- Codigo Pacote Inicial
cPacAte		:= mv_par08					//-- Codigo Pacote Final

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Faz filtro no arquivo...                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
#IFDEF TOP
        cSQL := "SELECT * FROM "+BLD->(RetSQLName("BLD"))+" WHERE "
        cSQL += "BLD_FILIAL = '"+xFilial("BLD")+"' "
        cSQL += "AND D_E_L_E_T_ = ' '  AND "
        cSQL += "BLD_CODINT >= '"+cOpeDe   +"' AND BLD_CODINT <= '"+cOpeAte   +"' AND "
        cSQL += "BLD_CODPAD >= '"+cPadDe   +"' AND BLD_CODPAD <= '"+cPadAte   +"' AND "
        cSQL += "BLD_CODPRO >= '"+cProcDe  +"' AND BLD_CODPRO <= '"+cProcAte  +"' AND "
        cSQL += "BLD_CODPAC >= '"+cPacDe   +"' AND BLD_CODPAC <= '"+cPacAte   +"'"
        //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
        //Ё Se houver filtro executa parse para converter expressoes adv para SQL    Ё
        //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        If ! Empty(aReturn[7])
			cSQL += " and " + PLSParSQL(aReturn[7])
        Endif   
        //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
        //Ё Define order by de acordo com a ordem...                                 Ё
        //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды                                                     7
		cSQL += " ORDER BY BLD_FILIAL+BLD_CODINT+ BLD_CODPAD+ BLD_CODPRO+ BLD_CODPAC"
		cSQL := PLSAvaSQL(cSQL)
        TCQUERY cSQL NEW ALIAS "BLDTrb"
#ENDIF        

BLDTrb->(dbgoTop())
SetRegua(BLDTrb->(RecCount()))
Li 		:= 0 
Impr("","C") 
While  !( BLDTrb->(Eof()) )
	IncRegua()
	
	If BLDTrb->BLD_CODINT # cCodOperadora
		cDet	:= oEmToAnsi(STR0005) + Transform(BLDTrb->BLD_CODINT,"@R #.###")  + SPACE(1)
		cDet	+= fDesc("BA0",BLDTrb->BLD_CODINT,"BA0->BA0_NOMINT" )							//-- Cod OPeradora e Descricao
		Impr(cDet,"C",,,00,.T.)
		cCodOperadora	:= BLDTrb->BLD_CODINT
	Endif
	cDet	:= oEmToAnsi(STR0008) + BLDTrb->BLD_CODPAD	 + space(1)
	cDet	+= fDesc("BR4",BLDTrb->(BLD_CODPAD) ,"BR4_DESCRI" )  								//-- Tabela Padrao
	Impr(cDet,"C",,,03,.F.)

	cDet	:= oEmToAnsi(STR0004)+"  : "+ BLDTrb->(BLD_CODPAC + space(1)+ BLD_DESCRI)			//-- Pacote
	Impr(cDet,"C",,,80,.T.)

	cDet	:= oEmToAnsi(STR0007)+ Alltrim(BLDTrb->BLD_CODPRO)+ space(1)
	cDet	+= fDesc("BR8",BLDTrb->(BLD_CODPAD+ BLD_CODPRO) ,"BR8_DESCRI" )  					//-- Procedimento Principal	
	Impr(cDet,"C",,,03,.T.)
	/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  Ё Impressao do Detalhe                                               Ё
	  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
	cSQL := "SELECT * FROM "+BLE->(RetSQLName("BLE"))+" WHERE D_E_L_E_T_ = '' AND "
    cSQL += "BLE_FILIAL = '"+xFilial("BLE")+"' AND BLE_CODINT+BLE_CODPAD+BLE_CODPRO+BLE_CODPAC = '" + BLDTrb->(BLD_CODINT + BLD_CODPAD + BLD_CODPRO + BLD_CODPAC)
    cSQL += "' ORDER BY BLE_FILIAL+BLE_CODINT+BLE_CODPAD+ BLE_CODPRO+ BLE_CODPAC + BLE_TIPO+ BLE_CODTAB + BLE_CODOPC"
    cSQL := PLSAvaSQL(cSQL)
    #IFDEF TOP
       TCQUERY cSQL NEW ALIAS "BLETrb"
    #ENDIF
    BLETrb->(DbGoTop())

	/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  Ё Processao Detalhes                                                 Ё
	  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
	aProcedi	:= {}
	While !BLETrb->( eof() )
	
		Aadd(aProcedi, { BLETrb->(BLE_CODINT+ BLE_CODPAD+ BLE_CODPRO+ BLE_CODPAC),;
						 BLETrb->BLE_TIPO , ;
						 BLETrb->BLE_CODTAB + SPACE(1) + left(fDesc("BF8", BLETrb->(BLE_CODINT+BLE_CODTAB) ,"BF8_DESCM" ),30) , ;
		                 BLETrb->BLE_CODOPC + SPACE(1) + left(fDesc("BA8", BLETrb->BLE_CODOPC +alltrim(BLDTrb->BLD_CODINT)+ BLETrb->BLE_CODTAB , "BA8_DESCRI",,,4),20) , ;
		                 BLETrb->BLE_VALCH ,;
		                 BLETrb->BLE_VALFIX,;
		                 BLETrb->BLE_ATIVO  ;
		                 };
            )

		BLETrb->(dbSkip())
	EndDo
	/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  Ё Ordena  pelo Vinculo                                               Ё
	  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
	aSort( aProcedi,,,{ |x,y| x[1]+x[2] +x[3]< y[1]+ y[2]+y[3] } )

	/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  Ё Impressao da Linha de  Detalhe                                     Ё
	  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
	cProcedi	:= ""
	For nX	:= 1 to Len(aProcedi)
		If cProcedi # aProcedi[nX,2]
		
			//-- classificacao de Procedimento
			nPos := Ascan( aTpProcedi,{|x| x[1] ==aProcedi[nX,2]})
	  		//-- Total por Procedimento
			If nX <> 1
				ImprTotal(aProcedi,cProcedi) 
			Endif	
		  	If nPos > 0
		  		Impr("","C",000,.f.)
		  		Impr(aTpProcedi[nPos,2],"C",,,003, .F. )					//-- Classificacao
		  	Else
		  		Impr("","C",000,.f.)
	  		Endif
			cProcedi := aProcedi[nX,2]
		Endif
		Impr(aProcedi[nX,3]                     , "C",,,018 ,.F.) 				//-- Tabela
		Impr(aProcedi[nX,4]                     , "C",,,057 ,.F.) 				//-- Procedimeto
		Impr(Transform(aProcedi[nX,5], cPict  ) ,"C" ,,,0100,.F.) 				//-- US
		Impr(Transform(aProcedi[nX,6], cPictVl ), "C",,,0112,.F.) 				//-- Valor Fixo
		Impr(aProcedi[nX,7]                     , "C",,,0131,.T.) 				//-- Ativo
	Next nX
	/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  Ё Total do procedimento/Classificao                                  Ё
	  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/

	ImprTotal(aProcedi,cProcedi) 						//-- Total do Procedimento 
	/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  Ё Total do procedimento principal                                    Ё
	  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
	aEval(aProcedi, { |x| nTotUs     += x[5] })
	aEval(aProcedi, { |x| nTotVlr    += x[6] })
	Impr("","C",,,00,.T.)
	Impr(oEmToAnsi(STR0011)+ SPACE(1) + left(fDesc("BR8",BLDTrb->(BLD_CODPAD+ BLD_CODPRO) ,"BR8_DESCRI" ) ,20) ,"C",,,057,.F.)				//-- Procd.Principal
	Impr(Transform(nTotUs , cPict  ),"C",,,100,.F.)
	Impr(Transform(ntotVlr, cPictVL),"C",,,112,.T.)
	nTotUs      	:= 0
	nTotVlr    		:= 0
	cDet    := __PrtThinLine()
	Impr(cDet,"C",,,00,.T.)
    BLETrb->(DbCloseArea())	
	BLDTrb->(dbSkip())
EndDo

Impr("","F")

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha arquivo...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BLDTrb->(DbCloseArea())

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

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁImprTotal ╨Autor  ЁMicrosiga           ╨ Data Ё  06/25/03   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁImprime Totais                                              ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function ImprTotal(aProcedi,cProcedAnt) 
Local nX			:= 0
Local nTotUsProc  	:= 0
Local nTotVlrProc	:= 0
Local cPict			:= "@E    9,999.9999"
Local cPictVL		:= "@E  9,999,999.99"

aEval(aProcedi, { |x| If( cProcedAnt= x[2],nTotUsProc += x[5],"") })
aEval(aProcedi, { |x| If( cProcedAnt= x[2],nTotVlrProc+= x[6],"") })

Impr(oEmToAnsi(STR0010)             ,"C",,,057,.F.)								//-- Total ...
Impr(Transform(nTotUsProc , cPict  ),"C",,,100,.F.)
Impr(Transform(ntotVlrProc, cPictVL),"C",,,112,.T.)

Return(nil)
