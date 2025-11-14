#include "PROTHEUS.CH"
#include "PLSMGER.CH"                    
#INCLUDE "PLSR452.CH"
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    ЁPLSR452  Ё Autor Ё Alexander Santos       Ё Data Ё 15.03.06 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao ЁEmite horarios da agenda disponivel						  Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSR452                                                    Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Uso      Ё Advanced Protheus                                          Ё╠╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Alteracoes desde sua construcao inicial                               Ё╠╠╠
╠╠цддддддддддбддддддбдддддддддддддбддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Data     Ё BOPS Ё Programador Ё Breve Descricao                       Ё╠╠╠
╠╠цддддддддддеддддддедддддддддддддеддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё25/05/06	 Ё      Ё DAVID		  Ё-GeraГЦo em modo de ImpressЦo Paisagem Ё╠╠╠
╠╠Ё 		 |		|			  |-Parametro de nЗmero de dias de agen-  Ё╠╠╠
╠╠Ё			 |		|			  |damento								  Ё╠╠╠
╠╠Ё  		 |		|			  |-Destaque com "*" antes do nЗmero de   Ё╠╠╠ 
╠╠Ё  		 |		|			  |dias as RDAS que os dias de AgendamentoЁ╠╠╠ 
╠╠Ё  		 |		|			  |superam o Parametro de dias			  Ё╠╠╠
╠╠Ё          |      |             |-ImpressЦo do campo BAU_DESCRI         Ё╠╠╠
╠╠Ё          |      |             |-Agrupamento de Especialidades separa- Ё╠╠╠
╠╠Ё          |      |             |das por uma linha em branco            Ё╠╠╠
╠╠Ё 		 |		|			  |-RevisЦo do calculo de Horas Semanais  Ё╠╠╠ 
╠╠Ё 		 |		|			  |para apurar apenas horas dos dias da   Ё╠╠╠ 
╠╠Ё 		 |		|			  |Semana que a RDA Atende	              Ё╠╠╠
╠╠юддддддддддаддддддадддддддддддддаддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define nome da funcao                                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Function PLSR452()

LOCAL cCodOpe
LOCAL cLocDe
LOCAL cLocAte
LOCAL cEspDe
LOCAL cEspAte
LOCAL cRdaDe
LOCAL cRdaAte
LOCAL dDataDe
LOCAL dDataAte
LOCAL cNdias

PRIVATE aResumo		:= {}
PRIVATE pMoeda      := "@E 99,999.99"
PRIVATE pMoeda1     := "@E 99,999,999.99"
PRIVATE nQtdLin     := 64     
PRIVATE nLimite     := 220     
PRIVATE cTamanho    := "G"     
PRIVATE cDesc1      := ""
PRIVATE cDesc2      := "" 
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BB7"
PRIVATE nLi         := 1   
PRIVATE m_pag       := 1    
PRIVATE lCompres    := .F. 
PRIVATE lDicion     := .F. 
PRIVATE lFiltro     := .T. 
PRIVATE lCrystal    := .F. 
PRIVATE aOrderns    := {STR0017,STR0018,STR0019} 
PRIVATE lAbortPrint := .F.
PRIVATE nColuna     := 01 
PRIVATE aLinha      := {}
PRIVATE cPerg       := "PLR452"
PRIVATE cRel        := "PLSR452"
PRIVATE cTitulo     := STR0001      
PRIVATE cCabec1     := ""
PRIVATE cCabec2 	:= ""
PRIVATE aReturn     := { "", 1,"", 1, 1, 1, "",1 } 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Testa ambiente do relatorio somente top...                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ! PLSRelTop()
   Return
Endif    
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza SX1                                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
CriaSX1(cPerg)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chama SetPrint (padrao)                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cRel  := SetPrint(cAlias,cRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrderns,lCompres,cTamanho,{},lFiltro,lCrystal)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se foi cancelada a operacao (padrao)                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nLastKey  == 27 
   Return
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca os parametros...  Sai se o usuario clicar no X                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Pergunte(cPerg,.F.)   
   Return 
Endif             
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Alimenta variaveis conforme parametros									 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cCodOpe	 := Mv_Par01
cLocDe	 := Mv_Par02
cLocAte	 := Mv_Par03
cEspDe   := Mv_Par04
cEspAte  := Mv_Par05
cRdaDe   := Mv_Par06
cRdaAte  := Mv_Par07
dDataDe	 := Mv_Par08
dDataAte := Mv_Par09
cNdias	 := Mv_Par10
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Configura impressora (padrao)                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SetDefault(aReturn,cAlias) 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Emite relat╒rio                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cTitulo := STR0001
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cabecalho																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cCabec1 := STR0002+" "+DtoC(dDataDe)+" "+STR0003+" "+DtoC(dDataAte)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Gerando																	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsAguarde({|| RTRBImp(cCodOpe,cLocDe,cLocAte,cEspDe,cEspAte,cRdaDe,cRdaAte,dDataDe,dDataAte,cNdias) },;
			  		  cTitulo, STR0004, .T.)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё RTRBImp	 Ё Autor Ё Alexander Santos      Ё Data Ё 13.03.06 Ё╠╠
╠╠цдддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime detalhe do relatorio...                            Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function RTRBImp(cCodOpe,cLocDe,cLocAte,cEspDe,cEspAte,cRdaDe,cRdaAte,dDataDe,dDataAte,cNdias)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis...                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL cSQL
LOCAL cCodInt
LOCAL cCodLoc
LOCAL cCodEsp
LOCAL cNomEsp
LOCAL cEspAnt
LOCAL cCodRda
LOCAL dDispon
LOCAL cNomLoc
LOCAL cCrm
LOCAL cNomRda
LOCAL lFirst
LOCAL nAtT        
LOCAL aRet      := {.F.,''}
LOCAL cDiaAte 	:= ""
LOCAL cQtdHoras := "00:00" 
LOCAL nQtdDias 	:= 0                                                                        
LOCAL nOrdem    := aReturn[8]
Local cDiaAnt   := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe mensagem...                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsProcTxt(STR0005)                                                                           
ProcessMessage()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Faz filtro no arquivo...                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды                                                    
cSQL := " SELECT DISTINCT 	BB7.BB7_CODINT,BB7.BB7_CODIGO,BB7.BB7_CODESP,BB7.BB7_HORENT,BB7.BB7_HORSAI,BB7.BB7_DIA,BB7.BB7_DIAMES, "
cSQL += " 		 			BB7.BB7_MES,BB7.BB7_ANO,BB7.BB7_CODLOC, "
cSQL += " 		 			BB8.BB8_LOCAL,BB8.BB8_DESLOC,BB8.BB8_TMPCON, "  
cSQL += " 		 			BAQ.BAQ_DESCRI, "                
cSQL += " 		 			BAU.BAU_NOME,BAU.BAU_SIGLCR,BAU.BAU_CONREG,BAU.BAU_ESTCR "
cSQL += "  FROM "+RetSQLName("BB7")+" BB7, "+RetSQLName("BB8")+" BB8, "+RetSQLName("BAQ")+" BAQ, "+RetSQLName("BAU")+" BAU "
cSQL += " WHERE BB7.BB7_FILIAL = '"+xFilial("BB7")+"' " 
cSQL += "   AND BB7.BB7_CODINT = '"+cCodOpe+"' " 
cSQL += " 	AND BB7.BB7_CODESP BETWEEN '"+cEspDe+"' AND '"+cEspAte+"' "
cSQL += " 	AND BB7.BB7_CODIGO BETWEEN '"+cRdaDe+"' AND '"+cRdaAte+"' " 
cSQL += " 	AND BB7.BB7_ANO+BB7.BB7_MES+BB7.BB7_DIAMES  BETWEEN '"+ DtoS(dDataDe) +"' AND '"+ DtoS(dDataAte) +"' "
cSql += "   AND (BB7_HORENT <> '  :  ' AND BB7_HORENT <> ' ' AND BB7_HORSAI <> '  :  ' AND BB7_HORSAI <> ' ' OR "    
cSql += "  		 BB7_PLTINI <> '  :  ' AND BB7_PLTINI <> ' ' AND BB7_PLTFIN <> '  :  ' AND BB7_PLTFIN <> ' ') "
cSQL += " 	AND BB7.D_E_L_E_T_ = ' ' "

cSQL += " 	AND BB8.BB8_FILIAL = BB7.BB7_FILIAL " 
cSQL += " 	AND BB8.BB8_CODINT = BB7.BB7_CODINT "
cSQL += " 	AND BB8.BB8_CODIGO = BB7.BB7_CODIGO "
cSQL += " 	AND BB8.BB8_CODLOC = BB7.BB7_CODLOC "
cSQL += " 	AND BB8.BB8_LOCAL  BETWEEN '"+cLocDe+"' AND  '"+cLocAte+"' "  
cSQL += " 	AND BB8.D_E_L_E_T_ = ' ' "

cSQL += " 	AND BAQ.BAQ_FILIAL = BB7.BB7_FILIAL " 
cSQL += " 	AND BAQ.BAQ_CODINT = BB7.BB7_CODINT "
cSQL += " 	AND BAQ.BAQ_CODESP = BB7.BB7_CODESP "
cSQL += " 	AND BAQ.D_E_L_E_T_ = ' ' "

cSQL += " 	AND BAU.BAU_FILIAL = BB7.BB7_FILIAL " 
cSQL += " 	AND BAU.BAU_CODIGO = BB7.BB7_CODIGO "
cSQL += " 	AND BAU.D_E_L_E_T_ = ' ' "
Do Case       
    Case nOrdem ==1
		cSQL += " ORDER BY BB8.BB8_DESLOC,BAQ.BAQ_DESCRI,BAU.BAU_NOME,BB7.BB7_DIA,BB7.BB7_MES,BB7.BB7_ANO "
	Case nOrdem ==2	
		cSQL += " ORDER BY BAQ.BAQ_DESCRI,BAU.BAU_NOME,BB8.BB8_DESLOC,BB7.BB7_DIA,BB7.BB7_MES,BB7.BB7_ANO "
	Case nOrdem ==3
		cSQL += " ORDER BY BAU.BAU_NOME,BB8.BB8_DESLOC,BB7.BB7_DIA,BB7.BB7_MES,BB7.BB7_ANO "
EndCase		
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSQuery(cSQL,"TRB")   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Checa se tem registro													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If TRB->( Eof() )
   MsgInfo(STR0007)
   TRB->(DbCloseArea())
   Return
EndIf                              
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Primeiro																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
TRB->( DbGotop() )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza variaveis													     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cCodInt   := TRB->BB7_CODINT     
cCodLoc   := TRB->BB8_LOCAL                   
cCodEsp   := TRB->BB7_CODESP 
cCodRda   := TRB->BB7_CODIGO               
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ordens																	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BB7->( DbSetOrder(4) ) //BB7_CODIGO+BB7_ANO+BB7_MES+BB7_CODLOC+BB7_CODESP+BB7_DIA
BBD->( DbSetOrder(1) ) //BBD_FILIAL + BBD_CODIGO + BBD_CODINT + BBD_CODLOC + DTOS(BBD_DATA) + BBD_HORA
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicio da impressao dos detalhes...                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While !TRB->( Eof() )
 	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Exibe mensagem...                                                  Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      MsProcTXT(STR0006)
      ProcessMessage()
	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  //Ё Imprime cabecalho...                                                     Ё
	  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If nLi > nQtdLin .Or. nLi == 1
         RTRBCabec(1)
      Endif          
	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  //Ё Para pegar somente o primeiro											   Ё
	  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      lFirst := .T.
	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  //Ё While Rda X Especialidade X Local										   Ё
	  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      While !TRB->( Eof() ) .And. cCodRda == TRB->BB7_CODIGO .And. cCodEsp == TRB->BB7_CODESP .And. cCodLoc == TRB->BB8_LOCAL 
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Primeira agenda no periodo												Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
           If lFirst
		      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		      //Ё Checa agendamento x Horarios ( se tem algum horario disponivel		   Ё
		      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		      aRet 	   := ChkHor(dDataDe,dDataAte)
		      lFirst   := aRet[1]
              dDispon  := aRet[2]
	   		  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		      //Ё Nome do Prestador e Crm												   Ё
		      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	          cNomRda := TRB->BAU_NOME
	          cCrm	  := TRB->(AllTrim(BAU_SIGLCR)+"-"+BAU_CONREG+"-"+AllTrim(BAU_ESTCR))
	          cCrm    := AllTrim(cCrm)+Space( 17-Len(AllTrim(cCrm) ) )
		   	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		      //Ё Especialidade															   Ё
		      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	          cNomEsp := TRB->BAQ_DESCRI
		   	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		      //Ё Nome da Localidade													   Ё
		      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	          cNomLoc := TRB->BB8_DESLOC
           EndIf
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Monta dias de Atendimento												Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   If (nAtT := At(TRB->BB7_DIA,cDiaAte) ) == 0
	      	  cDiaAte += TRB->BB7_DIA
	        	   
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Quantidade de Horas														Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	      	   If Empty(cDiaAnt) .Or. cDiaAnt <> TRB->(BB7_ANO+BB7_MES+BB7_DIAMES+BB7_CODESP)      	      
	      	   	 cQtdHoras := PlsHorSoma(cQtdHoras,SubStr(ELAPTIME(TRB->BB7_HORENT+':00',TRB->BB7_HORSAI+':00'),1,5))
	      	   EndIf
	      	   cDiaAnt := TRB->(BB7_ANO+BB7_MES+BB7_DIAMES+BB7_CODESP)
      	   EndIf
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Proximo																	Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      TRB->( DbSkip() )
      EndDo
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   	  //Ё Nao achou agenda no periodo									 Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
      If lFirst
	     dDispon  := STR0020 
	  Else
	  	 //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	     //Ё Quantidade de dias													      Ё
	     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
         nQtdDias := Int( dDataBase-CtoD(dDispon) )
      EndIf
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   	  //Ё Imprime														 Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If !empty(cEspAnt) .And. cEspAnt <> cNomEsp
      	nLi++
      EndIf        
      
      @ ++nLi,nColuna	 pSay cCrm					 							+Space(2)+;
					          cNomRda				 							+Space(2)+;
			      	   		  cNomEsp											+Space(2)+;
      	                      cNomLoc				 							+Space(2)+;
              				  dDispon				  							+;
              				  IIF(nQtdDias > val(cNdias)," *",Space(2))		+;
      						  StrZero(Abs(nQtdDias),3)							+Space(2)+;
           					  cQtdHoras					  						+Space(2)+;	
         					  "("+cDiaAte+")a"+Space(8-Len("("+cDiaAte+")a")) 	+Space(2)+;
							  Replicate('_',48)      
      cEspAnt := cNomEsp
	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  //Ё Atualiza variaveis													   Ё
	  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      cCodInt 	:= TRB->BB7_CODINT     
      cCodLoc 	:= TRB->BB8_LOCAL                   
      cCodEsp 	:= TRB->BB7_CODESP 
      cCodRda 	:= TRB->BB7_CODIGO               
      cDiaAte 	:= ""
      cQtdHoras := "00:00"
      nQtdDias 	:= 0 
EndDo
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime rodape do relatorio...                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Roda(0,space(10),cTamanho)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha arquivo...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
TRB->( DbCloseArea() )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Libera															   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If aReturn[5] == 1 
   Set Printer To
   Ourspool(cRel)
End
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim do Relat╒rio                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё ChkHor    Ё Autor Ё Alexander Santos     Ё Data Ё 15.03.06 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Checa agenda disponivel									   Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function ChkHor(dDataDe,dDataAte)      
LOCAL aAux
LOCAL nAux
LOCAL cSQL
LOCAL cHorEnt 
LOCAL cHorSai 
LOCAL cHorInt 
LOCAL dDispon
LOCAL lRet 	 := .T.
LOCAL lAchou := .F.
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Para verificar qual a primeira agenda livre							     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSQL := " SELECT BB7_CODINT,BB7_CODIGO,BB7_CODESP,BB7_CODLOC,BB7_HORENT,BB7_HORSAI,BB7_DIA,BB7_DIAMES,BB7_MES,BB7_ANO, "
cSQL += "  		 BB7_HORENT,BB7_HORSAI,BB7_INTERV,BB7_EXCINI,BB7_EXCFIN,BB7_PLTINI,BB7_PLTFIN "
cSQL += " FROM "+RetSQLName("BB7")+" "                                                                                         
cSQL += " WHERE BB7_CODIGO 	= '"+TRB->BB7_CODIGO+"' " 
cSQL += "   AND BB7_ANO		= '"+TRB->BB7_ANO+"' " 
cSQL += "   AND BB7_MES		= '"+TRB->BB7_MES+"' " 
cSQL += "   AND BB7_CODLOC	= '"+TRB->BB7_CODLOC+"' " 
cSQL += "   AND BB7_CODESP	= '"+TRB->BB7_CODESP+"' " 
cSQL += " 	AND BB7_ANO+BB7_MES+BB7_DIAMES  BETWEEN '"+ DtoS(dDataDe) +"' AND '"+ DtoS(dDataAte) +"' "
cSQL += "   ORDER BY BB7_CODESP,BB7_CODIGO,BB7_DIAMES,BB7_MES,BB7_ANO  "
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSQuery(cSQL,"TRBHOR")   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Primeiro																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
TRBHOR->( DbGotop() )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё While																	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While !TRBHOR->( Eof() )
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Matriz auxiliar															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If cHorEnt <> TRBHOR->BB7_HORENT .Or. cHorSai <> TRBHOR->BB7_HORSAI .Or. cHorInt <> Iif(!Empty(TRBHOR->BB7_INTERV),TRBHOR->BB7_INTERV,TRB->BB8_TMPCON)
	   cHorEnt := TRBHOR->BB7_HORENT 
	   cHorSai := TRBHOR->BB7_HORSAI
	   cHorInt := Iif(!Empty(TRBHOR->BB7_INTERV),TRBHOR->BB7_INTERV,TRB->BB8_TMPCON)
	   aAux    := TRBHOR->( PLSA300HR( cHorEnt,cHorSai,cHorInt,BB7_EXCINI,BB7_EXCFIN,BB7_PLTINI,BB7_PLTFIN ) ) 
	EndIf   
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё For na aux																 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nAux := 1 To Len(aAux)   
		If BBD->( MsSeek( xFilial("BBD")+TRBHOR->( BB7_CODIGO+BB7_CODINT+BB7_CODLOC+BB7_ANO+BB7_MES+BB7_DIAMES )+aAux[nAux]+Space(02) ) )
			While !BBD->( Eof() ) .And. BBD->(BBD_CODIGO+BBD_CODINT+BBD_CODLOC+DTOS(BBD_DATA)+BBD_HORA) == TRBHOR->( BB7_CODIGO+BB7_CODINT+BB7_CODLOC+BB7_ANO+BB7_MES+BB7_DIAMES )+aAux[nAux]
				If BBD->BBD_STATUS $ '7,8' 
					BBD->( DbSkip() )
					If BBD->BBD_HORA <> aAux[nAux]
					   lAchou := .T.
					   Exit
	                EndIf
				Else
					lAchou := .F.
					BBD->( DbSkip() )				
				EndIf        
			EndDo	
		Else 
		  lAchou := .T.
		EndIf	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se o horario esta livre													 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lAchou
           lRet    := .F.    
           dDispon := BB7_DIAMES+'/'+BB7_MES+'/'+BB7_ANO
           Exit
	    EndIf
    Next       
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁSai do While																 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If !lRet
       Exit
    EndIf     
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁProximo																	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    TRBHOR->( DbSkip() ) 
EndDo
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha area																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
TRBHOR->( DbCloseArea() )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return {lRet,dDispon}
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё RTRBCabec Ё Autor Ё Alexander Santos     Ё Data Ё 13.03.06 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime Cabecalho                                          Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function RTRBCabec(nTipo)      
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime cabecalho...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nLi := Cabec(cTitulo,cCabec1,cCabec2,cRel,cTamanho,IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta linha cabecalho													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ ++nLi,1 pSay	STR0008	+Space(14)+;//"C.R.M"
				STR0009	+Space(42-len(STR0009))+;//"Prestador"
			    STR0010	+Space(42-len(STR0010))+;//"Especialidade"
			    STR0011	+Space(35-len(STR0010))+;//"Localidade"
			    STR0012 +Space(03)+;//"Disponibilidade"
			    STR0013	+Space(02)+;//"Dias"
			    STR0014	+Space(01)+;//"H Semanais"
			    STR0015	+Space(01)+;//"D de Atendimento"	
			    STR0016				//"Observacao"	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё --------------															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ ++nLi,0   pSay Replicate('_',220)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Incremento																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nLi++
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPlsHorSomaЁ Autor Ё Alexander Santos      Ё Data Ё 13.03.06 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Soma de horarios											  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё PlsHorSoma()                                               Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function PlsHorSoma(cHor1,cHor2)
LOCAL cHora := Space(05)
LOCAL nMin1 := 0
LOCAL nMin2 := 0
LOCAL nMin  := 0
LOCAL nHor  := 0
nMin1 := (Val(SubStr(cHor1,1,4))*60)+Val(SubStr(cHor1,6,2))
nMin2 := (Val(SubStr(cHor2,1,2))*60)+Val(SubStr(cHor2,4,2))
nHor  := Int((nMin1 + nMin2) / 60)
nMin  := nMin1 + nMin2 - (nHor*60)
cHora := StrZero(nHor,4)+":"+StrZero(nMin,2)
Return cHora
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё CriaSX1  Ё Autor Ё Alexander Santos      Ё Data Ё 13.03.06 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Atualiza perguntas                                         Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё CriaSX1()                                                  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function CriaSX1(cPerg)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Iniciliza variaveis                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL aRegs	:=	{}
//Verifica versao e corrige o pergunte
If PlsGetVersao() >= 8
	If  SX1->(msSeek(cPerg+"01"))
		If Alltrim(SX1->X1_F3) == "B89" 
			   If SX1->(msSeek(cPerg+"10"))	
		           SX1->(RecLock("SX1",.F.))
	    	       SX1->(dbDelete())
	        	   SX1->(msUnLock())
	           Endif
	    Endif
	Endif
Endif
SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(cPerg+"10"))
   SX1->(MsSeek(cPerg))
   Do While ! SX1->(Eof()) .And. SX1->X1_GRUPO == cPerg
       RecLock("SX1", .F.)
       SX1->(DbDelete())
       SX1->(MsUnlock())
       SX1->(DbSkip())
   EndDo
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Insere no Array															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AaDd(aRegs,{cPerg,"01","Operadora Origem	","","","mv_ch1","C",04,0,0	,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B89PLS","B89"),""})
Aadd(aRegs,{cPerg,"02","Localidade De		","","","mv_ch2","C",03,0,0	,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"BGTPLS","BGT"),""})
Aadd(aRegs,{cPerg,"03","Localidade Ate		","","","mv_ch3","C",03,0,0	,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"BGTPLS","BGT"),""})
Aadd(aRegs,{cPerg,"04","Especialidade De	","","","mv_ch4","C",03,0,0	,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B2HPLS","B2H"),""})
Aadd(aRegs,{cPerg,"05","Especialidade Ate	","","","mv_ch5","C",03,0,0	,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B2HPLS","B2H"),""})
Aadd(aRegs,{cPerg,"06","Prestado De			","","","mv_ch6","C",06,0,0	,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"BVLPLS","BVL"),""})
Aadd(aRegs,{cPerg,"07","Prestado Ate		","","","mv_ch7","C",06,0,0	,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"BVLPLS","BVL"),""})
AaDd(aRegs,{cPerg,"08","Data De				","","","mv_ch8","D",08,0,0	,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AaDd(aRegs,{cPerg,"09","Data Ate			","","","mv_ch9","D",08,0,0	,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AaDd(aRegs,{cPerg,"10","N. Dias				","","","mv_cha","C",03,0,0	,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","",""})
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza SX1                                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PlsVldPerg(aRegs)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return