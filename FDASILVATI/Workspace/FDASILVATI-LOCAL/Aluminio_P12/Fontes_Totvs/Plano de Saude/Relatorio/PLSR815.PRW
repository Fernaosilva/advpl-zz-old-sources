
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PLSR815.CH"
#IFDEF TOP
	#INCLUDE "TOPCONN.CH"
#ENDIF

#DEFINE N_SEMANA		 01
#DEFINE N_EFETUADA		 02	
#DEFINE N_ATESTADO      03
#DEFINE N_AGENDADA      04
#DEFINE N_CARGAHORARIA  05
#DEFINE N_ENCAMINHA     06
#DEFINE N_RETORNO       07
#DEFINE N_CANCELADA     08
#DEFINE N_FALTA         09

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑฑ
ฑฑณFuncao    ณ PLSR815 ณ Autor ณ Natie Sugahara         ณ Data ณ 12/07/03 ณฑฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑฑ
ฑฑณDescricao ณ Fechamento consultas                                       ณฑฑฑ
ฑฑณ          ณ                                                            ณฑฑฑ
ฑฑณ          ณ                                                            ณฑฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑฑ
ฑฑณSintaxe   ณ PLSR815()                                                  ณฑฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑฑ
ฑฑณ Uso      ณ Advanced Protheus                                          ณฑฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑฑ
ฑฑณ Alteracoes desde sua construcao inicial                               ณฑฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑฑ
ฑฑณ Data     ณ BOPS ณ Programador ณ Breve Descricao                       ณฑฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑฑ
ฑฑณ          |      |             |                                       ณฑฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/                                
Function PLSR815()
/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Define variaveis padroes para todos os relatorios...                     ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
PRIVATE wnRel
PRIVATE cNomeProg   := "PLSR815"
PRIVATE nLimite     := 220
PRIVATE nTamanho    := "G"
PRIVATE Titulo		:= oEmToAnsi(STR0001)				//-- Encaminhamentos Internos
PRIVATE cDesc1      := oEmToAnsi(STR0001)
PRIVATE cDesc2      := ""
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BBD"
PRIVATE cPerg       := "PLR815"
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

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis Utilizadas na funcao IMPR                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
PRIVATE cCabec
PRIVATE Colunas		:= 220
PRIVATE AT_PRG  	:= "PLSR815"
PRIVATE wCabec0 	:= 2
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

/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Envia controle para a funcao SETPRINT                        ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
wnrel:="Plsr815"					           //Nome Default do relatorio em Disco
wnrel:=SetPrint(cAlias,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,nTamanho)

/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  | Verifica se foi cancelada a operacao                                     ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
If nLastKey  == 27
	Return
Endif
/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Configura impressora                                                     ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
SetDefault(aReturn,cAlias)
If nLastKey = 27
	Return
Endif 

MsAguarde({|lEnd| R815Imp(@lEnd,wnRel,cAlias)},Titulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma   ณ R815Imp  ณ Autor ณ Natie Sugahara        ณ Data ณ 12/07/03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao  ณ Emite relatorio                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Static Function R815Imp()
Local   cSQL			:= ""
Local   cDEt			:= ""
Local   cCodInt			:= ""
Local   cCodLoc			:= ""
Local   cCodPAc			:= ""
Local   cCodEmp			:= ""
Local   cCodEspec		:= ""
Local   cCodMedico		:= ""
Local   cNomeMed	 	:= ""
Local   cChave			:= ""
Local   dDataAux		:= ctod("/ /")	
Local   dDataFim		:= ctod("/ /")
Local   dDataIni		:= ctod("/ /")

Local   cQualSemana		:= ""
Local   nOrdem  		:= aReturn[8]
Local   aData      		:= {}

//-- Totalizadores
Local 	nConsEfetuada	:= 0
Local  	nConsAgendada	:= 0
Local   nConsCancel		:= 0
Local   nConsFalta		:= 0
Local   nConsRetorno	:= 0
Local   nCargaHor		:= 0
Local   nQtdeAtesta		:= 0
Local   nTotEncaminha	:= 0


Private cAnoMesIni		:= ""
Private aTotalUnidade	:= {}
Private aTotalEmpresa	:= {}
Private aTotalOperado	:= {}
Private aSemana			:= {}

/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Acessa parametros do relatorio...                                        ณ
  ณ Variaveis utilizadas para parametros                                     ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
cOpeDe   	:= mv_par01					//-- Codigo da Operadora De
cOpeAte  	:= mv_par02					//-- Codigo da Operadora Ate
cUnidaDe	:= mv_par03					//-- Codigo da Unidade de Atendimento De
cUnidaAte	:= mv_par04					//-- Codigo da Unidade de Atendimento Ate
cEmpreDe	:= mv_par05					//-- Empresa De
cEmpreAte	:= mv_par06					//-- Empresa Ate
cCodEspDe	:= mv_par07					//-- Especialiade De
cCodEspAte	:= mv_par08					//-- Especialiade Ate
cCodMedDe	:= mv_par09					//-- Codigo Medico De
cCodMedAte	:= mv_par10					//-- Codigo Medico Ate
cAnoMesRef	:= mv_par11  				//-- Ano/Mes de Referencia

cAnoMesIni	:= substr(cAnomesRef,1,4) + strZero(   ( val( substr(cAnoMesRef,5,2) )  - 1) , 2  ) 
dDataIni 	:= Ctod( "01/"+substr(cAnoMesIni,5,2) + "/" + substr(cAnoMesIni,1,4),"DD/MM/YY" )
dDataAux	:= Ctod( "01/"+substr(cAnoMesRef,5,2) + "/" + substr(cAnoMesRef,1,4),"DD/MM/YY" )
dDataFim 	:= Ctod( StrZero(F_ULTDIA(dDataAux),2)+ "/" + StrZero(Month(dDataAux),2) +"/" + StrZero(Year(dDataAux),4),"DD/MM/YY" )

/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Cabecalho da Linha de Detalhe                                      ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
WCabec1:= space(3) + oEmToansi(STR0008)+ space(3) + substr(cAnoMesRef ,5,2) + "/" + substr(cAnoMesRef,1,4)
WCabec2:= space(3) + oEmToAnsi(STR0009)


/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Faz filtro no arquivo...                                                 ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
#IFDEF TOP
	cSQL := "SELECT * FROM "+BBD->(RetSQLName("BBD"))+" WHERE "
	cSQL += "BBD_FILIAL = '"+xFilial("BBD")+"' "
	cSQL += "AND D_E_L_E_T_ = ' ' AND "
	cSQL += "BBD_STATUS IN ('1','4','7','8')  AND "
	cSQL += "BBD_CODINT >= '"       + cOpeDe          +"' AND BBD_CODINT <= '"+ cOpeAte       +"' AND "
	cSQL += "BBD_CODLOC >= '"       + cUnidaDe        +"' AND BBD_CODLOC <= '"+ cUnidaAte     +"' AND "
	cSQL += "BBD_CODEMP >= '"       + cEmpreDe        +"' AND BBD_CODEMP <= '"+ cEmpreAte     +"' AND "
	cSQL += "BBD_CODIGO >= '"       + cCodMedDe		  +"' AND BBD_CODIGO <= '"+ cCodMedAte     +"' AND "
	cSQL += "BBD_CODESP >= '"       + cCodEspDe		  +"' AND BBD_CODESP <= '"+ cCodEspAte     +"' AND "
	cSQL += "BBD_DATA   >= '"       + dtos(dDataIni)  +"' AND BBD_DATA   <= '"+ dtos(dDataFim)+"' "

	/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	  ณ Se houver filtro executa parse para converter expressoes adv para SQL    ณ
	  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
	If ! Empty(aReturn[7])
		cSQL += " and " + PLSParSQL( aReturn[7] )
	Endif
	/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	  ณ Define order by de acordo com a ordem...                                 ณ
      ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
	cSQL += " ORDER BY BBD_CODINT + BBD_CODLOC + BBD_CODEMP +  BBD_CODESP + BBD_CODIGO + BBD_DATA "
	cSQL := PLSAvaSQL(cSQL)
	TCQUERY cSQL NEW ALIAS "BBDTrb"
#ENDIF

/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Inicializa Variaveis                                               ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
PLR815Semana()
aTotalUnidade 	:= fMontaData()
aTotalEmpresa	:= fMontaData()
aTotalOperado	:= fMontaData()
aData			:= fMontaData()
Li 				:= 0

/*      10        20        30        40        50        60        70        80        90       100       110       120       130       140       150       160       170       180       190       200       210       220
  34567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
                                   +-------      1a Semana     ------- + -------     2a Semana     -------  + --------    3a Semana      ------- + --------     4a Semana     ------- +  Total Ref."
 "Codigo Medico                    |Efe Atd Age   C.H  Enc Ret Can Fal | Efe Atd Age   C.H  Enc Ret Can Fal | Efe Atd Age   C.H  Enc Ret Can Fal | Efe Atd Age    C.H Enc Ret Can Fal | Efe Atd Age   C.H  Enc Ret Can Fal|"
  999999 xxxxxxxxxxxxxxxxxxxxxxxx  |999 999 999 999,99 999 999 999 999 | 999 999 999 999,99 999 999 999 999 | 999 999 999 999,99 999 999 999 999 | 999 999 999 999,99 999 999 999 999 | 999 999 999 999,99 999 999 999 999|
*/

BBDTrb->(dbgoTop())
While  !( BBDTrb->(Eof()) )

	/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	  ณ Verifica se foi abortada a impressao...                            ณ
	  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
	If Interrupcao(lAbortPrint)
		Exit
	Endif
	cCodInt		:= BBDTrb->BBD_CODINT
	Impr(oEmToAnsi(STR0010)+ cCodInt+ space(1)+ fDesc("BA0", cCodInt,"BA0_NOMINT" ) ,"C",,,01,.T.)  						//-- Operadora
	While  !( BBDTrb->(Eof()) ) .and. BBDTrb->BBD_CODINT  == cCodInt
		cCodInt		:= BBDTrb->BBD_CODINT
		cCodLoc		:= BBDTrb->BBD_CODLOC
		Impr(oEmToAnsi(STR0011) +  cCodLoc  + space(1)+ fDesc("BD1", cCodInt + cCodLoc ,"BD1_DESLOC") , "C",,,01,.T. )  	//-- Unidade
		While  !( BBDTrb->(Eof()) ) .and. BBDTrb->(BBD_CODINT + BBD_CODLOC) == cCodInt + cCodLoc
			cCodInt		:= BBDTrb->BBD_CODINT
			cCodLoc		:= BBDTrb->BBD_CODLOC
			cCodEmp		:= BBDTrb->BBD_CODEMP                                                                                
			If li + 3 >= 58
				li := 0 
			Endif
			Impr("","C")
			Impr(OemToansi(STR0013)+ cCodEmp + SPACE(1) + fDesc("BG9", cCodInt + cCodEmp,  "BG9_DESCRI" ) ,"C",,,03,.T.)
			Impr("","C")
			While  !( BBDTrb->(Eof()) ) .and. BBDTrb->(BBD_CODINT + BBD_CODLOC + BBD_CODEMP) == cCodInt + cCodLoc + cCodEmp
				cCodInt		:= BBDTrb->BBD_CODINT
				cCodLoc		:= BBDTrb->BBD_CODLOC
				cCodEmp		:= BBDTrb->BBD_CODEMP
				cCodEspec	:= BBDTrb->BBD_CODESP
				If li + 3 >= 58
					li := 0
				Endif
				Impr(cCodEspec + space(1) + fDesc("BAQ", cCodInt + cCodEspec ,"BAQ_DESCRI"),"C",,,03,.T.)
				Impr("","C")
				Impr(__PrtThinLine() ,"C")
				While  !( BBDTrb->(Eof()) ) .and. BBDTrb->(BBD_CODINT + BBD_CODLOC + BBD_CODEMP + BBD_CODESP) == cCodInt + cCodLoc + cCodEmp + cCodEspec
					cCodInt		:= BBDTrb->BBD_CODINT
					cCodLoc		:= BBDTrb->BBD_CODLOC
				 	cCodEmp		:= BBDTrb->BBD_CODEMP
					cCodEspec	:= BBDTrb->BBD_CODESP
					cCodMedico	:= BBDTrb->BBD_CODIGO
					cChave		:= cCodInt + cCodLoc + cCodEmp + cCodEspec + cCodMedico            
					cNomeMed	:= substr(fDesc("BAU", cCodMedico, "BAU_NOME"),1,25)
	
			    	/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				 	  ณ Exibe mensagem...                                                  ณ
					  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
					MsProcTXT("Imprimindo " +  cCodMedico + "-" +substr( cNomeMed,15) + "..." )
	
					/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					  ณ Encaminhamentos                                                    ณ
					  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
					PLR815ENCAMI(aData, cCodMedico ,cCodInt , cCodLoc , cCodEmp , cCodEspec)
					/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					  ณ Atestados Emitidos                                                 ณ
					  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
					nQtdeAtesta		:= PLR815ATESTA()							//-- Qtde de Atestados Emitidos
				
					While  !( BBDTrb->(Eof()) ) .and. BBDTrb->(BBD_CODINT + BBD_CODLOC +  BBD_CODEMP + BBD_CODESP+ BBD_CODIGO ) ==  cChave
					
					
						/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						  ณ Acumula Valores                                                    ณ
						  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
						nCargaHor := PLR815CHOR()								//-- Carga horaria das consultas efetuadas
						/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						  ณ Retorno de Consulta                                                ณ
						  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
						nConsRetorno:= PLR815RETOR()
						
						If BBDTrb->BBD_STATUS  $ "1/4/6/7/8"					//-- Consultas Agendadas ( Independente se Atendidas ou nao )
							nConsAgendada ++
						Endif
						
						If BBDTrb->BBD_STATUS  =="4"						//-- Consultas Efetivadas
							nConsEfetuada  ++
						ElseIf BBDTrb->BBD_STATUS  =="7"					//-- Consultas Canceladas
							nConsCancel	++
						ElseIf BBDTrb->BBD_STATUS  =="8"					//-- Consultas Dado Faltas 
							nConsFalta ++
						Endif
						cQualSemana	:= PLR815QualSem( "BBDTrb")
						nPos	:= Ascan(aData,{ |x| x[1] == cQualSemana }  )
						If nPos > 0
							aData[nPos,N_EFETUADA    ]	:= aData[nPos,N_EFETUADA    ] + nConsEfetuada
							aData[nPos,N_ATESTADO    ]	:= aData[nPos,N_ATESTADO    ] + nQtdeAtesta
							aData[nPos,N_AGENDADA    ]	:= aData[nPos,N_AGENDADA    ] + nConsAgendada
							aData[nPos,N_CARGAHORARIA]	:= aData[nPos,N_CARGAHORARIA] + nCargaHor
							aData[nPos,N_RETORNO     ]	:= aData[nPos,N_RETORNO     ] + nConsRetorno
							aData[nPos,N_CANCELADA   ]	:= aData[nPos,N_CANCELADA   ] + nConsCancel
							aData[nPos,N_FALTA       ]	:= aData[nPos,N_FALTA       ] + nConsFalta
						Endif
						/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						  ณ reinicializa Variaveis                                             ณ
						  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/						
						nConsEfetuada	:= 0
						nQtdeAtesta		:= 0
						nConsAgendada  	:= 0
						nConsRetorno	:= 0
						nConsCancel		:= 0
						nConsFalta		:= 0
						nCargaHor		:= 0
						BBDTrb->(dbSkip())
					Enddo
					PLR815IMPR("1",aData, cCodMedico , cCodEspec )
					PLRTotaliza( aData )
					aData	:= fMontaData()
				Enddo
				Impr(__PrtThinLine()              ,"C",,,03,.T.)
				Impr("","C")
			Enddo
			PLR815IMPR("2")
			Impr(__PrtThinLine() ,"C")
			aTotalEmpresa := fMontaData()
		Enddo
		PLR815IMPR("3")
		Impr(__PrtThinLine() ,"C")
		Impr("","C")
		aTotalUnidade := fMontaData()
	Enddo
	PLR815IMPR("4")
	Impr(__PrtThinLine() ,"C")
	aTotalOperado	:= fMontaData()
Enddo
	
Impr("","P")
m_pag := 0
Impr("","F")

/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Fecha arquivo...                                                   ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ-|*/
BBDTrb->(DbCloseArea())

/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Libera impressao                                                         ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
If  aReturn[5] == 1
	Set Printer To
	Ourspool(wnRel)
EndIf
/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Fim do Relatขrio                                                         ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
Return
  
Static Function ConvertData(cData )
Return ( substr(cData,7,2) + "/" + substr( cData,5,2) + "/" + substr(cData,1,4) )
										
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLR815IMPRบAutor  ณMicrosiga           บ Data ณ  07/11/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Impressao da Linha de Detalhe e Totalizadores (colunas )   บฑฑ
ฑฑบ          ณ cTipo  1- Total Por Espec.Medica                           บฑฑ
ฑฑบ          ณ        2- Total Por Empresa                                บฑฑ
ฑฑบ          ณ        3- Total Por Unidade                                บฑฑ
ฑฑบ          ณ        4- Total Por Operadora                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PLR815IMPR(cTipo, aData , cCodMedico, cCodEspec )
Local nX	:= 0
Local cPict	:= "@E 999"
Local nCol  := 36
Local n2:=n3:=n4:=n5:=n6:=n7:=n8:=n9:=0

Default aData		:= If(cTipo == "1",  aData,  if(cTipo=="2", aTotalEmpresa,If(cTipo=="3", aTotalUnidade, aTotalOperado) )   )
Default cCodMedico 	:= ""
Default cCodEspec	:= ""


If cTipo ="1"
	cDet	:=  cCodMedico + SPACE(1) + left(fDesc("BAU", cCodMedico , "BAU_NOME") ,25 )  + SPACE(1) + "|"		//-- Medico Solicitado
	Impr(cDet,"C",,,03,.F.)
Else
	If li + 2 >= 58
		li := 0
	Endif
	Impr(__PrtThinLine()   ,"C",,,03,.T.)
	Impr( "Total " + If(cTipo=="2", "Grupo/Empresa" , If(cTipo ="3"," Unidade " ," Operadora" ) )  + space(1) ,"C",,,03,.F.)
	Impr( "|","C",,,nCol,.F.)
Endif

/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Linha de Detalhe                                                   ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
For nX := 1 to Len(aData)
	cDet := transform(aData[nx,02],cPict)       + space(1)
	cDet += transform(aData[nx,03],cPict)       + space(1)
	cDet += transform(aData[nx,04],cPict)       + space(1)
	cDet += transform(aData[nx,05],"@E 999.99") + space(1)	
	cDet += transform(aData[nx,06],cPict)       + space(1)
	cDet += transform(aData[nx,07],cPict)       + space(1)
	cDet += transform(aData[nx,08],cPict)       + space(1)	
	cDet += transform(aData[nx,09],cPict)       + space(1)
	cDet += "|"
	Impr(cDet,  "C",,, nCol , .F. )
	nCol += 35
Next nX 

/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Acumuladores (Individual e Mensal)                                 ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
  	aEval( aData ,{|x| n2 += x[2] , n3 += x[3] , n4 += x[4], n5 += x[5], n6 += x[6] , n7 += x[7],  n8 += x[8], n9 +=x[9] }   )
	cDet:= transform(n2,cPict) + space(1) +transform(n3,cPict) + space(1) +transform(n4,cPict) + space(1) +transform(n5,"@E 999.99") + space(1) 
	cDet+= transform(n6,cPict) + space(1) +transform(n7,cPict) + space(1) +transform(n8,cPict) + space(1) +transform(n9,cPict)  
	Impr(cDet + "|", "C",,, ncol ,.T.)
Return(nil)
										
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfCalcDifHrบAutor  ณMicrosiga           บ Data ณ  07/11/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function  fCalcDifHr(cHor1,cHor2)
LOCAL nMin1 := 0
LOCAL nMin2 := 0
LOCAL nMin  := 0

nMin1	:= (Val(SubStr(cHor1,1,2))*60)+Val(SubStr(cHor1,4,2))
nMin2 	:= (Val(SubStr(cHor2,1,2))*60)+Val(SubStr(cHor2,4,2))
nMin	:= (nMin2 - nMin1)
Return(nMin)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfMinToHoraบAutor  ณMicrosiga           บ Data ณ  07/11/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAcumula Carga Horaria  medica                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function  fMinToHora( nTime )
Return( nTime / 60 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLR815CHORบAutor  ณMicrosiga           บ Data ณ  07/11/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAcumula Carga Horaria  medica                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static function  PLR815CHOR()

Local nCargaHor := 0
Local cHor1 	:= BBDTrb->BBD_HORENT
Local cHor2		:= BBDTrb->BBD_HORSAI

If cHor1<>""  .or. cHor2<> ""               
	/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	  ณ Carga  Horaria  em  Minutos                                              ณ
	  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
	nCargaHoR	:= 	fCalcDifHr(cHor1,cHor2)
	nHora		:=  fMinToHora( nCargaHor )
Endif

Return(nHora)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLR815ATESTAบAutor  ณMicrosiga           บ Data ณ  07/11/03   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAcumula Carga Horaria  medica                                 บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static function  PLR815ATESTA()
Local nQtdeAtesta	:= 0

Return(nQtdeAtesta)
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLR815RETOR บAutor  ณMicrosiga           บ Data ณ  07/11/03   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna qdt de retorno efetuados pelo usuario em  30dd        บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static function  PLR815RETOR()
Local   cSQL  			:= ""
Local 	dDataInicial  	:= ctod( ConvertData( BBDTrb->BBD_DATA ) ) - 30
Local   cData 			:= BBDTrb->BBD_DATA
Local   nConsulta		:= 0 
Local   aAreaBBDtrb		:= BBDTrb->( GetArea() )

	cSQL := "SELECT BBD_FILIAL , BBD_CODINT , BBD_CODLOC, BBD_CODEMP , BBD_CODESP , BBD_CODIGO, BBD_CODPAC,  Count(*) Consulta "
	cSQL += " FROM "+ BBD->(RetSQLName("BBD")) +" WHERE " 
	cSQL += "BBD_FILIAL = '"+xFilial("BBD")  +"' "
	cSQL += "AND D_E_L_E_T_ = ' '  AND "
	cSQL += "BBD_CODINT >= '" + cOpeDe               +"' AND BBD_CODINT <= '"+ cOpeAte   +"' AND "
	cSQL += "BBD_CODLOC >= '" + cUnidaDe             +"' AND BBD_CODLOC <= '"+ cUnidaAte +"' AND "
	cSQL += "BBD_CODESP	=  '" + BBDTrb->BBD_CODESP   +"' AND "
	cSQL += "BBD_CODIGO =  '" + BBDTrb->BBD_CODIGO   +"' AND "
	cSQL += "BBD_CODPAC =  '" + BBDTrb->BBD_CODPAC   +"' AND "
	cSQL += "BBD_DATA   >= '" + dtos( dDataInicial ) +"' AND BBD_DATA   < '" + cData     +"' "
	/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	  ณ Se houver filtro executa parse para converter expressoes adv para SQL    ณ
	  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
	If ! Empty(aReturn[7])
		cSQL += " and " + PLSParSQL( aReturn[7] )
	Endif
	cSQL  += "GROUP BY	 BBD_FILIAL ,  BBD_CODINT , BBD_CODLOC, BBD_CODEMP , BBD_CODESP , BBD_CODIGO, BBD_CODPAC "
	cSQL := PLSAvaSQL(cSQL)
	PLSQuery(cSQL,"BBDAux")
	
nConsulta 	:= BBDAux->Consulta	
BBDAux->(dbCloseArea()) 

RestArea(aAreaBBDTrb)

Return(nConsulta)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLR815SemanaบAutor  ณMicrosiga           บ Data ณ  07/11/03   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta as semanas do mes                                       บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static function  PLR815Semana()
Local nSeq			:= 1
Local dDtInicial 	:= ctod("//")
Local dDtFinal   	:= ctod("//")
Local dDataIni 		:= Ctod( "01/"+substr(cAnoMesRef,5,2) + "/" + substr(cAnoMesRef,1,4),"DD/MM/YY" )
Local dDataFim 		:= Ctod(strZero(F_ULTDIA(dDataIni),2 )+ "/" + StrZero(Month(dDataIni),2) +"/" + StrZero(Year(dDataIni),4),"DD/MM/YY" )

dDtInicial 	:= dDataIni

While dDtInicial <= dDataFim
	dDtFinal	:= dDtInicial + 6
	dDtFinal 	:= If(dDtFinal > dDataFim, dDataFim , dDtFinal )
	aadd(aSemana,{ strZero(nSeq,2) , dDtInicial ,  dDtFinal }  )
	dDtInicial 	:= dDtFinal + 1
	nSeq		+= 1
Enddo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLR815ENCAMIบAutor  ณMicrosiga           บ Data ณ  07/11/03   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta as semanas do mes                                       บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function  PLR815ENCAMI(aData, cCodMedico ,cCodInt , cCodLoc , cCodEmp , cCodEspec)
					
Local cSQL		:= 0
Local cQualSem	:= 0
Local nEncaminha:= 0
Local nPos 		:= 0
Local dDataAux	:= Ctod( "01/"+substr(cAnoMesRef,5,2) + "/" + substr(cAnoMesRef,1,4),"DD/MM/YY" )
Local dDataFim 	:= Ctod( StrZero(F_ULTDIA(dDataAux),2)+ "/" + StrZero(Month(dDataAux),2) +"/" + StrZero(Year(dDataAux),4),"DD/MM/YY" )
Local aAreaBBDtrb:= BBDTrb->( GetArea() )

cSQL := "SELECT  BBD_FILIAL , BBD_CODINT , BBD_CODLOC, BBD_CODEMP , BBD_CODESP , BBD_CODSOL, BBD_DATA "
cSQL += "FROM "+BBD->(RetSQLName("BBD")) +" WHERE "
cSQL += "BBD_FILIAL = '"+xFilial("BBD")+"' "
cSQL += "AND D_E_L_E_T_ = ' '  AND "
cSQL += "BBD_CODINT = '"  + cCodInt       +"' AND "
cSQL += "BBD_CODLOC = '"  + cCodLoc       +"' AND "
cSQL += "BBD_CODEMP = '"  + cCodEmp       +"' AND "
cSQL += "BBD_CODESP = '"  + cCodEspec     +"' AND "
cSQL += "BBD_CODSOL =  '" + cCodMedico    +"' AND "
cSQL += "BBD_DATA   >= '" + dtos(dDataAux)+"' AND BBD_DATA   <= '"+ dtos(dDataFim)  +"' "


/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Se houver filtro executa parse para converter expressoes adv para SQL    ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
If ! Empty(aReturn[7])
	cSQL += " and " + PLSParSQL( aReturn[7] )
Endif
cSQL  += "GROUP BY	 BBD_FILIAL , BBD_CODINT , BBD_CODLOC, BBD_CODEMP , BBD_CODESP , BBD_CODSOL, BBD_DATA "
cSQL := PLSAvaSQL(cSQL)
PLSQuery(cSQL,"BBDAux2")

BBDAux2->( dbGoTop() )
While !BBDAux2->( eof() )
	cQualSem   	:= PLR815QualSem( "BBDAux2" )
	nPos		:= Ascan(aData,{ |x| x[1] == cQualSem }  )
	If nPos > 0
		aData[nPos,N_ENCAMINHA   ]	:= aData[nPos,N_ENCAMINHA   ] + 1
	Endif   
	BBDAux2->(  dbSkip() ) 
Enddo

BBDAux2->(dbCloseArea()) 
RestArea(aAreaBBDTrb)

Return

/*                                       
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLR815QualSemบAutor ณMicrosiga           บ Data ณ  07/11/03   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna qual em  qual semana esta o movimento                 บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static function  PLR815QualSem( cAlias )
Local cQualSemana	:= ""
Local nPos 			:= 0

nPos := ascan(aSemana, { |x| (cAlias)->BBD_DATA  >= dtos( x[2] ).and. (cAlias)->BBD_DATA  <= dtos(x[3]) } )

If nPos > 0 
	cQualSemana	:= aSemana[nPos,1]
Endif
Return(cQualSemana)

/*                                       
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfMontaData  บAutor ณMicrosiga           บ Data ณ  07/11/03    บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta array aData                                             บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function  fMontaData()
Local aData	:= {}
Local nX
For nX := 1 To 4
	aadd(aData,{StrZero(nX,2) ,0,0,0,0,0,0,0,0 } )
Next nX

Return(aData)


/*                                       
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLRTotaliza บAutor ณMicrosiga           บ Data ณ  07/11/03    บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTotaliza    p/ Unidade                                        บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static function PLRTotaliza( aData )
Local nPos 	:= 0
Local nX	:= 0

For nX := 1 to Len(aData)
	
	nPos	:= Ascan(aTotalUnidade,{ |x| x[1] == aData[nX,1] }  )
	If nPos > 0
		//-- Total Unidade 
		aTotalUnidade[nPos,N_EFETUADA    ]	:= aTotalUnidade[nPos,N_EFETUADA    ] + aData[nX,N_EFETUADA    ]
	 	aTotalUnidade[nPos,N_ATESTADO    ]	:= aTotalUnidade[nPos,N_ATESTADO    ] + aData[nX,N_ATESTADO    ]
		aTotalUnidade[nPos,N_AGENDADA    ]	:= aTotalUnidade[nPos,N_AGENDADA    ] + aData[nX,N_AGENDADA    ]
		aTotalUnidade[nPos,N_CARGAHORARIA]	:= aTotalUnidade[nPos,N_CARGAHORARIA] + aData[nX,N_CARGAHORARIA]
		aTotalUnidade[nPos,N_ENCAMINHA   ]	:= aTotalUnidade[nPos,N_ENCAMINHA   ] + aData[nX,N_ENCAMINHA   ]
		aTotalUnidade[nPos,N_RETORNO     ]	:= aTotalUnidade[nPos,N_RETORNO     ] + aData[nX,N_RETORNO     ]
		aTotalUnidade[nPos,N_CANCELADA   ]	:= aTotalUnidade[nPos,N_CANCELADA   ] + aData[nX,N_CANCELADA   ]
		aTotalUnidade[nPos,N_FALTA       ]	:= aTotalUnidade[nPos,N_FALTA       ] + aData[nX,N_FALTA       ]
		//-- Total Grupo/Empresa		
		aTotalEmpresa[nPos,N_EFETUADA    ]	:= aTotalEmpresa[nPos,N_EFETUADA    ] + aData[nX,N_EFETUADA    ]
	 	aTotalEmpresa[nPos,N_ATESTADO    ]	:= aTotalEmpresa[nPos,N_ATESTADO    ] + aData[nX,N_ATESTADO    ]
		aTotalEmpresa[nPos,N_AGENDADA    ]	:= aTotalEmpresa[nPos,N_AGENDADA    ] + aData[nX,N_AGENDADA    ]
		aTotalEmpresa[nPos,N_CARGAHORARIA]	:= aTotalEmpresa[nPos,N_CARGAHORARIA] + aData[nX,N_CARGAHORARIA]
		aTotalEmpresa[nPos,N_ENCAMINHA   ]	:= aTotalEmpresa[nPos,N_ENCAMINHA   ] + aData[nX,N_ENCAMINHA   ]
		aTotalEmpresa[nPos,N_RETORNO     ]	:= aTotalEmpresa[nPos,N_RETORNO     ] + aData[nX,N_RETORNO     ]
		aTotalEmpresa[nPos,N_CANCELADA   ]	:= aTotalEmpresa[nPos,N_CANCELADA   ] + aData[nX,N_CANCELADA   ]
		aTotalEmpresa[nPos,N_FALTA       ]	:= aTotalEmpresa[nPos,N_FALTA       ] + aData[nX,N_FALTA       ]
		//--Total Operadora 
		aTotalOperado[nPos,N_EFETUADA    ]	:= aTotalOperado[nPos,N_EFETUADA    ] + aData[nX,N_EFETUADA    ]
	 	aTotalOperado[nPos,N_ATESTADO    ]	:= aTotalOperado[nPos,N_ATESTADO    ] + aData[nX,N_ATESTADO    ]
		aTotalOperado[nPos,N_AGENDADA    ]	:= aTotalOperado[nPos,N_AGENDADA    ] + aData[nX,N_AGENDADA    ]
		aTotalOperado[nPos,N_CARGAHORARIA]	:= aTotalOperado[nPos,N_CARGAHORARIA] + aData[nX,N_CARGAHORARIA]
		aTotalOperado[nPos,N_ENCAMINHA   ]	:= aTotalOperado[nPos,N_ENCAMINHA   ] + aData[nX,N_ENCAMINHA   ]
		aTotalOperado[nPos,N_RETORNO     ]	:= aTotalOperado[nPos,N_RETORNO     ] + aData[nX,N_RETORNO     ]
		aTotalOperado[nPos,N_CANCELADA   ]	:= aTotalOperado[nPos,N_CANCELADA   ] + aData[nX,N_CANCELADA   ]
		aTotalOperado[nPos,N_FALTA       ]	:= aTotalOperado[nPos,N_FALTA       ] + aData[nX,N_FALTA       ]
	Endif
Next 


Return
