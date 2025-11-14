
#include "PLSR162.CH"
#IFDEF TOP
	#INCLUDE "TOPCONN.CH"
#ENDIF

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSR162 ³ Autor ³ Natie Sugahara         ³ Data ³ 25/06/03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Marcacao de Consultas por operadora                        ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSR162()                                                  ³±±±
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
Function PLSR162()
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Define variaveis padroes para todos os relatorios...                     ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
PRIVATE wnRel         
PRIVATE cNomeProg   := "PLSR162"
PRIVATE nLimite     := 080
PRIVATE nTamanho    := "P"
PRIVATE Titulo		:= oEmToAnsi(STR0001)				//-- Marcacao de  consultas por Operadora 
PRIVATE cDesc1      := oEmToAnsi(STR0001)
PRIVATE cDesc2      := ""
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BBD"
PRIVATE cPerg       := "PLR162"
PRIVATE Li         	:= 0
PRIVATE m_pag       := 1
PRIVATE lCompres    := .F.
PRIVATE lDicion     := .F.
PRIVATE lFiltro     := .T.
PRIVATE lCrystal    := .F.
PRIVATE aReturn     := { oEmToAnsi(STR0002), 1,oEmToAnsi(STR0003) , 1, 1, 1, "",1 }
PRIVATE aOrd		:= { STR0004}														//--
PRIVATE lAbortPrint := .F.
PRIVATE cCabec1     := ""
PRIVATE cCabec2     := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis Utilizadas na funcao IMPR                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCabec
PRIVATE Colunas		:= 80
PRIVATE AT_PRG  	:= "PLSR162"
PRIVATE wCabec0 	:= 0
PRIVATE wCabec1		:=""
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

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Envia controle para a funcao SETPRINT                        ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
wnrel:="Plsr162"					           //Nome Default do relatorio em Disco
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

MsAguarde({|lEnd| R162Imp(@lEnd,wnRel,cAlias)},Titulo)

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ R162Imp  ³ Autor ³ Natie Sugahara        ³ Data ³ 25/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Emite relatorio                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Static Function R162Imp()
Local   cSQL			:= ""
Local   cPictQtd		:= "@E 999"
Local   cPictSeg		:= "@E 999,999"
Local   cOperadora		:= ""
Local   cOperador		:= ""
Local   cCodUnidade		:= ""
Local   cDet			:= ""
Local   cSegs			:= ""
Local   nPos			:= 0
Local   nFaixa			:= 0
Local   nx				:= 0
LOCAL   nY
Local   nTotalOpe		:= 0
Local   nTotGQtd		:= 0
Local   nTotSeg			:= 0 
Local   nOrdem  		:= aReturn[8]
Local   cHoraMax		:= ""
Local   aOperador		:= {}					//-- Array contendo os operadores e total de consultas marcadas por intervalo de horas

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Acessa parametros do relatorio...                                        ³
  ³ Variaveis utilizadas para parametros                                     ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cOpeDe   		:= mv_par01					//-- Codigo da Operadora De
cOpeAte  		:= mv_par02					//-- Codigo da Operadora Ate
cUnidaDe		:= mv_par03					//-- Codigo da Unidade de Atendimento De
cUnidaAte		:= mv_par04					//-- Codigo da Unidade de Atendimento Ate
dDataDe			:= mv_par05  				//-- Periodo De
dDataAte		:= mv_Par06					//-- Periodo Ate
cSinAnal		:= mv_par07					//-- Impressao Modo 1-Sintetico       2-Analitico
                                            //--                [ somente Total]  [Por Hora/dia + Total]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz filtro no arquivo...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP
	cSQL := "SELECT * FROM "+BBD->(RetSQLName("BBD"))+" WHERE "
	cSQL += "BBD_FILIAL = '"+xFilial("BBD")+"' "
	cSQL += "AND D_E_L_E_T_ = ' '  AND "
	cSQL += "BBD_CODINT >= '" + cOpeDe        +"' AND BBD_CODINT <= '"+ cOpeAte        +"' AND "
	cSQL += "BBD_CODLOC >= '" + cUnidaDe      +"' AND BBD_CODLOC <= '"+ cUnidaAte      +"' AND "
	cSQL += "BBD_DATA   >= '" + DTOS(dDataDe) +"' AND BBD_DATA   <= '"+ DTOS(dDataAte) +"' "
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Se houver filtro executa parse para converter expressoes adv para SQL    ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If ! Empty(aReturn[7])
		cSQL += " and " + PLSParSQL(aReturn[7])
	Endif   
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Define order by de acordo com a ordem...                                 ³
      ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ */
	cSQL += " ORDER BY BBD_FILIAL + BBD_CODINT + BBD_CODLOC + BBD_USUOPE + BBD_HORA"
	cSQL := PLSAvaSQL(cSQL)
	TCQUERY cSQL NEW ALIAS "BBDTrb"
#ENDIF

BBDTrb->(dbgoTop())
Li 		:= 0
While  !( BBDTrb->(Eof()) )
	
	Impr("","C",,,03,.T.,.T.)
	Impr( oEmToAnsi(STR0005)+ BBDTrb->BBD_CODINT + space(1)+ fDesc("BA0", BBDTrb->BBD_CODINT,"BA0_NOMINT" ) ,"C",,,03,.T.)		//-- Operadora
	Impr( oEmToAnsi(STR0007)+ dtoc(dDataDe) + " a " + dtoc(dDataAte)  ,"C",,,03,.T.)												//-- Periodo
	cOperadora	:= 	BBDTrb->BBD_CODINT
	While !BBD->(Eof()) .and. BBDTrb->BBD_CODINT = cOperadora
		cOperadora	:= 	BBDTrb->BBD_CODINT
		cCodUnidade	:=  BBDTrb->BBD_CODLOC
		Impr( oEmToAnsi(STR0006) + cCodUnidade+ SPACE(1)+ fDesc("BD1",cOperadora +cCodUnidade , "BD1_DESLOC" ) ,"C",,,03,.T.)					//-- Unidade de Atendimento
		While !BBDTrb->(Eof()) .and. BBDTrb->BBD_CODINT + BBDTrb->BBD_CODLOC = cOperadora + cCodUnidade
	      /*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 		    ³ Exibe mensagem...                                                  ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			MsProcTXT("Imprimindo Operadora " + Transform(cOperadora ,"@R #.###")+ " Unidade " + cCodUnidade  +"..." )
			nFaixa	:= fDetFaixa()
			If nFaixa <= 0 
				BBDTrb->(dbSkip())
				Loop
			Endif
			nPos	:= Ascan(aOperador,{|x| x[1] == BBDTrb->BBD_USUOPE } )
			If nPos > 0
				aOperador[nPos,nFaixa+3]	:= aOperador[nPos,nFaixa+3] + 1
				aOperador[nPos ,3]		 	:= fHoraMax(aOperador[nPos,3]) 
				aOperador[nPos,16]			:= aOperador[nPos,16] + fSomaSegs()					//-- Tempo de duracao da marcacao
			Else
				aadd(aOperador,{BBDTrb->BBD_USUOPE,BBDTrb->BBD_INIATE,BBDTrb->BBD_FIMATE,0,0,0,0,0,0,0,0,0,0,0,0,0 })
				aOperador[Len(aOperador),nFaixa+3]	:= aOperador[Len(aOperador),nFaixa+3] + 1
				aOperador[Len(aOperador),16]		:= aOperador[Len(aOperador),16] + fSomaSegs()
			Endif                       
			BBDTrb->(dbSkip())
		Enddo
		If cSinAnal	= 2										//-- Modo Analitico
			Impr("","C")
			Impr(__PrtThinLine() ,"C")		
			Impr( STR0008, "C",,,03,.T.)			   		//-- Cabecalho Detalhe 
			Impr(__PrtThinLine() ,"C")
			For nx:= 1 to Len(aOperador)
				cDet	:= aOperador[nx,01] +space(2)									//-- Operador
				cDet	+= Transform(aOperador[nx,04],cPictQtd )+ Space(1)				//-- 1o Intervalo 
				cDet	+= Transform(aOperador[nx,05],cPictQtd )+ Space(1)
				cDet	+= Transform(aOperador[nx,06],cPictQtd )+ Space(1)
				cDet	+= Transform(aOperador[nx,07],cPictQtd )+ Space(1)
				cDet	+= Transform(aOperador[nx,08],cPictQtd )+ Space(1)
				cDet	+= Transform(aOperador[nx,09],cPictQtd )+ Space(1)
				cDet	+= Transform(aOperador[nx,10],cPictQtd )+ Space(1)
				cDet	+= Transform(aOperador[nx,11],cPictQtd )+ Space(1)
				cDet	+= Transform(aOperador[nx,12],cPictQtd )+ Space(1)
				cDet	+= Transform(aOperador[nx,13],cPictQtd )+ Space(1)
				cDet	+= Transform(aOperador[nx,14],cPictQtd )+ Space(1)
				cDet	+= Transform(aOperador[nx,15],cPictQtd )+ Space(1)
				Impr(cDet , "C",,,03,.T.)
			Next nx
			fTotaliza(aOperador)
			Impr("","C")
		Endif
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  ³ Tempo Medio de Marcacao                                            ³
		  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		//-- "Operador              Qtde     Segs    Media         Inicio      Termino"
		//--  XXXXXXXXXXXXXXXXXXXX   999   999.999  999.999       99:99:99     99:99:99
		Impr("","C")
		Impr(oemtoAnsi(STR0013)  + dtoc(dDataDe) + " a " +dtoc(dDataAte)  ,"C",,,03,.T.)		   //-- Tempo Medio das Marcacoes entre :
		Impr(__PrtThinLine() ,"C")
		Impr(oemtoAnsi(STR0009) ,"C",,,03,.T.)
		Impr(__PrtThinLine() ,"C")
		For nX:= 1 to Len(aOperador)
			For nY:= 4 to 15
				nTotalOpe+= aOperador[nX,nY]
			Next
			nTotGQtd+= nTotalOpe
			nTotSeg	+= aOperador[nx,16]
			cDet	:= aOperador[nX,1] +space(3) 
			cDet	+= Transform(nTotalOpe,cPictQtd)+ space(3) 
			cDet	+= Transform( aOperador[nx,16],cPictSeg) + space(2)+ Transform((aOperador[nx,16] / nTotalOpe ) ,cPictSeg) +space(7)
			cDet	+= aOperador[nx,2] + space(5) + aOperador[nx,3]
			Impr(cDet ,"C",,,03,.T.)
			nTotalOpe	:= 0
		Next nx
		Impr(__PrtThinLine() ,"C")
		cDet	:= oEmToAnsi(STR0011) + space(2) + Transform(nTotGQtd,cPictQtd) + space(3)		//-- Total por operador
		cDet	+= Transform( nTotSeg, cPictSeg )+ space(2)									//-- total de Segs
		cDet	+= Transform( ( nTotSeg/nTotGQtd ), cPictSeg )
		Impr(cDet  ,"C",,,03,.T.)
		Impr("","P")
		aOperador	:= {}
		nTotGQtd	:= 0
		nTotSeg		:= 0
	Enddo
EndDo
Impr("","F")

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Fecha arquivo...                                                   ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
BBDTrb->(DbCloseArea())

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
±±ºPrograma  ³fDetFaixa ºAutor  ³Microsiga           º Data ³  08/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Determina qual a faixa corresponde a hora marcada           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function fDetFaixa()
Local nFaixa := 0
Local cHoraIni	:= cHorafim  := ""
Local aFaixa := {"07:00","08:00","09:00","10:00","11:00","12:00","13:00","14:00","15:00","16:00","17:00","18:00","19:00"}
local nx
/*
aFaixa := 1- 07:00 07:59
          2- 08:00 08:59
          3- 09:00 09:59
          4- 10:00 10:59
          5- 11:00 11:59                    
          6- 12:00 12:59
          7- 13:00 13:59
          8- 14:00 14:59          
          9- 15:00 15:59          
         10- 16:00 16:59          
         11- 17:00 17:59
         12- 18:00 18:59*/

For nx:= 1 to len(aFaixa)
	cHoraIni	:= aFaixa[nx]
	cHoraFim	:= If( nx = Len(aFaixa), aFaixa[nx], aFaixa[nx+1] )
	If BBDTrb->BBD_HORA >= cHoraIni .and. BBDTrb->BBD_HORA < cHoraFim
		nFaixa := nX
	Endif
Next 
Return(nFaixa)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fTotaliza ºAutor  ³Microsiga           º Data ³  08/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime  Totais de consultas marcadas                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fTotaliza(aOperador)
Local cDet			:= ""
Local cPictQtd		:= "@E 999"
Local nHor01:=nHor02:= nHor03:=nHor04:=nHor05:=nHor06:=nHor07:=nHor08:=nHor09:=nHor10:=nHor11:=nHor12:=0

	Aeval(aOperador,{|x| nHor01+= x[04]})
	Aeval(aOperador,{|x| nHor02+= x[05]})
	Aeval(aOperador,{|x| nHor03+= x[06]})
	Aeval(aOperador,{|x| nHor04+= x[07]})
	Aeval(aOperador,{|x| nHor05+= x[08]})
	Aeval(aOperador,{|x| nHor06+= x[09]})
	Aeval(aOperador,{|x| nHor07+= x[10]})
	Aeval(aOperador,{|x| nHor08+= x[11]})
	Aeval(aOperador,{|x| nHor09+= x[12]}) 
	Aeval(aOperador,{|x| nHor10+= x[13]})
	Aeval(aOperador,{|x| nHor11+= x[14]})
	Aeval(aOperador,{|x| nHor12+= x[15]})

	cDet	:= Transform(nHor01,cPictQtd) + space(1) + Transform(nHor02,cPictQtd) + space(1) + Transform(nHor03,cPictQtd) + space(1)+Transform(nHor04,cPictQtd) +space(1)
	cDet	+= Transform(nHor05,cPictQtd) + space(1) + Transform(nHor06,cPictQtd) + space(1) + Transform(nHor07,cPictQtd) + space(1)+Transform(nHor08,cPictQtd) +space(1)
	cDet	+= Transform(nHor09,cPictQtd) + space(1) + Transform(nHor10,cPictQtd) + space(1) + Transform(nHor11,cPictQtd) + space(1)+Transform(nHor12,cPictQtd) 
	Impr(__PrtThinLine(),"C",,,03,.T.)
	Impr(oEmToAnsi(STR0011),"C",,,03,.F.)
	Impr(cDet              ,"C",,,25,.F.)

Return



Static Function fHoraMax(Hora) 
Local HoraMax

HoraMax				 	    := Max( val(   substr(Hora,1,2) + substr(Hora,4,2)+ substr(Hora,7,2)  )  , val( substr(bbdtrb->bbd_FIMATE ,1,2) + substr(bbdtrb->bbd_FIMATE,4,2)  + substr(bbdtrb->bbd_FIMATE,7,2) ) )
HoraMax						:= Alltrim(str(HoraMax))
HoraMax						:= substr(Horamax,1,2)+ ":" + substr(Horamax,3,2)+  ":" + substr(Horamax,5,2)

Return HoraMax

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fSomaSegs    ºAutor  ³Microsiga           º Data ³  07/08/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Calcula Qtde de Tempo gasto para atendimento                  º±±
±±º          ³ ( em Segundos )                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fSomaSegs()
LOCAL nHrToSeg 	:= 0
LOCAL nMinToSEg   	:= 0
LOCAL nSegs			:= 0
LOCAL nHrToSeg1		:= 0
LOCAL nMinToSeg1  	:= 0
LOCAL nSegs1		:= 0
Local nSegundos		:= 0


nHrToSeg := ( Val(SubStr(BBDTrb->BBD_INIATE,1,2) ) *60 )  * 60 
nMinToSeg	:= ( Val(SubStr(BBDTrb->BBD_INIATE,4,2)) * 60 )
nSegs		:= 	Val(SubStr(BBDTrb->BBD_INIATE,7,2) ) 
nSegs		:= nHrToSeg + nMinToSeg + nSegs

nHrToSeg1	 := ( Val(SubStr(BBDTrb->BBD_FIMATE,1,2) ) *60 )  * 60
nMinToSeg1	:= ( Val(SubStr(BBDTrb->BBD_FIMATE,4,2)) * 60 )
nSegs1		:= 	Val(SubStr(BBDTrb->BBD_FIMATE,7,2) ) 
nSegs1		:= nHrToSeg1 + nMinToSeg1 + nSegs1

nSegundos := (nSegs1 - nSegs)


Return(nSegundos)
