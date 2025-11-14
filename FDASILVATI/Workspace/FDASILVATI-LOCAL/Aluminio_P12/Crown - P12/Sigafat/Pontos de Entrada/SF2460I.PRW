#include "rwmake.ch"     
#include "TOTVS.CH"   
#INCLUDE "PROTHEUS.CH"
#include "Ap5Mail.ch"       
#include "tbiconn.ch"   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ SF2460I  ³ Autor ³ Marion                ³ Data ³ 02.03.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de Entrada executado apos geracao de NF que alimenta ³±±
±±³          ³ os n. do selo no SF2.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ponto de Entrada padrao do Siga.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFAT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³   Motivo da Alteracao                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marion      ³17/04/07³ Tratamento titulos provisorios (rebate)         ³±±
±±³Marion      ³17/07/07³ Projeto CEMA                                    ³±±
±±³Luiz Cesar  ³29/10/08³ Acrescimo no Protheus 10                        ³±±
±±³J.Francisco ³14/06/10³ Incluido Rebate 3 e 4 e correcao NDC            ³±±
±±             ³        ³ incluir empresa Aruma no Rebate                 ³±±
±±³Alberto     ³21/10/10³ Projeto Ponta Grossa.Passou a utilizar o        ³±±
±±³		       ³	    ³ parametro CE_FILLATA que controlam as filiais	  ³±±  
±±³			   ³	    ³ que produzem latas.                          	  ³±±  
±±³J.Francisco ³17/01/11³ Alteracao no Tratamento de Rebate               ³±±
±±³		       ³	    ³ com entrada NDC Substituindo Titulo             ³±±
±±³		       ³	    ³ Provisorio do Gerado Pelo Rebate                ³±±
±±³            ³        ³ Chamado : 208014 Projeto A024/10                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³26/09/13³ PROJETO A017/13 - CHAMADO 280748                ³±±
±±³            ³        ³ Apresenta os titulos provisorios de todos os    ³±±
±±³            ³        ³clientes do grupo na NF de complemento de preco  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³04/11/14³ CHAMADO 308432 - Salva o numero do titulo pro-  ³±±
±±³            ³        ³ visorio no campo PBR_A_BNCC					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³30/08/16³Chamado: 353306, Grava a data de vencimento      ³±±
±±³            ³        ³auxiliar com base na condicao de pagamento aux.  ³±±
±±³            ³        ³informada em informacoes adicionais do cliente   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³10/05/17³Chamado: 363778, Grava campo historico com       ³±±
±±³            ³        ³as os numeros de notas de origem                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function SF2460I()   

//Alberto-21/10/10- Projeto Ponta Grossa - Parametro para individualizar filiais que produzem latas
Local _cFilLata := GetMv("CE_FILLATA")  //Alberto-20/10/10- Projeto Ponta Grossa

// Ricardo Lima - 30/08/16
Local _nCli := SF2->F2_CLIENTE
Local _nLoj := SF2->F2_LOJA   
Local _nDoc := SF2->F2_DOC    
Local _nSer := SF2->F2_SERIE  
Local aVencto := {}  

SetPrvt("AREAANT,CSERSELO,NSELO,")
Private _xArea := {}
//Ricardo Lima - 10/05/17
Private _cForHist := GetMV("CE_FORHIST")
Private _cNfRet := "Ref. Devolução(ções) da(s) NF(s): "

_xArea		   := GetArea()

If SM0->M0_CODIGO+SM0->M0_CODFIL $ "0101" 
   AreaAnt := Alias()
   cSerSelo:= GetMV("MV_SERSELO")
   nSelo := GetMV("MV_SELOS")
   RecLock("SF2",.f.)
   Replace F2_SERSELO with cSerSelo
   Replace F2_SELO    with nSelo
   MsUnLock()
   nSelo := StrZero(Val(nSelo)+1,10)
   RecLock("SX6",.f.)
   Replace X6_CONTEUDO with nSelo
   MsUnlock()
   dbSelectArea(AreaAnt)
Endif                 

//J.Francisco ³17/01/11³ Deixa Disponivel pra todas as empresas que utilizam Rebate
If SF2->F2_TIPO == "C"
	If MsgYesNo("Nota de Complemento de Preco X Rebate ?" ,"AVISO")
    	CRWRebate() //Trata titulos de rebate
	Endif   
Endif

// RICARDO LIMA - 10/05/17	
 If Alltrim(_nCli) $ _cForHist
  DbSelectArea("SD2")
  DbSetOrder(3)
  IF DbSeek( xFilial("SD2") + _nDoc + _nSer + _nCli + _nLoj )
	WHILE SD2->(!EOF()) .AND. SD2->D2_DOC=_nDoc .AND. SD2->D2_SERIE=_nSer .AND. SD2->D2_CLIENTE=_nCli .AND. SD2->D2_LOJA=_nLoj
		if !empty(SD2->D2_NFORI)
		 _cNfRet += ALLTRIM(SD2->D2_NFORI) + " / "
		endif  
	 SD2->(DBSKIP())
	END
  ENDIF
 ENDIF
 
//RICARDO LIMA - 10/05/17
DbSelectArea("SE2")
DbSetOrder(6)
if DbSeek( XFilial("SE2") + _nCli + _nLoj + _nSer + _nDoc ) 	
 If Alltrim(_nCli) $ _cForHist
  SE2->E2_HIST := _cNfRet
 ENDIF
endif


// Ricardo Lima - 30/08/16
DbSelectArea("SE1")
DbSetOrder(2)
if DbSeek( XFilial("SE1") + _nCli + _nLoj + _nSer + _nDoc )

 DbSelectArea("ZZG")
 DbSetOrder(1)
 if DbSeek( xFilial("ZZG") + SE1->E1_CLIENTE + SE1->E1_LOJA )

  IF !EMPTY(ZZG->ZZG_A_AUXC)
 
   aVencto := Condicao( 1 , ZZG->ZZG_A_AUXC , 0 , dDataBase , 0 )                          
 
   SE1->E1_A_VCORI := aVencto[1][1] 
 
  ENDIF
 endif	
endif

RestArea(_xArea)    

Return(nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CRWRebate³ Autor ³ Marion                ³ Data ³ 17.04.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina para substituir (excluir) os titulos a receber      ³±±
±±³          ³ provisorios que foram gerados pela rotina de rebate.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³J.Francisco ³17/01/11³ Alteracao no Tratamento de Rebate do Projeto    ³±±
±±³		       ³	    ³ A024-10 com entrada NDC Substituindo Titulo     ³±±
±±³		       ³	    ³ Provisorio do Gerado Pelo Rebate                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CRWRebate

//³J.Francisco ³17/01/11³ Alteracao no Tratamento de Rebate do Projeto  A024-10

Local _oDlg
Local _nTamLin, _cLin, _cCpo
Local _cQuery, _aCpoBrow
Local _nOpc		:= 0
Local _nQtde	:= 0
Local _lCliExc  := .T.
Local _lTemGrp  := IIf(Empty(SA1->A1_GRPCLI),.F.,.T.)
Local _ctitulo  := SE1->E1_PREFIXO + ALLTRIM(SE1->E1_NUM)

Private _aBrowse    := {}
Private lMsErroAuto := .F. 
Private _lInverte	:= .F.
Private _cMarca	    := GetMark()
Private _oOk        := LoadBitmap( GetResources(), "LBOK")
Private _oNo        := LoadBitmap( GetResources(), "LBNO")
Private _oMark
Private _oBrowse

//Felipe - 26/09/13 - Se o cadastro de clientes eh compartilhado ou exclusivo
dbSelectArea("SX2")
dbSetOrder(1)
SX2->(dbSeek("SA1"))
If SX2->X2_MODO == "C"
	_lCliExc := .F.
EndIf

//Verifica se o alias esta em uso
If Select("TRBPBR") > 0
	TRBPBR->(dbCloseArea())
EndIf

If !_lTemGrp
	//Felipe - 26/09/13 - Se nao estiver preenchido o grupo de clientes busca os titulos soh do cliente
	_cQuery	:= "SELECT ' ' OK, PBR_A_NUM NUM, PBR_A_CDCL CODCLI, PBR_A_LJCL LOJACL, PBR_A_AAMM ANOMES, PBR_A_DESG DESCR, PBR_A_TOTR VALOR, PBR_A_NCC TITULO, PBR_A_SEQ SEQ" 
	_cQuery	+= " FROM "+RetSqlName("PBR") + " PBR " 
	_cQuery	+= " INNER JOIN "+RetSqlName("PBN") + " PBN ON "
	_cQuery	+= " PBN_FILIAL = PBR_FILIAL AND "
	_cQuery	+= " (PBN_A_TIPO = PBR_A_TIPO AND "
	_cQuery	+= " PBN_A_PREF = SUBSTR(PBR_A_NCC,1,3) ) "
	_cQuery	+= " AND PBN.D_E_L_E_T_ = ' ' "
	_cQuery	+= " WHERE PBR_FILIAL = '" + XFILIAL("PBR")  + "'" 
	_cQuery	+= " AND PBR_A_CDCL   = '" + SF2->F2_CLIENTE + "'"
	_cQuery	+= " AND PBR_A_LJCL   = '" + SF2->F2_LOJA    + "'"
	_cQuery	+= " AND PBR_A_NCC <> ' '"
	_cQuery	+= " AND PBR_A_STAT = 'F'"
	_cQuery	+= " AND PBR_A_TOTR < 0 "
	_cQuery	+= " AND PBR.D_E_L_E_T_ = ' '"
Else
	//Felipe - 26/09/13 - Ajuste da query para retornar titulos de todos os clientes do grupo
	_cQuery	:= "SELECT ' ' OK ,PBR_A_NUM NUM, PBR_A_CDCL CODCLI, PBR_A_LJCL LOJACL, PBR_A_AAMM ANOMES, PBR_A_DESG DESCR, PBR_A_TOTR VALOR, PBR_A_NCC TITULO, PBR_A_SEQ SEQ "
	_cQuery	+= " FROM " + RetSqlName("PBR") + " PBR " 
	_cQuery	+= " INNER JOIN " + RetSqlName("PBN") + " PBN ON "
	_cQuery	+= "  PBN_FILIAL = PBR_FILIAL AND "
	_cQuery	+= " (PBN_A_TIPO = PBR_A_TIPO AND "
	_cQuery	+= "  PBN_A_PREF = SUBSTR(PBR_A_NCC,1,3) ) "
	_cQuery	+= "  AND PBN.D_E_L_E_T_ = ' ' "
	_cQuery	+= " INNER JOIN " + RetSqlName("SA1") + " SA1 ON "
	_cQuery	+= "  A1_COD  = PBR_A_CDCL AND "
	_cQuery	+= "  A1_LOJA = PBR_A_LJCL AND "
	If _lCliExc
		_cQuery	+= " A1_FILIAL = PBR_FILIAL AND "
	EndIf
	_cQuery	+= "  A1_GRPCLI = '" + SA1->A1_GRPCLI + "' AND "
	_cQuery	+= " SA1.D_E_L_E_T_ = ' ' "
	_cQuery	+= " WHERE PBR_FILIAL = '" + xFilial("PBR")  + "'" 
	_cQuery	+= " AND PBR_A_NCC <> ' ' "
	_cQuery	+= " AND PBR_A_STAT = 'F' "
	_cQuery	+= " AND PBR_A_TOTR < 0 "
	_cQuery	+= " AND PBR.D_E_L_E_T_ = ' ' "
	_cQuery	+= " ORDER BY PBR_A_NUM , PBR_A_AAMM "
EndIf
_cQuery := ChangeQuery(_cQuery)
MemoWrite("\SYSTEM\QUERY\SF2460i.SQL",_cQuery)
dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), "TRBPBR", .T., .T.)

//Grava os campos selecionados no array
dbSelectArea("TRBPBR")
TRBPBR->(dbGoTop())
While TRBPBR->(!Eof())
	//Felipe - 26/09/13 - Adiciona codigo e loja do cliente no array
	aAdd(_aBrowse,{.F. , TRBPBR->NUM , Alltrim(Str(TRBPBR->ANOMES)) , TRBPBR->DESCR , Transform(TRBPBR->VALOR,"@E 999,999,999.99") , TRBPBR->TITULO , TRBPBR->SEQ , TRBPBR->CODCLI , TRBPBR->LOJACL })
	TRBPBR->(dbSkip())
End

DEFINE MSDIALOG _oDlg TITLE "Selecione os Titulos Provisorios" FROM 000, 000  TO 250, 800 COLORS 0, 16777215 PIXEL
If Len(_aBrowse) > 0
	@ 010, 050 LISTBOX _oBrowse Fields HEADER "","Numero","Cliente","Ano/Mes","Descricao","Valor","Titulo" SIZE 301, 80 OF _oDlg PIXEL ColSizes 50,50
	_oBrowse:SetArray(_aBrowse)
	_oBrowse:bLine := {|| {;
	IIf(_aBrowse[_oBrowse:nAT,1],_oOk,_oNo),;
	_aBrowse[_oBrowse:nAt,2],;	
	_aBrowse[_oBrowse:nAt,8] + "/" + _aBrowse[_oBrowse:nAt,9] ,;
	Substr(_aBrowse[_oBrowse:nAt,3],1,4) + "/" + Substr(_aBrowse[_oBrowse:nAt,3],5,2) ,;
	_aBrowse[_oBrowse:nAt,4],;
	_aBrowse[_oBrowse:nAt,5],;
	_aBrowse[_oBrowse:nAt,6]}}	
	_oBrowse:bLDblClick := {|| Cr02Marca(_aBrowse[_oBrowse:nAt,1])}
EndIf
DEFINE SBUTTON FROM 100,290 TYPE 1 ENABLE ACTION (_nOpc:=1,_oDlg:End()) OF _oDlg
DEFINE SBUTTON FROM 100,320 TYPE 2 ENABLE ACTION _oDlg:End() OF _oDlg
ACTIVATE MSDIALOG _oDlg CENTER

if _nOpc == 1
	
	//Numero de registros a processar
	ProcRegua(Len(_aBrowse)) 

	Begin Transaction
	
		For _nI:=1 To Len(_aBrowse)
			
			//Incrementa a regua
			IncProc()
			
			//Se estiver marcado
			If _aBrowse[_nI,1]

				//Exclui titulo provisorio
				lMsErroAuto := .F.
				_aVetor  := {{"E1_FILIAL"  ,xFilial("SE1")        ,Nil},;
				{"E1_PREFIXO" ,SUBSTR(_aBrowse[_nI,6],1,3)        ,Nil},;
				{"E1_NUM"	  ,SUBSTR(_aBrowse[_nI,6],4,9)        ,Nil},;
				{"E1_CLIENTE" ,_aBrowse[_nI,8]                     ,Nil},;
				{"E1_LOJA"    ,_aBrowse[_nI,9]                     ,Nil},;
				{"E1_PARCELA" ,"1"                                 ,Nil},;
				{"E1_TIPO"	  ,"PR "                               ,Nil},;
				{"E1_NATUREZ" ,"101"                               ,Nil}}
				MSExecAuto({|x,y| Fina040(x,y)},_aVetor,5) //Exclusao
				
				//Se houver erro na msexecauto
				If lMsErroAuto
					MostraErro()
					DisarmTransaction()
					Return()
				Endif
				
				//Substitui titulo provisorio pelo titulo da NF Complemento de Preco
				DbSelectArea("PBR")
				DbSetOrder(1)
				IF DbSeek( xFilial("PBR") + _aBrowse[_nI,2] + _aBrowse[_nI,3] + _aBrowse[_nI,7] )
					IF RecLock("PBR",.F.)
						PBR->PBR_A_BNCC := PBR->PBR_A_NCC //Felipe - 04/11/14 - Salva o nro do titulo provisorio
						PBR->PBR_A_NCC  := _cTitulo
						PBR->PBR_A_STAT := 'T'
						MsUnlock()
					Endif
				Endif
				_nQtde++
				
			EndIf
			
		Next
	
	End Transaction
	
	If !lMsErroAuto .And. _nQtde <> 0
		Alert("Substitui titulo provisorio pelo titulo da NF Complemento de Preco")
	Endif

Endif

If Select("TRBPBR") > 0
	TRBPBR->(dbCloseArea())
EndIf

Return     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CR02marca ºAutor  ³ Adriano Marion     º Data ³  11/04/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Marca, desmarca os valores de rebates                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Cr02Marca(_lFlag)

_aBrowse[_oBrowse:nAt,1] := Iif( _lFlag , .F. , .T. )
            
Return(.T.)
