
#INCLUDE "PROTHEUS.CH"
#IFDEF TOP
	#INCLUDE "TOPCONN.CH"
#ENDIF
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSR614 ³ Autor ³ Guilherme Brunoro      ³ Data ³ 14.11.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Etiquetas de Usuarios.                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Associa arquivo de definicoes                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#include "PLSMGER.CH"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define nome da funcao                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Function PLSR614()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis padroes para todos os relatorios...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL   nTipImp     := 1 //Tipo de impressao 1-Matricial (Padrao) / 2-Laser
PRIVATE cNomeProg   := "PLSR614"
PRIVATE nCaracter   := 220
PRIVATE nQtdLin     := 58       // Qtd de Linhas Por Pagina
PRIVATE nLimite     := 220
PRIVATE cTamanho    := "G"
PRIVATE cTitulo     := "IMPRESSAO DE ETIQUETAS DE USUARIOS"
PRIVATE cDesc1      := ""
PRIVATE cDesc2      := ""
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BA1"
PRIVATE cPerg       := "PLR614" + Space(Len(SX1->X1_GRUPO) - 6)
PRIVATE cRel        := "PLSR614"
PRIVATE nlin        := 00
PRIVATE m_pag       := 1
PRIVATE lCompres    := .F.
PRIVATE lDicion     := .F.
PRIVATE lFiltro     := .T.
PRIVATE lCrystal    := .F.
PRIVATE aOrderns    := {"Codigo","Nome"}
PRIVATE aReturn     := { "", 1,"", 1, 1, 1, "",1 }
PRIVATE lAbortPrint := .F.
PRIVATE cCabec1     := ""
PRIVATE cCabec2     := ""
PRIVATE nColuna     := 00
PRIVATE nOrdSel     := ""
PRIVATE cOpeDe      // Codigo da Operadora de
PRIVATE cGrupoDe    // Codigo do Grupo/Empresa de
PRIVATE cGrupoAte   // Codigo do Grupo/Empresa ate
PRIVATE cContrDe    // Codigo do Contrato de
PRIVATE cContrAte   // Codigo do Contrato ate
PRIVATE cSbConDe    // Codigo do Sub-contrato de
PRIVATE cSbConAte   // Codigo do Sub-contrato ate
PRIVATE nTipPes     // (PF;PJ;Ambos)
PRIVATE cMatAnD	 
PRIVATE cMatAnA  
PRIVATE lImpMaA  

CriaSX1()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama SetPrint                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cRel     := SetPrint(cAlias,cRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrderns,lCompres,cTamanho,{},lFiltro,lCrystal)
nOrdSel  := aReturn[8]

If nLastKey == 27
	Return
Endif

PERGUNTE(cPerg,.F.)

intNumColunas := mv_par01
cMesNas     := mv_par02
cUsuDe      := mv_par03
cUsuAte     := mv_par04
cMunic      := mv_par05
cCepDe      := mv_par06
cCepAte     := mv_par07

cOpeDe     	:= mv_par08
cGrupoDe   	:= mv_par09 
cGrupoAte  	:= mv_par10 
cContrDe   	:= mv_par11 
cContrAte  	:= mv_par12 
cSbConDe   	:= mv_par13
cSbConAte  	:= mv_par14
nTipPes		:= mv_par15
cMatAnD	 	:= mv_par16
cMatAnA  	:= mv_par17
lImpMaA  	:= If(mv_par18==1,.t.,.f.)
nTipImp     := mv_par19

cSQL := " SELECT BA1_CODINT,BA1_CODEMP,BA1_MATRIC,BA1_TIPREG,BA1_NOMUSR,BA1_ENDERE, "
cSQL += " BA1_BAIRRO,BA1_TELEFO,BA1_MUNICI,BA1_ESTADO,BA1_CEPUSR,BA1_MATANT "
cSQL += " FROM "+RetSQLName("BA1")+" "
cSQL += " WHERE BA1_FILIAL = '"+xFilial("BA1")+"' AND "
cSQL += " BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO >= '"+cUsuDe+"' "
cSQL += " AND BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO <= '"+cUsuAte+"' "
If ! Empty(cMesNas)
	cSQL += " AND SUBSTRING(BA1_DATNAS,5,2) = '"+cMesNas+"'"
EndIf
If ! Empty(cCepDe) .AND. ! Empty(cCepAte)
	cSQL += " AND BA1_CEPUSR >= '"+cCepDe+"'"   +  " AND BA1_CEPUSR <= '"+cCepAte+"' "
EndIf
If ! Empty(cMunic)
	cSQL += " AND BA1_MUNICI LIKE '" + Alltrim(cMunic) + "%' "
Endif

If !Empty(cMatAnA)
	cSQL += " AND BA1_MATANT >= '"+cMatAnD+"' AND BA1_MATANT <= '"+cMatAnA+"' "
Endif

cSQL += " AND BA1_CODINT >= '"+cOpeDe+"' AND         "
cSQL += "BA1_CODEMP >= '"+cGrupoDe+"' AND       " 
cSQL += "BA1_CODEMP <= '"+cGrupoAte+"' "

If nTipPes == 2 // Pessoa Juridica
  cSQL += " AND BA1_CONEMP >= '"+cContrDe+"'    " 
  cSQL += " AND BA1_CONEMP <= '"+cContrAte+"'   " 
  cSQL += " AND BA1_SUBCON >= '"+cSbConDe+"'    " 
  cSQL += " AND BA1_SUBCON <= '"+cSbConAte+"'   " 
  cSQL += " AND BA1_CONEMP <> ''   "   
  cSQL += " AND BA1_SUBCON <> ''   "     
Elseif nTipPes == 1 // Pessoa Fisica
  cSQL += " AND BA1_CONEMP = ''   "   
  cSQL += " AND BA1_SUBCON = ''   "   
Elseif nTipPes == 3 // Ambos
  cSQL += " AND ((BA1_CONEMP >= '"+cContrDe+"' AND BA1_CONEMP <= '"+cContrAte+"') OR BA1_CONEMP = ' ' )"
  cSQL += " AND ((BA1_SUBCON >= '"+cSbConDe+"' AND BA1_SUBCON <= '"+cSbConAte+"') OR BA1_SUBCON = ' ' )" 
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se houver filtro executa parse para converter expressoes adv para SQL    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TranSql(aReturn[7]) > "" 
   cSQL += " AND (" + TranSql(aReturn[7]) + ")"
Endif                                          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ De acordo com a ordem....                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If      nOrdSel == 1
	cSQL += " ORDER BY BA1_CODINT,BA1_CODEMP,BA1_MATRIC,BA1_TIPREG"
ElseIf  nOrdSel == 2
	cSQL += " ORDER BY BA1_NOMUSR"
Endif
PLSQUERY(cSQL,"ETQ")

dbSelectArea("ETQ")

SetDefault(aReturn,"BA1")

If nLastKey == 27
    ETQ->(DbCloseArea())
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RunReport(cCabec1,cCabec2,cTitulo,nLin,nTipImp) },cTitulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ Brunoro            º Data ³  14/11/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin,nTipImp)
Local i,j     
Default nTipImp := 1
//Local nOrdem
dbSelectArea("ETQ")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETA A IMPRESSORA PARA A POSICAO zero                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
setprc(0,0)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ILinha := 0
IErros := 0

DbGoTop()
While !EOF()
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quebra pagina para impressao caso nao seja impressora matricial     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	If nTipImp == 2 .And. (nLin > nQtdLin)  
       nLin := 0
    EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAbortPrint
		@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime o Corpo do Boleto										   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ColIni := 0
	//nLin   += 0
	I := 1
	J := 0
	
    Lin := Array(5,intNumColunas)
	WHILE I <= intNumColunas
		If !lImpMaA
			Lin[1,I]:= Substr(("CODIGO : " +ETQ->BA1_CODINT+"-"+ETQ->BA1_CODEMP+"-"+ETQ->BA1_MATRIC+"-"+ETQ->BA1_TIPREG),1,42)
		Else
			Lin[1,I]:= Substr(("CODIGO : " +ETQ->BA1_MATANT),1,42)
		Endif
		Lin[2,I]:= Substr(ETQ->BA1_NOMUSR,1,42)
		Lin[3,I]:= Substr(Alltrim(ETQ->BA1_ENDERE)+",",1,42)
		Lin[4,I]:= Substr(AllTrim(ETQ->BA1_BAIRRO)+" - "+ AllTrim(ETQ->BA1_MUNICI),1,42)
		Lin[5,I]:= Substr(ETQ->BA1_ESTADO+"  CEP:"+Subst(ETQ->BA1_CEPUSR,1,5)+"-"+Subst(ETQ->BA1_CEPUSR,6,3),1,42)
		DBSKIP()
		I += 1
		IF EOF()
			I = 3 + 1
		ENDIF
	ENDDO
	I:= 0
	For J := 1 to 5
		FOR I := 1 TO intNumColunas
			ColIni := (I-1) * 73
			@nLin,ColIni PSAY Lin[J,I]
		Next I
		nLin += 1
	Next J
	nLin += 1
	
EndDO

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(cRel)
Endif

ETQ->(DbCloseArea())

Return

Static Function TranSql(Par1)
Par1 := UPPER(par1)
Par1 := StrTran(Par1,".AND."," AND ")
Par1 := StrTran(Par1,".OR."," OR ")
Par1 := StrTran(Par1,"==","=")
Par1 := StrTran(Par1,"ALLTRIM"," ")
Par1 := StrTran(Par1,'"',"'")
Return Par1

Static Function CriaSX1()

Local aRegs	:=	{}

dbSelectArea("SX1")
SX1->(dbSetOrder(1))

If SX1->(MsSeek(cPerg+"03")) .And. SX1->X1_TAMANHO < 17
	SX1->(RecLock("SX1",.F.))
	SX1->X1_TAMANHO := 17
	SX1->(MsUnLock())	
EndIf

If SX1->(MsSeek(cPerg+"04")) .And. SX1->X1_TAMANHO < 17
	SX1->(RecLock("SX1",.F.))
	SX1->X1_TAMANHO := 17
	SX1->(MsUnLock())	
EndIf

aadd(aRegs,{cPerg,"16","Matr. Antiga de ?            ","","","mv_ch16","C", 17,0,0,"G",""           ,"mv_par16",""            	,"","","","",""               	,"","","","",""              ,"","","","",""       ,"","","","","","","","","",""})
aadd(aRegs,{cPerg,"17","Matr. Antiga ate ?           ","","","mv_ch17","C", 17,0,0,"G",""           ,"mv_par17",""            	,"","","","",""               	,"","","","",""              ,"","","","",""       ,"","","","","","","","","",""})
aadd(aRegs,{cPerg,"18","Imp. Matr. Antiga?           ","","","mv_ch18","N", 1,0,0,"C",""           ,"mv_par18","Sim"         	,"","","","","Nao"            	,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"19","Tipo de impressora           ","","","mv_chJ","N", 1,0,0,"C",""           ,"mv_par19","Matricial"      	,"","","","","Laser"       	,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,"N"})

PlsVldPerg( aRegs )
    
Return    
