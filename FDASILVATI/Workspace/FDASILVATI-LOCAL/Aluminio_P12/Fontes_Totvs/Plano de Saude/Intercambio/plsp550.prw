#INCLUDE "PLSP550.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PLSMGER.CH"

#define __aCdCri206 {"982","Bloqueio processo AJIUS"}//"Bloqueio processo AJIUS"
STATIC bCodLayPLS := .F.

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSP550    Ё Autor Ё Alexander Santos    Ё Data Ё 03.01.07 Ё╠╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Gera o arquivo PTU 550...                                  Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSP550

PRIVATE cCadastro	:= STR0001
PRIVATE aRotina		:= MenuDef()
PRIVATE cMarcaBRJ	:= GetMark()
PRIVATE a550Pos		:= {}
PRIVATE cTpArq		:= ""
PRIVATE nOpcaImp	:= 0
PRIVATE	cCodMotiv	:= ""
PRIVATE	cDescriMotiv:= ""
PRIVATE cMarca 		:= GetMark( )
PRIVATE oDlg
PRIVATE nOpca		:=0
PRIVATE lInverte	:=.F.
PRIVATE aObjetos	:={}
PRIVATE dDatEFa
PRIVATE cNumFat
PRIVATE dDtVenc		:=dDatabase
PRIVATE nVlrTFa		:=0
PRIVATE cPerg := padr("PLP550",10)
PRIVATE aResumo		:={}

PRIVATE cCodCritica:= ""
PRIVATE cDesCritica:= ""

PRIVATE nOpbaixa   := 0
PRIVATE lNoMbrowse := .F.
PRIVATE cGerPtu    := GetNewPar("MV_GERPTU","0") //Parametro = 0 - Criado para versao 4.1B, NAO GERA TITULO CONTESTACAO / 1 - GERA TITULO CONTESTACAO


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria pergunta															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
CriaSX1(cPerg)
AjustaSXB()


//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁTratamento da critica para o bloqueios dos itens da guia glosado e que serao Ё
//Ёclonados para outra guia													    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

PLSPOSGLO(PLSINTPAD(),__aCdCri206[1],__aCdCri206[2])
cCodCritica:= BCT->BCT_PROPRI+BCT->BCT_CODGLO
cDesCritica:= BCT->BCT_DESCRI


lRet := Pergunte(cPerg,.T.)

If lRet
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Importacao Reembolso de Anestesista										 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
	If MV_PAR05 == 1    
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё	Atraves do BRJ enviado pelo A550 Tipo 1									 Ё
   		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
		If MV_PAR06 == 1
			PL550ImpOr() 
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё	Atraves do BTO enviado pelo A550 Tipo 1									 Ё
   		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 	
		ElseIf 	MV_PAR06 == 2       
			PL550ImpEx()
		Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Importacao Unimed 1-Executora  											 Ё
	//Ё	Atraves do BTO											 				 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	ElseIf MV_PAR04 = 1
   		PL550ImpEx()
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Importacao Unimed 2-Origem  											 Ё
	//Ё	Atraves do BRJ enviado pelo A550 Tipo 1									 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	ElseIf MV_PAR04 == 2
		PL550ImpOr()
	EndIf
EndIf

Return


/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPL550ImpEx╨Autor  ЁMicrosiga           ╨ Data Ё  03/16/12   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁUNIMED Executora - Importa os Tipos de Arquivos 3,4,5,7 e 8 ╨╠╠
╠╠╨ 		 Ё															  ╨╠╠
╠╠╨          ЁEntrara na funcao quando o MV_PAR04 = 1 (Unimed Executora)  ╨╠╠
╠╠╨			 Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Function PL550ImpEx()

Local aButtons := {}
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define o tamanho da tela.                                           Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aSize := MsAdvSize()
aAdd(aObjetos, {000, 000, .T., .T.})
aInfo   := {aSize[1], aSize[2], aSize[3], aSize[4], 0, 0}
aPosObj := MsObjSize(aInfo, aObjetos)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona a area														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("BTO")

cFiltro := "@BTO_FILIAL = '" + xFilial("BTO") + "' AND BTO_STATUS = '1'  AND D_E_L_E_T_ <> '*' "

If BTO->(FieldPos("BTO_REEANE")) > 0 	
	If MV_PAR05 == 1 
		cFiltro += " AND BTO_REEANE = '1' "
	Else
	 	cFiltro += " AND BTO_REEANE <> '1' "
	EndIf
EndIf
	
SET FILTER TO &cFiltro

BTO->(MsSeek(xFilial("BTO")))

DEFINE MSDIALOG oDlg TITLE STR0047 From aSize[2]+175, aSize[1] To aSize[6], aSize[5] pixel of  GetWndDefault() //"ImportaГЦo do PTU A550 Ajius"


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta CheckBox. Marcar desmarcar todos...                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oMark := MsSelect():New("BTO","BTO_OK",,,@lInverte,@cMarca,{aSize[2]+15,aSize[1],aSize[4]-30,aSize[3]})
oMark:bMark := {|| A550Mark(@lInverte)}
oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

aAdd( aButtons, {"S4WB005N" ,{|| Pl550Excluir(2,.T.)},STR0048, STR0049 } ) //"Excluir arquivo de importaГЦo" //"Excluir"
aAdd( aButtons, {"S4WB005N" ,{|| Pl550PesqTit()},'Pesquisar TМtulo', 'Pesq.Tit' } )
aAdd( aButtons, {"S4WB005N" ,{|| Pl550PesqLot()},'Pesquisar Lote', 'Pesq.Lote' } ) 


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria tela para selecao das faturas...			                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{|| nOpca := 1,oDlg:End()},{|| nOpca := 0,ODlg:End()},,aButtons)

If  nOpca == 1
	PLSPA550GE()
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina														     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSUA550GE Ё Autor Ё Alexander Santos    Ё Data Ё 02.01.07 Ё╠╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Gera os arquivos de importacao/cancela do ajius 			  Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSPA550GE()
LOCAL nFor
LOCAL aRet		:= {}
LOCAL lCan 		:= .F.
LOCAL aOK   	:= {}
LOCAL cAliasTrb	:= GetNextAlias()
LOCAL aPegs		:={}
LOCAL aRegistros:={}
LOCAL i			:=0
LOCAL aFields	:={}
LOCAL lret		:=.T.
LOCAL lCancelTit:=.F.
LOCAL cErros := ""
LOCAL nVlrAcServ:= 0
LOCAL nVlrAcTax := 0 
LOCAL aAreaBTO  := {}
LOCAL cChaveBTO := ""
LOCAL lExiARQPAR := BTO->(FieldPos("BTO_ARQPAR")) > 0 
LOCAL cArqPar   := ""

If IsInCallStack("PL550Imp6")
	nOpcaImp := 6
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Layout															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MonLayout(Alltrim(mv_par01))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se e reembolso de anestesista                        					 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If MV_PAR05 == 1   
	aRet    	:= LerArqImp(MV_PAR02) 
	If len(aRet) > 0 
		nOpcaImp    := aRet[1]
		aMatArq 	:= aClone(aRet[2])   
		If Alltrim(mv_par01) >= "A550G"
			cArqPar := aRet[4]
		EndIf
	Else
		Return
	EndIf	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se ja foi importado o mesmo arquivo com o mesmo TP_ARQUIVO 	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If MV_PAR06 == 2   
		If !ValidImp("BTO",nOpcaImp,cArqPar)   
			Return
		EndIf
	Else
		If !ValidImp("BRJ",nOpcaImp,cArqPar)   
			Return
		EndIf
    EndIf
    
	ImpReemAne(aRet[1],aMatArq,MV_PAR06,cArqPar)
	Return(.F.)      
EndIf	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variavel nOpcaImp eh o retorno do TP_ARQUIVO importado					 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nOpcaImp := 0
Pergunte(padr("PLP550",10),.F.)
aRet := LerArqImp(MV_PAR02)
If ValType(aRet) == "U"
	Return
Else
	nOpcaImp := aRet[1]   
	If Alltrim(mv_par01) >= "A550G"
		cArqPar := aRet[4]
	EndIf
EndIf
//nValLiq  := 0
If empty(nOpcaImp) .OR. !(alltrim(STR(nOpcaImp)) $ '1|3|4|5|6|7|8')
	MsgStop(STR0052,STR0051)   //"O arquivo importado nУa И o mesmo informado no parБmetro tipo de arquivo"
	Return
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Importando como Tipo 1 - Inclusao de Questionamentos					 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If MV_PAR04 == 1
	If (BTO->BTO_TPMOV == '3' .And. BTO->BTO_TPCOB == '1') .Or. BTO->BTO_TPMOV == '1'
		BeginSql Alias cAliasTrb
			SELECT * FROM %table:BD6% BD6
			WHERE BD6.BD6_FILIAL = %exp:xFilial("BD6")% AND BD6.BD6_NUMNDC = %exp:BTO->BTO_NUMTIT% AND BD6.BD6_PRENDC = %exp:BTO->BTO_PREFIX%  AND BD6.%notDel%
		Endsql
	Else
		BeginSql Alias cAliasTrb
			SELECT * FROM %table:BD6% BD6
			WHERE BD6.BD6_FILIAL = %exp:xFilial("BD6")% AND BD6.BD6_NUMTIT = %exp:BTO->BTO_NUMTIT% AND BD6.BD6_PREFIX = %exp:BTO->BTO_PREFIX%  AND BD6.%notDel%
		Endsql
	Endif
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se ja foi importado o mesmo arquivo com o mesmo TP_ARQUIVO 	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If !ValidImp("BTO",nOpcaImp,cArqPar)
		Return
	EndIf	

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Unimed 2-ORIGEM	 														 Ё
//Ё Por se tratar da Unimed Executora a validacao eh feita atraves da BRJ	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
ElseIf MV_PAR04 == 2

	If !ValidImp("BRJ",nOpcaImp,cArqPar)
		Return
	EndIf	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Realiza mais algumas verificacoes com o BRJ_NIV550                  	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Do Case  
		Case cValToChar(nOpcaImp) $ '3/4' .And. Alltrim(mv_par01) >= "A550G" 
	        If BRJ->BRJ_NIV550 <> '1' .And. Empty(BRJ->BRJ_ARQPAR)
	        	MsgStop(STR0059+"1",STR0051)//"Para importar este arquivo, o Nivel A550 desta importaГЦo deve ser "
	  			Return
	        EndIf
   		Case cValToChar(nOpcaImp) $ '5/6' .Or. (cValToChar(nOpcaImp) $ '3/4' .And. Alltrim(mv_par01) <= "A550F")
  			If BRJ->BRJ_NIV550 <> '1' 
	  			MsgStop(STR0059+"1",STR0051)//"Para importar este arquivo, o Nivel A550 desta importaГЦo deve ser "
	  			Return
			EndIf
   		Case cValToChar(nOpcaImp) $ '7/8'
   			If BRJ->BRJ_NIV550 $ '5/6'
				MsgStop(STR0059+"3 ou 4",STR0051) //"Para importar este arquivo, o Nivel A550 desta importaГЦo deve ser "
				Return
			EndIf
	EndCase

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Query									 			 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
	BeginSql Alias cAliasTrb

		SELECT * FROM %table:BD6% BD6
		WHERE BD6.BD6_FILIAL = %exp:xFilial("BD6")%  AND
		BD6.BD6_SEQIMP = %exp:BRJ->BRJ_CODIGO%
		AND BD6.%notDel%
		ORDER BY BD6_FILIAL,BD6_CODOPE,BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,BD6_SEQUEN,BD6_CODPAD,BD6_CODPRO
	Endsql

EndIf

If (cAliasTrb)->(!Eof())
	While (cAliasTrb)->(!Eof())
		IF Ascan(aPegs,{|x| x[1]+x[2]+x[3]+x[5] == (cAliasTrb)->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})=0
			aadd(aPegs,{(cAliasTrb)->BD6_CODOPE,(cAliasTrb)->BD6_CODLDP,(cAliasTrb)->BD6_CODPEG,(cAliasTrb)->BD6_TIPGUI,(cAliasTrb)->BD6_NUMERO})
		Endif
		(cAliasTrb)->(DbSkip())
	Enddo
Endif


(cAliasTrb)->(DbGotop())
If (cAliasTrb)->(!Eof())
	While (cAliasTrb)->(!Eof())
		aadd(aRegistros,{(cAliasTrb)->BD6_CODOPE,(cAliasTrb)->BD6_CODLDP,(cAliasTrb)->BD6_CODPEG,(cAliasTrb)->BD6_TIPGUI,(cAliasTrb)->(RECNO())})
		(cAliasTrb)->(DbSkip())
	Enddo
Endif

aRet    	:= LerArqImp(MV_PAR02)
aMatArq 	:= aClone(aRet[2])
aCriticas 	:= aClone(aRet[3])

If Len(aMatArq)> 0
	For i:=1 to Len(aPegs)
		If aPegs[i,4] $ "01,02,04,06,  "
			BD5->( DbSetOrder(1) ) //BD5_FILIAL, BD5_CODOPE, BD5_CODLDP, BD5_CODPEG, BD5_NUMERO, BD5_SITUAC, BD5_FASE, BD5_DATPRO, BD5_OPERDA, BD5_CODRDA, R_E_C_N_O_, D_E_L_E_T_
			BD5->(dBGotop())
			If BD5->( DbSeek( xFilial("BD5")+ aPegs[i,1]+ aPegs[i,2]+ aPegs[i,3]+ aPegs[i,5]) )
				lret:=PLSA550CLO("BD5",BD5->(RECNO()),3,aFields,.T.,aMatArq,nOpcaImp,@cErros,@nVlrAcServ,@nVlrAcTax,cArqPar)
			Endif
		Else
			BE4->( DbSetOrder(1) ) //BE4_FILIAL + BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_NUMERO + BE4_SITUAC + BE4_FASE
			BE4->(dBGotop())
			If BE4->( DbSeek( xFilial("BE4")+aPegs[i,1]+ aPegs[i,2]+ aPegs[i,3]+ aPegs[i,5] ) )
				lret:=PLSA550CLO("BE4",BE4->(RECNO()),3,aFields,.T.,aMatArq,nOpcaImp,@cErros,@nVlrAcServ,@nVlrAcTax,cArqPar)
			Endif
		Endif
	Next i
Endif
(cAliasTrb)->(DbCloseArea())

If !Empty(cErros)
	//exibe as guias com inconsistЙncias
	MsgInfo("Foram encontradas inconsistЙncias: " + CRLF + CRLF + cErros)
	//cancela as pegs clonadas
	Pl550Excluir(1,.T.)
Else
	If BTO->(FieldPos("BTO_SLDGPF")) > 0 .And. BTO->(FieldPos("BTO_NIV550")) > 0
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Marca saldos para geracao do titulo de contestacao     					 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
		If BTO->BTO_TPMOV == "1" //1=NDC     
			BTO->( RecLock("BTO",.F.) )	
				If alltrim(STR(nOpcaImp)) $ "3/4/5/6"
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё PTU 7.0 grava campos de valores do Parcial 2 separadamente				 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
					If lExiARQPAR .And. Alltrim(mv_par01) >= "A550G" .And. alltrim(STR(nOpcaImp)) $ "3/4" .And. cArqPar == "2"
						BTO->BTO_SLDGP2  := nVlrAcServ 	
					Else	
						BTO->BTO_SLDGPF  := nVlrAcServ 
					EndIf	
					
			    ElseIf alltrim(STR(nOpcaImp)) $ "7/8" 
				    BTO->BTO_SLDGCO  := nVlrAcServ 
			    EndIf  
			    BTO->BTO_NIV550 := alltrim(STR(nOpcaImp))
			   	
			   	If Alltrim(mv_par01) >= "A550G" .And. Alltrim(STR(nOpcaImp)) $ "34" .And. lExiARQPAR 
					BTO->BTO_ARQPAR := cArqPar
				EndIf                             
		
		    BTO->( MsUnLock() )
		
		ElseIf Empty(BTO->BTO_TPMOV) .Or. BTO->BTO_TPMOV == "2" //2=Fatura     
			BTO->( RecLock("BTO",.F.) )	
				If alltrim(STR(nOpcaImp)) $ "3/4/5/6"
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё PTU 7.0 grava campos de valores do Parcial 2 separadamente				 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
					If lExiARQPAR .And. Alltrim(mv_par01) >= "A550G" .And. alltrim(STR(nOpcaImp)) $ "3/4" .And. cArqPar == "2"
						BTO->BTO_SLDGP2  := nVlrAcServ+nVlrAcTax 
					Else	
						BTO->BTO_SLDGPF  := nVlrAcServ+nVlrAcTax 
					EndIf	
					
			    ElseIf alltrim(STR(nOpcaImp)) $ "7/8" 
				    BTO->BTO_SLDGCO  := nVlrAcServ+nVlrAcTax 
			    EndIf 
			    BTO->BTO_NIV550 := alltrim(STR(nOpcaImp))

		     	If Alltrim(mv_par01) >= "A550G" .And. Alltrim(STR(nOpcaImp)) $ "34" .And. lExiARQPAR
					BTO->BTO_ARQPAR := cArqPar
				EndIf 
				                            
		    BTO->( MsUnLock() )
		ElseIf BTO->BTO_TPMOV == "3" //3=Ambos  
			//Quando o Faturamento e para Ambos, vao existir dos BTOs
			aAreaBTO := BTO->(GetArea())
			BTO->(DbSetOrder(1))//BTO_FILIAL + BTO_CODOPE + BTO_NUMERO + BTO_OPEORI
			cChaveBTO := BTO->(BTO_FILIAL + BTO_CODOPE + BTO_NUMERO + BTO_OPEORI)
			If BTO->(DbSeek(cChaveBTO)) 
			  
				While BTO->(BTO_FILIAL + BTO_CODOPE + BTO_NUMERO + BTO_OPEORI) == cChaveBTO .And. !BTO->(Eof()) 
				   	BTO->( RecLock("BTO",.F.) )
					   	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©    
				   		//Ё Nova regra manual de intercambio (Flaga o BTO_TPMOV)   					 Ё
						//Ё 2 = DOC_1 (Valor do Item + Taxa Administrativa)     					 Ё
						//Ё 3 = DOC_1 (Taxa Administrativa) + DOC_2 (Valor do Item)					 Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды     
						If BTO->BTO_TPCOB == "1" //NDC-Servicos -> DOC2
							If alltrim(STR(nOpcaImp)) $ "3/4/5/6"
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё PTU 7.0 grava campos de valores do Parcial 2 separadamente				 Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
								If lExiARQPAR .And. Alltrim(mv_par01) >= "A550G" .And. alltrim(STR(nOpcaImp)) $ "3/4" .And. cArqPar == "2"
									BTO->BTO_SLDGP2  := nVlrAcServ 	
								Else	
									BTO->BTO_SLDGPF  := nVlrAcServ 
								EndIf	
				  				
			   				ElseIf alltrim(STR(nOpcaImp)) $ "7/8" 
				   				BTO->BTO_SLDGCO  := nVlrAcServ
			   				EndIf 	
					    
					    ElseIf BTO->BTO_TPCOB == "2" //Fatura-Taxas -> DOC1	  
					    	If alltrim(STR(nOpcaImp)) $ "3/4/5/6"
					    		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё PTU 7.0 grava campos de valores do Parcial 2 separadamente				 Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
								If lExiARQPAR .And. Alltrim(mv_par01) >= "A550G" .And. alltrim(STR(nOpcaImp)) $ "3/4" .And. cArqPar == "2"
									BTO->BTO_SLDGP2  := nVlrAcTax 
								Else	
									BTO->BTO_SLDGPF  := nVlrAcTax  
								EndIf	
				  				
			   				ElseIf alltrim(STR(nOpcaImp)) $ "7/8" 
				   				BTO->BTO_SLDGCO  := nVlrAcTax 
			   				EndIf 	
					    EndIf   
					    
					    BTO->BTO_NIV550 := alltrim(STR(nOpcaImp))  
				
				     	If Alltrim(mv_par01) >= "A550G" .And. Alltrim(STR(nOpcaImp)) $ "34" .And. lExiARQPAR
							BTO->BTO_ARQPAR := cArqPar
						EndIf                             
				    
				    BTO->( MsUnLock() )
					BTO->(DbSkip())
				EndDo
			EndIf	
		    RestArea(aAreaBTO)
		EndIf  
		
	EndIf
	
	TelaResumo()
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se ira baixar os titulos de contestacao     					 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If nOpcaImp == 6 //.And. MV_PAR04 == 2
		SE1->(DbSetOrder(1))//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
		cSql := " SELECT SUM(BD7_VLRGLO) VLRGLO FROM "+RetSqlName("BD6")+" BD6, "+RetSqlName("BD7")+" BD7 "
		cSql += " WHERE BD7_FILIAL = '"+xFilial("BD7")+"' AND BD6_FILIAL = '"+xFilial("BD6")+"' "
		cSql += " AND BD7_FILIAL = BD6_FILIAL "
		cSql += " AND BD7_CODOPE = BD6_CODOPE "
		cSql += " AND BD7_CODLDP = BD6_CODLDP "
		cSql += " AND BD7_CODPEG = BD6_CODPEG "
		cSql += " AND BD7_NUMERO = BD6_NUMERO "
		cSql += " AND BD7_ORIMOV = BD6_ORIMOV "
	 	cSql += " AND BD7_BLOPAG <> '1'  "
	 	cSql += " AND BD7_SEQUEN = BD6_SEQUEN  "
	 	cSql += " AND BD6_GUIORI <> ' ' "
	 	cSql += " AND BD6.D_E_L_E_T_ = ' ' "
	 	cSql += " AND BD7.D_E_L_E_T_ = ' ' "
	    cSql +=	" AND BD7_SEQIMP = '"+BRJ->BRJ_CODIGO+"' "

	    cSql := ChangeQuery(cSql)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"VLRGLO",.F.,.T.)

		DbSelectArea("VLRGLO")
		If !VLRGLO->(Eof())
			If VLRGLO->VLRGLO == 0
				lCancelTit := .T.
			EndIf
		EndIf

	    VLRGLO->(DbCloseArea())

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Unimed Origem 									     					 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    If MV_PAR04 == 2
		If !Empty(BRJ->(BRJ_PREFIX+BRJ_NUMTIT+BRJ_PARCEL+BRJ_TIPTIT)) .And. lCancelTit
			If SE1->(DbSeek(xFilial("SE1")+BRJ->(BRJ_PREFIX+BRJ_NUMTIT+BRJ_PARCEL+BRJ_TIPTIT)))
					PLP550BXCA(6)
				MsgInfo("TМtulo de contestaГЦo "+BRJ->BRJ_PREFIX+" "+BRJ->BRJ_NUMTIT+" "+BRJ->BRJ_TIPTIT+" baixado por cancelamento.")
			Else
			    MsgInfo("TМtulo de contestaГЦo "+BRJ->BRJ_PREFIX+" "+BRJ->BRJ_NUMTIT+" "+BRJ->BRJ_TIPTIT+" nЦo encontrado.")
			EndIf
		EndIf

		If !Empty(BRJ->(BRJ_PRENDC+BRJ_NUMNDC+BRJ_PARNDC+BRJ_TIPNDC)) .And. lCancelTit
			If SE1->(DbSeek(xFilial("SE1")+BRJ->(BRJ_PRENDC+BRJ_NUMNDC+BRJ_PARNDC+BRJ_TIPNDC)))
					PLP550BXCA(6)
				MsgInfo("TМtulo de contestaГЦo "+BRJ->BRJ_PRENDC+" "+BRJ->BRJ_NUMNDC+" "+BRJ->BRJ_TIPNDC+" baixado por cancelamento.")
			Else
			    MsgInfo("TМtulo de contestaГЦo "+BRJ->BRJ_PRENDC+" "+BRJ->BRJ_NUMNDC+" "+BRJ->BRJ_TIPNDC+" nЦo encontrado.")
			EndIf
		EndIf
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Unimed Executora 									     				 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    If MV_PAR04 == 1
			If!Empty(BTO->(BTO_PREFIX+BTO_NUMTIT+BTO_PARCEL+BTO_TIPTIT)) .And. lCancelTit
				If SE1->(DbSeek(xFilial("SE1")+BTO->(BTO_PREFIX+BTO_NUMTIT+BTO_PARCEL+BTO_TIPTIT)))
					PLP550BXCA(6)
					MsgInfo("TМtulo de contestaГЦo "+BTO->BTO_PREFIX+" "+BTO->BTO_NUMTIT+" "+BTO->BTO_TIPTIT+" baixado por cancelamento.")
	   			Else
					MsgInfo("TМtulo de contestaГЦo "+BTO->BTO_PREFIX+" "+BTO->BTO_NUMTIT+" "+BTO->BTO_TIPTIT+" baixado por cancelamento.")
				EndIf
			EndIf
		EndIf
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return .T.
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁLerArqImp Ё Autor Ё Alexander Santos      Ё Data Ё 03.01.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Leitura do arquivo de importacao							  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function LerArqImp(cDirFile)
LOCAL nPos
LOCAL dDatGer
LOCAL aQuest  	:= {}
LOCAL aCriticas := {}
LOCAL nTotQ552 	:= 0
LOCAL nTotCob  	:= 0
LOCAL nTotReq  	:= 0
LOCAL nTotAco  	:= 0
LOCAL nTotCab  	:= 0
LOCAL nTotTra  	:= 0
Local cCodEdi   := ""
Local lFindDePa := .F.      
Local lExistB1M := PlsAliasExi("B1M")   
Local lDePara   := GetNewPar("MV_P500HDP","1") == "1" .And. mv_par04 == 2
Local lDeParaBTU := GetNewPar("MV_PLAJBTU","0") == "1"
Local aRetBTU   := {}
local lNewArray := .T.
Local cArqPar   := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Abre o arquivo															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//FT_FUSE(cDirFile)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se o arquivo esta correto para importacao						 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If FT_FUSE(cDirFile) == -1
	MsgStop("NЦo foi encontrado o arquivo " + cDirFile + CHR(13)+CHR(10) +"Favor revisar!")
	Return({})
//	Exit
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё While																  	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While !FT_FEOF()
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pega a linha															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cLinha := FT_FREADLN()
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Header																	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If SubStr(cLinha,09,03) == "551"
		cOpeDes := PLSA550GCF("R551","CD_UNI_DES") 				//SubStr( cLinha,12,04 )			//CD_UNI_DES - B2A_OPEDES
		dDatGer := PLSA550GCF("R551","DT_GERACAO")				//DT_GERACAO - B2A_DTGERA
		cNumFat := PLSA550GCF("R551",Iif(!bCodLayPLS,"NR_FATURA","NR_DOC_1_A")) 				//SubStr( cLinha,43,11 )			//NR_FATURA  - B2A_NUMTIT
		dDatEFa := Stod(PLSA550GCF("R551","DT_GERACAO")) 		//StoD( SubStr(cLinha,54,08) )	//DT_EMI_FAT - B2A_DTEMFA
		dDtVenc := Stod(PLSA550GCF("R551",Iif(!bCodLayPLS,"DT_VENC_FA","DT_VEN_DA1"))) 		//StoD( SubStr(cLinha,54,08) )	//DT_EMI_FAT - B2A_DTEMFA
		nVlrTFa := Val(PLSA550GCF("R551",Iif(!bCodLayPLS,"VL_TOT_FAT","VL_TOT_DA1")))/100  	//Val( SubStr(cLinha,62,14) )		//VL_TOT_FAT - B2A_VLTOTF
		cTpArq  := PLSA550GCF("R551","TP_ARQUIVO")				 //SubStr( cLinha,104,01 )			//TP_ARQUIVO - B2A_TPARQ
		cArqPar := PLSA550GCF("R551","TP_ARQ_PAR")
		//MV_PAR03=		tipo de arquivo 1 -Inclusao de quest /5 - Fechamento credor/6 - fechamento devedor
		//MV_PAR05=		Quem esta importando executora ou origem

		nTotCab++
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Questionamento															 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	ElseIf SubStr(cLinha,09,03) == "552"
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Cria linha na matriz													 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		AaDd(aQuest,Array(43))
		nPos := Len(aQuest)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Alimenta linha															 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aQuest[nPos,01] := PLSA550GCF("R552","NR_SEQ")
		aQuest[nPos,02] := PLSA550GCF("R552","TP_REG")
		aQuest[nPos,03] := PLSA550GCF("R552","NR_LOTE")
		aQuest[nPos,04] := PLSA550GCF("R552","RESERVADO")
		aQuest[nPos,05] := PLSA550GCF("R552","NR_NOTA")
		aQuest[nPos,06] := PLSA550GCF("R552","CD_UNI")
		aQuest[nPos,07] := PLSA550GCF("R552","ID_BENEF")
		aQuest[nPos,08] := PLSA550GCF("R552","NM_BENEF")
		aQuest[nPos,09] := Stod(PLSA550GCF("R552","DT_ATEND"))
		aQuest[nPos,10] := PLSA550GCF("R552","RESERVADO2")
		aQuest[nPos,11] := PLSA550GCF("R552","TP_TABELA")
		cCodEdi := PLSA550GCF("R552","CD_SERVICO")

	    If ExistBlock("PLPRO550")
	    	aQuest[nPos,12] := ExecBlock("PLPRO550",.F.,.F.,{BRJ->BRJ_CODIGO,cCodEdi,PLSA550GCF("R552","NR_SEQ_500")})
		Else
			lFindDePa := .F.
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё De-Para de eventos atraves da BTU                                          			                Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If lDeParaBTU
 				aRetBTU := PTUDePaBTU(aQuest[nPos,11],cCodEdi,nil,.T.,.F.)
				If len(aRetBTU) > 0
					cCodEdi   := aRetBTU[2]
					lFindDePa := .T.
				Endif
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Vou utilizar primeiramente a funcao PLDeParINT para utilizar o De/Para com vigencia                 Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  	 
			ElseIf lExistB1M .And. lDePara
				cCodEdi := PLDeParINT(nil,cCodEdi,Stod(PLSA550GCF("R552","DT_SERVICO")),@lFindDePa,"R")
		    EndIf
			If lFindDePa
				aQuest[nPos,12] := cCodEdi 	
			Else  
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Verifica se no arquivo importado possui o codigo no campo BR8_CODPSA, caso nao tenha, verificara    Ё
				//Ё  no campo BR8_CODEDI, caso encontrou, alimentara o campo com o valor do campo BR8_CODPSA.           Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
				BR8->(DbSetOrder(3))  // BR8_FILIAL + BR8_CODPSA + BR8_CODPAD
				If BR8->(MsSeek(xFilial("BR8")+cCodEdi))
					aQuest[nPos,12] := BR8->BR8_CODPSA
				ElseIf lDePara
					BR8->(DbSetOrder(5)) // BR8_FILIAL + BR8_CODEDI
					If BR8->(MsSeek(xFilial("BR8")+cCodEdi))
						aQuest[nPos,12] := BR8->BR8_CODPSA
					Endif
				Endif 
			EndIf	
        EndIf

		aQuest[nPos,13] := Val(PLSA550GCF("R552","VL_COBRADO"))/100
		aQuest[nPos,14] := Val(PLSA550GCF("R552","VL_RECONHE"))/100
		aQuest[nPos,15] := Val(PLSA550GCF("R552","VL_ACORDO"))/100
		aQuest[nPos,16] := Stod(PLSA550GCF("R552","DT_ACORDO"))
		aQuest[nPos,17] := PLSA550GCF("R552","TP_ACORDO")
		aQuest[nPos,18] := Val(Subs(PLSA550GCF("R552","QTD_COBRAD"),1,4)+"."+Subs(PLSA550GCF("R552","QTD_COBRAD"),5,4))
		aQuest[nPos,19] := PLSA550GCF("R552","DS_SERVICO")
		aQuest[nPos,20] := PLSA550GCF("R552","NR_SEQ_500")
		aQuest[nPos,21] := Val(PLSA550GCF("R552","VL_COBR_CO"))/100
		aQuest[nPos,22] := Val(PLSA550GCF("R552","VL_RECO_CO"))/100
		aQuest[nPos,23] := Val(PLSA550GCF("R552","VL_ACOR_CO"))/100
		aQuest[nPos,24] := Val(PLSA550GCF("R552","VL_COB_FI"))/100
		aQuest[nPos,25] := Val(PLSA550GCF("R552","VL_RECO_FI"))/100
		aQuest[nPos,26] := Val(PLSA550GCF("R552","VL_ACOR_FI"))/100
		aQuest[nPos,27] := Val(PLSA550GCF("R552","VL_CB_AD_S"))/100
		aQuest[nPos,28] := Val(PLSA550GCF("R552","VL_RE_AD_S"))/100
		aQuest[nPos,29] := Val(PLSA550GCF("R552","V_ACO_AD_S"))/100
		aQuest[nPos,30] := Val(PLSA550GCF("R552","V_CB_AD_CO"))/100
		aQuest[nPos,31] := Val(PLSA550GCF("R552","V_RE_AD_CO"))/100
		aQuest[nPos,32] := Val(PLSA550GCF("R552","V_ACD_A_CO"))/100
		aQuest[nPos,33] := Val(PLSA550GCF("R552","V_CB_AD_FI"))/100
		aQuest[nPos,34] := Val(PLSA550GCF("R552","V_RC_AD_FI"))/100
		aQuest[nPos,35] := Val(PLSA550GCF("R552","V_ACD_A_FI"))/100
		aQuest[nPos,36] := Val(Subs(PLSA550GCF("R552","QT_RECONH"),1,4)+"."+Subs(PLSA550GCF("R552","QT_RECONH"),5,4))

		aQuest[nPos,37] := Val(PLSA550GCF("R552","ID_PACOTE"))
		aQuest[nPos,38] := Val(PLSA550GCF("R552","CD_PACOTE"))
		aQuest[nPos,39] := Val(PLSA550GCF("R552","DT_SERVICO"))
		aQuest[nPos,40] := Val(PLSA550GCF("R552","HR_REALIZ"))

		aQuest[nPos,41] := Val(PLSA550GCF("R552","QT_ACORDAD"))
  		aQuest[nPos,42] := Val(PLSA550GCF("R552","FT_MULT_SV"))
  		aQuest[nPos,43] := PLSA550GCF("R552","NR_LOTE") //Ja utilizado tambem na posicao 05
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Motivos de questionamento												 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	ElseIf SubStr(cLinha,09,03) == "553"
		cCodMotiv    := PLSA550GCF("R553","CD_MOT_QUE")
		cDescriMotiv := PLSA550GCF("R553","DS_MOT_QUE")
        
        If MV_PAR05 == 1 //Reembolso de Anestesista     
        	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Cria linha na matriz													 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If lNewArray
				AaDd(aQuest,Array(43))
				nPos      := Len(aQuest)   
				lNewArray := .F. 
			EndIf  
		
			If Val(cCodMotiv) == 99        //ITENS NцO CONTESTADO
		  		aQuest[nPos,4] := "N"
	 		Else
		  		aQuest[nPos,4] := "S"
	   		Endif
		Else	
	
			If Val(cCodMotiv) == 99        //ITENS NцO CONTESTADO
				aQuest[nPos,37] := "N"
			Else
				aQuest[nPos,37] := "S"
			Endif
        EndIf
   		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Reembolso de anestesista												 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	ElseIf SubStr(cLinha,09,03) == "558"       
		lNewArray := .T. 
		nPos      := Len(aQuest)
	                 
		aQuest[nPos,1] := PLSA550GCF("R558","NR_SEQ_500")
    	aQuest[nPos,2] := Val(PLSA550GCF("R558","VL_RECONH"))/100
    	aQuest[nPos,3] := Val(PLSA550GCF("R558","VL_ACORDO"))/100     
    	aQuest[nPos,5] := PLSA550GCF("R558","TP_ACORDO") 
    	aQuest[nPos,6] := PLSA550GCF("R558","NR_NOTA")
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Trailler																 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	ElseIf SubStr(cLinha,09,03) == "559"
		nTotQ552 := Val(PLSA550GCF("R559","QT_TOTR552"))				//Val( SubStr(cLinha,12,05) )              	//QT_TOTR552 	- B2A_NTOTRE
		nTotCob  := Val(PLSA550GCF("R559","VL_TOT_COB"))/100			//VL_TOT_COB  	- B2A_VLTCOB
		nTotReq  := Val(PLSA550GCF("R559","VL_TOT_REQ"))/100			//VL_TOT_REQ   	- B2A_VLTREI
		nTotAco  := Val(PLSA550GCF("R559","VL_TOT_ACO"))/100			//VL_TOT_ACO  	- B2A_VLTACI
		nTotTra++
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Proximo																	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	FT_FSkip()
EndDo
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha arquivo														  	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
FT_FUSE()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return( {val(cTpArq),aQuest,aCriticas,cArqPar} )

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  ЁPLSPA550MRЁ Autor Ё Alexander Santos    Ё Data Ё 05.01.2007 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Cria uma vida para os marcados...                          Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSPA550MR()
LOCAL lRet :=	.F.
LOCAL nX   :=	0

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Executa tratamento para marcar...                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("BRJ")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Checa se esta marcado													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If IsMark("BRJ_OK",cMarcaBRJ)
	BRJ->( RecLock("BRJ",.F.) )
	BRJ->BRJ_OK := ""
	BRJ->( MsUnLock() )
Else
	For nX	:=	0	To 1 STEP 0.2
		BRJ->( RecLock("BRJ",.F.) )
		BRJ->BRJ_OK := cMarcaBRJ
		BRJ->( MsUnLock() )
		nX	 :=	1
		lRet :=	.T.
	Next
	If !lRet
		MsgAlert( OemToAnsi(STR0012) ) //"Este registro esta em uso"
	EndIf
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSP550ARQ Ё Autor Ё Alexander Santos  Ё Data Ё 05.01.2007 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Possibilita selectionar um diretorio+arquivo				  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSP550ARQ()
LOCAL cArqImp
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pega o arquivo															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cArqImp := cGetFile("*.*","Selecione o Arquivo",0,"SERVIDOR\",.T.,GETF_LOCALFLOPPY + GETF_LOCALHARD + GETF_NETWORKDRIVE) //"Selecione o Arquivo"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(cArqImp)


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma  ЁMenuDef   Ё Autor Ё Darcio R. Sporl       Ё Data Ё09/01/2007Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Utilizacao de menu Funcional                               Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   ЁArray com opcoes da rotina.                                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁParametros do array a Rotina:                               Ё╠╠
╠╠Ё          Ё1. Nome a aparecer no cabecalho                             Ё╠╠
╠╠Ё          Ё2. Nome da Rotina associada                                 Ё╠╠
╠╠Ё          Ё3. Reservado                                                Ё╠╠
╠╠Ё          Ё4. Tipo de Transa┤└o a ser efetuada:                        Ё╠╠
╠╠Ё          Ё		1 - Pesquisa e Posiciona em um Banco de Dados         Ё╠╠
╠╠Ё          Ё    2 - Simplesmente Mostra os Campos                       Ё╠╠
╠╠Ё          Ё    3 - Inclui registros no Bancos de Dados                 Ё╠╠
╠╠Ё          Ё    4 - Altera o registro corrente                          Ё╠╠
╠╠Ё          Ё    5 - Remove o registro corrente do Banco de Dados        Ё╠╠
╠╠Ё          Ё5. Nivel de acesso                                          Ё╠╠
╠╠Ё          Ё6. Habilita Menu Funcional                                  Ё╠╠
╠╠цддддддддддедддддддддддддддбдддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё   DATA   Ё Programador   ЁManutencao efetuada                         Ё╠╠
╠╠цддддддддддедддддддддддддддедддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё          Ё               Ё                                            Ё╠╠
╠╠юддддддддддадддддддддддддддадддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function MenuDef()

PRIVATE aRotina   := {	{ STR0002, 'AxPesqui'		, 0, K_Pesquisar  , 0, .F.},; //"Pesquisar"
{ STR0003, 'PLSUA550VS'		, 0, K_Visualizar , 0, Nil},; //"Visualizar"
{ STR0004, 'PLSPA550GE()'	, 0, K_Incluir    , 0, Nil},; //"Importar"
{ STR0005, 'Pl550Excluir(1,.T.)'	, 0, K_Incluir    , 0, Nil} } //"Cancelar"

Return(aRotina)


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Programa  Ё PLSA500GCF Ё Autor Ё Tulio Cesar        Ё Data Ё 17.01.2005 Ё╠╠
╠╠цдддддддддддеддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠Ё Descri┤└o Ё Retorna um determinado dado a partir do layout/arq. de trab.Ё╠╠
╠╠юдддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function PLSA550GCF(cTipReg,cDado,cSeq)
LOCAL nPos
LOCAL cRet   := ""
DEFAULT cSeq := ""

nPos := Ascan( a550Pos , {  | x | x[1] == cTipReg .And. (x[2] == cDado .or. alltrim(x[6]) == alltrim(cSeq)) } )
If nPos > 0
	cRet := Subs(clinha,a550Pos[nPos,3],(a550Pos[nPos,4]-a550Pos[nPos,3])+1)
Else
	cRet :=""
Endif

Return(cRet)

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Programa  Ё MonLayout  Ё Autor Ё Tulio Cesar        Ё Data Ё 17.01.2005 Ё╠╠
╠╠цдддддддддддеддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠Ё Descri┤└o Ё Monta matriz de apoio com todos os layouts do respectivo EDIЁ╠╠
╠╠юдддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function MonLayout(cLayPLS)

bCodLayPLS := cLayPLS >= "5.0a"

DE1->(DbSetOrder(1))
If DE1->(MsSeek(xFilial("DE1")+cLayPLS))
	While ! DE1->(Eof()) .And. DE1->DE1_FILIAL == xFilial("DE1") .And. Alltrim(DE1->DE1_CODLAY) == cLayPLS
		aadd(a550Pos,{AllTrim(DE1->DE1_CODREG),AllTrim(DE1->DE1_CAMPO),Val(DE1->DE1_POSINI),Val(DE1->DE1_POSFIM), Val(DE1->DE1_POSFIM)-Val(DE1->DE1_POSINI)+1,DE1->DE1_SEQUEN})
		DE1->(DbSkip())
	Enddo
Endif

Return


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Funcao   Ё A500MARKЁ Autor Ё Thiago Machado Correa Ё Data Ё 25.10.2004 Ё╠╠
╠╠цддддддддддедддддддддадддддддадддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Marca/Desmarca todos os itens do Browse...                  Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function A550Mark(lInverte)


nRecnoBTO:=BTO->( RECNO())

BTO->(DbGoTop())
BTO->(MsSeek(xFilial("BTO")))

/*While BTO->(!Eof())
	BTO->( RecLock("BTO",.F.) )
	BTO->BTO_OK := ""
	BTO->( MsUnLock() )
	BTO->(DbSkip())
Enddo   */
LimpaBTO()

BTO->(DbGoTo(nRecnoBTO))

If lInverte
	BTO->( RecLock("BTO",.F.) )
	BTO->BTO_OK := ""
	BTO->( MsUnLock() )
	lInverte:=.F.
Else
	BTO->( RecLock("BTO",.F.) )
	BTO->BTO_OK := cMarca
	BTO->( MsUnLock() )
	lInverte:=.T.
Endif

oMark:oBrowse:Refresh()


Return

Function LimpaBTO()

cQuery := "UPDATE "+RetSqlName("BTO")+ " SET BTO_OK = ' ' WHERE BTO_FILIAL = '" + xFilial("BTO") + "' AND D_E_L_E_T_ = ' ' "

TCSQLEXEC(cQuery)

Return

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPLSA550CLO╨Autor  ЁMicrosiga           ╨ Data Ё  03/13/12   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁClonagem das guias do 550                                   ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Function PLSA550CLO(cAlias,nReg,nOpc,aFields,lMsg,aMatArq,nOpcaImp,cErros,nVlrAcServ,nVlrAcTax,cArqPar)

LOCAL cChaveGui:= &(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMERO+"+cAlias+"_ORIMOV)")
Local cChaveBe4:= &(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMERO)")
LOCAL aCabec   := {cAlias,&(cAlias+"->(DbStruct())")}
LOCAL aItens   := BD6->(DbStruct())
LOCAL aSubItens:= BD7->(DbStruct())
LOCAL nH       := 0
LOCAL nI	     := 0
LOCAL nJ	     := 0
LOCAL nL       := 0
LOCAL nM       := 0 
LOCAL nK	     := 0
LOCAL nCount   := 0 
LOCAL cNumero  := ""
LOCAL cCodOpe  := ""
LOCAL cCodLdp  := ""
LOCAL cCodPeg  := ""
LOCAL cSemGuia := ""
LOCAL cFiltAli := ""
LOCAL aDadosGuia := {}
LOCAL aLocClo  := {}
LOCAL nPosMatQrq:=0
LOCAL nFieldSeq :=BD7->(FieldPos("BD7_SEQ500"))
LOCAL nFielCodU :=BD7->(FieldPos("BD7_CODUNM"))
LOCAL lPodeImp   :=.F.
LOCAL cOpeClo	 := ""
LOCAL cLocClo 	:= ""
LOCAL cPegClo 	:= ""
LOCAL cTipGui  	:= ""
LOCAL lGuiaTotGlo:=.T.
LOCAL cFase:=""
LOCAL lTdItenGlo:=.T.
LOCAL lBloPFTOT  := GetNewPar("MV_PLSGCGP","0") == "1"
LOCAL lConsolida := GetNewPar("MV_PL550CO","0") == "1"
LOCAL nPosBLOCPA := 0
LOCAL nPosNUMTIT := 0
LOCAL nPosVLRTPF := 0
LOCAL nPosVLRPAG := 0
LOCAL lCriticou  := .F.
LOCAL lClonaBd6  := .F.
DEFAULT aFields  := nil
DEFAULT lMsg     := .T.
DEFAULT cArqPar  := ""

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё O compatibilizador tem que ter sido aplicado							 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If &(cAlias+"->(FieldPos('"+cAlias+"_GUESTO'))") == 0
	If lMsg
		Help("",1,"PLSA500013")
	Endif
	Return
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё O conteudo do parametro tem q estar na BW								 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SX5->(DbSetOrder(1))
If !SX5->(MsSeek(xFilial("SX5")+"BW"+alltrim(GetNewPar("MV_PLGUIES","123"))))
	If lMsg
		Help("",1,"PLSA500026")
	Endif
	Return
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё So posso clonar se a guia estiver pronta/faturada, desbloqueada			 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ! &(cAlias+"->"+cAlias+"_FASE") $ "3,4" .Or. &(cAlias+"->"+cAlias+"_SITUAC") <> "1" //.or. !Empty(&(cAlias+"->"+cAlias+"_GUESTO"))
	If lMsg
		Help("",1,"PLSA500014")
	Endif
	Return
Else

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Nesse momento verifica como sera importada a guia						 Ё
	//Ё MV_PAR03 = 1 Ativa/Pronta                 							     Ё
	//Ё MV_PAR03 = 2 Ativa/Faturada                                              Ё
	//Ё MV_PAR03 = 3 Ativa/Digita												 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

	If MV_PAR03=1
		cFase:="3"
	ElseIf MV_PAR03=2
	    cFase:="4"
    Else
	    cFase:="1"
    Endif

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pede confirmacao...                                                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

	cOpeClo := &(cAlias+"->("+cAlias+"_CODOPE)")                          	
	cLocClo := &(cAlias+"->("+cAlias+"_CODLDP)")
	cPegClo := &(cAlias+"->("+cAlias+"_CODPEG)")
	cTipGui := &(cAlias+"->("+cAlias+"_TIPGUI)")


	aLocClo := {.T.,cOpeClo,cLocClo,cPegClo}

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё A guia a ser estornada agora esta toda dentro deste array				 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aGuiaOri := PlGetDadGui(cChaveGui,aCabec,aItens,aSubItens,cAlias)

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Antes de realizar qualquer processo verifico a integridade do array aGuiaOri		Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nI := 1 to Len(aGuiaOri[2])
		If ( ValType(aGuiaOri[2][nI][2]) != "A" .OR. Len(aGuiaOri[2][nI][2]) <= 0 )
			cErros += "Local: " + aGuiaOri[2][nI][1][3] + CRLF
			cErros += "Rda: " + aGuiaOri[2][nI][1][42] + CRLF
			cErros += "PEG: " + aGuiaOri[2][nI][1][4] + CRLF
			cErros += "NЗmero: " + aGuiaOri[2][nI][1][5] + CRLF + CRLF
			lCriticou := .T.
		EndIf
	Next

	If lCriticou == .T.
		Return .F.
	EndIf

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Vou varrer cada evento da guia se hА glosa para ver se vai clonar		 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nI := 1 to Len(aGuiaOri[2])
		For nL := 1 to Len(aGuiaOri[2][nI][2])
	  		If Len(aGuiaOri[2][nI][2])>0 .And. (nPosSeq:=Ascan( aMatArq,{|x| Alltrim(x[20]) == Alltrim(aGuiaOri[2][nI][2][nL][BD7->(Fieldpos("BD7_SEQ500"))])} )) > 0
		  		If  alltrim(aMatArq[nPosSeq,12])== Alltrim(aGuiaOri[2][nI][2][nL][BD7->(Fieldpos("BD7_CODPRO"))])
					nPosMatQrq := Ascan( aMatArq,{|x| Alltrim(x[12]) == Alltrim(aGuiaOri[2][nI][2][nL][BD7->(Fieldpos("BD7_CODPRO"))]) .and. Alltrim(x[20]) == Alltrim(aGuiaOri[2][nI][2][nL][BD7->(Fieldpos("BD7_SEQ500"))])} )
					If nPosMatQrq > 0
						If Alltrim(aMatArq[nPosMatQrq][37])=="S" .AND. Alltrim(aMatArq[nPosMatQrq][17]) $ "01|02|13|14" //SOMENTES OS QUE FORAM GLOSADOS
							lPodeImp:=.t. // existe glosa para essa guia
						Else
							lTdItenGlo:=.F. // CASO SEJA .F. TENHA ITENS QUE NAO FORAM GLOSADOS PORTANTO NAO POSSO BLOQUEAR A GUIA ORIGINAL TODA TODA
						Endif
					Else
						Msgstop(STR0053+aGuiaOri[2][nI][2][nL][BD7->(Fieldpos("BD7_SEQ500"))]+STR0054,STR0051)
						Return(.F.)
					Endif
				Else
			
			   		cErros += "Local: " + aGuiaOri[2][nI][1][3] + CRLF
					cErros += "Rda: " + aGuiaOri[2][nI][1][42] + CRLF
					cErros += "PEG: " + aGuiaOri[2][nI][1][4] + CRLF
					cErros += "NЗmero: " + aGuiaOri[2][nI][1][5] + CRLF 
					cErros += "Procedimento: " + Alltrim(aGuiaOri[2][nI][2][1][BD7->(Fieldpos("BD7_CODPRO"))]) +CRLF
					cErros += "Divergente do informando no arquivo. Sequencia :" +Alltrim(aGuiaOri[2][nI][2][nL][BD7->(Fieldpos("BD7_SEQ500"))]) +CRLF+CRLF
				
				Endif
			Endif
		Next 	
	Next	

	If !lPodeImp
		Return(.F.)
	Endif

	Begin Transaction

	If BD6->(MsSeek(xFilial("BD6")+cChaveGui))
		While !BD6->(Eof()) .and. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == 	 xFilial("BD6")+cChaveGui

			BD6->(Reclock("BD6",.F.))
			BD6->BD6_TPESTO := '1'//nenhum
			BD6->BD6_CONCOB := '1'//sim
			BD6->BD6_CONPAG := '1'//sim
			BD6->BD6_CONMUS := '1'//sim
			BD6->BD6_CONMRD := '1'//sim
			BD6->(MsUnlock())

			BD7->(DbSetOrder(1))
			If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
				While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
					xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

					BD7->(Reclock("BD7",.F.))
					BD7->BD7_TPESTO := '1'//nenhum
					BD7->BD7_CONCOB := '1'//sim
					BD7->BD7_CONPAG := '1'//sim
					BD7->BD7_CONMUS := '1'//sim
					BD7->BD7_CONMRD := '1'//sim
					BD7->(MsUnlock())

					BD7->(DbSkip())
				Enddo
			Endif
			BD6->(DbSkip())
		Enddo
	Endif

	cCodOpe  := &(cAlias+"->"+cAlias+"_CODOPE")
	cCodLdp  := &(cAlias+"->"+cAlias+"_CODLDP")
	cCodPeg  := &(cAlias+"->"+cAlias+"_CODPEG")
	cSemGuia := cCodOpe+cCodLdp+cCodPeg
	nH       := PLSAbreSem(cSemGuia+".SMF")

	BCI->(DbSetOrder(1))
	BCI->(MsSeek(xFilial("BCI")+&(cAlias+"->"+cAlias+"_CODOPE")+&(cAlias+"->"+cAlias+"_CODLDP")+&(cAlias+"->"+cAlias+"_CODPEG")))
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Busco o proximo numero da guia											 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If FindFunction("TcSqlFilter()")//teoricamente sempre tem q entrar aqui
		cFiltAli := &(cAlias+"->(TcSqlFilter())")
	Else
		cFiltAli := RetFiltro(cAlias,"BCI")
	Endif
	&(cAlias+"->(DbClearFilter())")

	cNumero  := PLSA500NUM(cAlias,aLocClo[2],aLocClo[3],aLocClo[4])


	AaDd(aResumo,{&(cAlias+"->"+cAlias+"_CODPEG"),&(cAlias+"->"+cAlias+"_NUMERO"),cNumero,&(cAlias+"->"+cAlias+"_CODLDP"),"IMPORTADA"})

	DbSelectArea(aCabec[1])
	Reclock(aCabec[1],.F.)
	&(aCabec[1]+"_GUESTO") := aLocClo[2]+aLocClo[3]+aLocClo[4]+cNumero+&(cAlias+"->"+cAlias+"_ORIMOV")
	&(aCabec[1]+"_ESTORI") := '1'
	MsUnlock()
	/*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Removido, pois ele excluia guias que acabaram de ser clonadas			 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
  	If nOpcaImp == 5 .AND. MV_PAR04 = 1 //importando o tipo 5 executora
  		Pl550Excluir(2,.F.) //exclui as guias clonadas para ficar somente a do tipo 5
	Endif */ 

	Reclock(aCabec[1],.T.)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Gravo o cabecalho da guia												 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nI := 1 to Len(aGuiaOri[2])
		If Len(aGuiaOri[2][nI][2])>0
			For nL := 1 to Len(aGuiaOri[2][nI][2])	
				If  Ascan( aMatArq,{|x| Alltrim(x[12]) == Alltrim(aGuiaOri[2][nI][2][nL][BD7->(Fieldpos("BD7_CODPRO"))]) .and. Alltrim(x[20]) == Alltrim(aGuiaOri[2][nI][2][nL][BD7->(Fieldpos("BD7_SEQ500"))])} ) > 0
					nPosMatQrq := Ascan( aMatArq,{|x| Alltrim(x[12]) == Alltrim(aGuiaOri[2][nI][2][nL][BD7->(Fieldpos("BD7_CODPRO"))]) .and. Alltrim(x[20]) == Alltrim(aGuiaOri[2][nI][2][nL][BD7->(Fieldpos("BD7_SEQ500"))])} )
					If nPosMatQrq > 0
						If Alltrim(aMatArq[nPosMatQrq][37]) == "S" .AND. Alltrim(aMatArq[nPosMatQrq][17]) $ "01|02|13|14"
							For nCount := 1 to Len(aCabec[2])
								cCampo  := aCabec[2][nCount][1]
								cAliCp  := subs(cCampo,1,3)
			
								If cAliCp+"_CODOPE" == alltrim(cCampo)
									&cCampo := aLocClo[2]
								ElseIf cAliCp+"_CODLDP" == alltrim(cCampo)
									&cCampo := aLocClo[3]
								ElseIf cAliCp+"_CODPEG" == alltrim(cCampo)
									&cCampo := aLocClo[4]
								ElseIf cAliCp+"_NUMERO" == alltrim(cCampo)
									&cCampo := cNumero
								ElseIf cAliCp+"_FASE" == alltrim(cCampo)
									&cCampo := cFase
								ElseIf cAliCp+"_GUESTO" == alltrim(cCampo)
									&cCampo := cChaveGui
								ElseIf cAliCp+"_ESTORI" == alltrim(cCampo)
									&cCampo := '0'
								ElseIf cAliCp+"_GUIORI" == alltrim(cCampo)
									&cCampo := cChaveGui
								ElseIf Des550Field(cAliCp,cCampo)
									loop
								Else
									&cCampo := aGuiaOri[1][nCount]
								Endif
							Next
						EndIf
					EndIf
				EndIf
			Next
		EndIf
	Next	
	MsUnlock()

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Vou varrer cada evento da guia											 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nI := 1 to Len(aGuiaOri[2])
		lClonaBd6 := .F.
		For nL := 1 to Len(aGuiaOri[2][nI][2])
			If  Len(aGuiaOri[2][nI][2])>0 .And. Ascan( aMatArq,{|x| Alltrim(x[12]) == Alltrim(aGuiaOri[2][nI][2][nL][BD7->(Fieldpos("BD7_CODPRO"))]) .and. Alltrim(x[20]) == Alltrim(aGuiaOri[2][nI][2][nL][BD7->(Fieldpos("BD7_SEQ500"))])} ) > 0
				nPosMatQrq := Ascan( aMatArq,{|x| Alltrim(x[12]) == Alltrim(aGuiaOri[2][nI][2][nL][BD7->(Fieldpos("BD7_CODPRO"))]) .and. Alltrim(x[20]) == Alltrim(aGuiaOri[2][nI][2][nL][BD7->(Fieldpos("BD7_SEQ500"))])} )
				If nPosMatQrq > 0
					If aGuiaOri[2][nI][1][BD6->(Fieldpos("BD6_VLRGLO"))] > 0 .or. alltrim(STR(nOpcaImp)) $ '3|4|5|6|7|8' .or. MV_PAR04=1   // importaГУa tipo 5 e 6 nao tem glosa /MV_PAR04=1 И o retorno do a550 tipo 1 da origem...  
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Alltrim(aMatArq[nPosMatQrq][37])=="S" --> SOMENTES OS QUE FORAM GLOSADOS Ё
						//Ё																			 Ё
						//Ё	Alltrim(aMatArq[nPosMatQrq][17]) $ "01|02|13|14" 						 Ё              
						//Ё	So posso clonar quando o Reg R552-Seq 017 - TP_ACORDO for 01,02,13 e 14  Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If Alltrim(aMatArq[nPosMatQrq][37]) == "S" .AND. Alltrim(aMatArq[nPosMatQrq][17]) $ "01|02|13|14"
							lClonaBd6 := .T.
							exit
						Endif
					Endif
				Else
					Msgstop(STR0053+aGuiaOri[2][nI][2][nL][BD7->(Fieldpos("BD7_SEQ500"))]+STR0054,STR0051)
					DisarmTransaction()
					Return(.F.)
				Endif
			Endif
		Next
		If lClonaBd6
			nPosBLOCPA := Ascan(aItens,{|x|x[1] == "BD6_BLOCPA"})
			nPosNUMTIT := Ascan(aItens,{|x|x[1] == "BD6_NUMTIT"})
			nPosVLRTPF := Ascan(aItens,{|x|x[1] == "BD6_VLRTPF"})
			nPosVLRPAG := Ascan(aItens,{|x|x[1] == "BD6_VLRPAG"})
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Gravo o cabecalho do evento												 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			DbSelectArea("BD6")
			Reclock("BD6",.T.)
			For nK := 1 to Len(aItens)
				cCampo  := aItens[nK][1]
				cAliCp  := subs(cCampo,1,3)
				If cAliCp+"_CODOPE" == alltrim(cCampo)
					&cCampo := aLocClo[2]
				ElseIf cAliCp+"_CODLDP" == alltrim(cCampo)
					&cCampo := aLocClo[3]
				ElseIf cAliCp+"_CODPEG" == alltrim(cCampo)
					&cCampo := aLocClo[4]
				ElseIf cAliCp+"_NUMERO" == alltrim(cCampo)
					&cCampo := cNumero
				ElseIf cAliCp+"_FASE" == alltrim(cCampo)
					&cCampo := cFase
				ElseIf cAliCp+"_TPESTO" == alltrim(cCampo)
					&cCampo := "1"
				ElseIf cAliCp+"_GUESTO" == alltrim(cCampo)
					&cCampo := cChaveGui
				ElseIf cAliCp+"_CONCOB" == alltrim(cCampo)
					&cCampo := '1'
				ElseIf cAliCp+"_CONPAG" == alltrim(cCampo)
					&cCampo := '0'
				ElseIf cAliCp+"_CONMUS" == alltrim(cCampo)
					&cCampo := '0'
				ElseIf cAliCp+"_CONMRD" == alltrim(cCampo)
					&cCampo := '0'
				ElseIf cAliCp+"_QTDAPR" == alltrim(cCampo)
					&cCampo := aMatArq[nPosMatQrq,18]
				ElseIf cAliCp+"_QTDPRO" == alltrim(cCampo)
					&cCampo := aMatArq[nPosMatQrq,36]
				ElseIf cAliCp+"_BLOPAG" == alltrim(cCampo)
					&cCampo := "0"
				ElseIf cAliCp+"_MOTBPG" == alltrim(cCampo)
					&cCampo := ""
				ElseIf cAliCp+"_DESBPG" == alltrim(cCampo)
					&cCampo := ""
				ElseIf cAliCp+"_SITUAC" == alltrim(cCampo)
					&cCampo := "1"
				ElseIf cAliCp+"_GUIORI" == alltrim(cCampo)
					&cCampo := cChaveGui
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё BLOCPA tem tratamento diferenciado para definir coparticipacao			 Ё
		   		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				ElseIf cAliCp+"_BLOCPA" == alltrim(cCampo)
					If lConsolida .And. !MV_PAR04 == 1
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Guia foi glosada integralmente (BLOCPA = SIM com MV_PLSGCGP ativado), mas na Ё
						//Ё nova negociacao tem valor de pagamento.                                      Ё
						//Ё Guia Original | BLOCPA - SIM   	 										     Ё
						//Ё Guia Clonada  | BLOCPA - NAO  												 Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If (aGuiaOri[2][nI][1][nPosBLOCPA] == "1") .And. lBloPFTOT .And. (aGuiaOri[2][nI][1][nPosVLRPAG] == 0)
							&cCampo := "0"
					   		nVLRTPF := aGuiaOri[2][nI][1][nPosVLRTPF]
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   			//Ё Guia original com o BLOCPA 'NAO' e NUMTIT Vazio. Esta apta a cobranca,       Ё
			   			//Ё Devemos bloquear a original e cobrar a guia clonada.   					     Ё
		  				//Ё Guia Original | BLOCPA - SIM   	 										     Ё
	 					//Ё Guia Clonada  | BLOCPA - NAO  												 Ё
		   				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		  				ElseIf (aGuiaOri[2][nI][1][nPosBLOCPA] <> "1") .And. Empty(aGuiaOri[2][nI][1][nPosNUMTIT])
			   				&cCampo := "0"
							nVLRTPF := aGuiaOri[2][nI][1][nPosVLRTPF]
			 			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			 			//Ё Guia original com o BLOCPA 'NAO' e NUMTIT Preenchido. Guia original ja foi   Ё
			 			//Ё cobrada. Guia original contina como apta a cobranca e bloqueamos o clone     Ё
						//Ё Guia Original | BLOCPA - NAO   	 										     Ё
			 			//Ё Guia Clonada  | BLOCPA - SIM  												 Ё
			 			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						ElseIf (aGuiaOri[2][nI][1][nPosBLOCPA] <> "1") .And. !Empty(aGuiaOri[2][nI][1][nPosNUMTIT])
			 				&cCampo := "1"
			 			Else
			 			 	&cCampo := "0"
			 			EndIf
                    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Guia Executora mantenho os mesmos valores                     			 Ё
			   		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды    
					ElseIf MV_PAR04 == 1//Unimed Origem
						&cCampo := aGuiaOri[2][nI][1][nK]
		            Else
		            	&cCampo := "0"
		            EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё VLRTPF tem tratamento diferenciado para definir coparticipacao			 Ё
		   		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   	ElseIf cAliCp+"_VLRTPF" == alltrim(cCampo)
			   		If lConsolida .And. !MV_PAR04 == 1
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Guia foi glosada integralmente (BLOCPA = SIM com MV_PLSGCGP ativado), mas na Ё
						//Ё nova negociacao tem valor de pagamento.                                      Ё
						//Ё - Copia valor de pagamento     	 										     Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If (aGuiaOri[2][nI][1][nPosBLOCPA] == "1") .And. lBloPFTOT  .And. (aGuiaOri[2][nI][1][nPosVLRPAG] == 0)
					   		&cCampo := aGuiaOri[2][nI][1][nPosVLRTPF]
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   			//Ё Guia original com o BLOCPA 'NAO' e NUMTIT Vazio. Esta apta a cobranca,       Ё
			   			//Ё Devemos bloquear a original e cobrar a guia clonada.   					     Ё
		  				//Ё - Copia valor de pagamento   	 										     Ё
	 					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		  				ElseIf (aGuiaOri[2][nI][1][nPosBLOCPA] <> "1") .And. Empty(aGuiaOri[2][nI][1][nPosNUMTIT])
			   				&cCampo := aGuiaOri[2][nI][1][nPosVLRTPF]
			 			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			 			//Ё Guia original com o BLOCPA 'NAO' e NUMTIT Preenchido. Guia original ja foi   Ё
			 			//Ё cobrada. Guia original contina como apta a cobranca e bloqueamos o clone     Ё
						//Ё - Nao copia valor de pagamento      									     Ё
			 			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						ElseIf (aGuiaOri[2][nI][1][nPosBLOCPA] <> "1") .And. !Empty(aGuiaOri[2][nI][1][nPosNUMTIT])
			 				&cCampo := 0
	                    Else
	                    	&cCampo := 0
	                    EndIf
                	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Guia Executora mantenho os mesmos valores                     			 Ё
			   		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды    
					ElseIf MV_PAR04 == 1//Unimed Origem
						&cCampo := aGuiaOri[2][nI][1][nK]
					Else
						&cCampo := 0
					EndIf

				ElseIf Des550Field(cAliCp,cCampo)
					loop
				Else
					&cCampo := aGuiaOri[2][nI][1][nK]
				Endif
			Next
			MsUnlock()
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Vou gravar cada unidade deste evento									 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			For nJ := 1 to Len(aGuiaOri[2][nI][2])

				nPosBD7:=Ascan( aMatArq,{|x| x[20] == Alltrim(aGuiaOri[2][nI][2][nJ][nFieldSeq]) } )

				DbSelectArea("BD7")
				Reclock("BD7",.T.)
				For nK := 1 to Len(aSubItens)
					cCampo  := aSubItens[nK][1]
					cAliCp  := subs(cCampo,1,3)
					If cAliCp+"_CODOPE" == alltrim(cCampo)
						&cCampo := aLocClo[2]
					ElseIf cAliCp+"_CODLDP" == alltrim(cCampo)
						&cCampo := aLocClo[3]
					ElseIf cAliCp+"_CODPEG" == alltrim(cCampo)
						&cCampo := aLocClo[4]
					ElseIf cAliCp+"_NUMERO" == alltrim(cCampo)
						&cCampo := cNumero
					ElseIf cAliCp+"_FASE" == alltrim(cCampo)
						&cCampo := cFase
					ElseIf cAliCp+"_GUESTO" == alltrim(cCampo)
						&cCampo := cChaveGui
					ElseIf cAliCp+"_TPESTO" == alltrim(cCampo)
						&cCampo := "1"
					ElseIf cAliCp+"_CONCOB" == alltrim(cCampo)
						&cCampo := '0'
					ElseIf cAliCp+"_CONPAG" == alltrim(cCampo)
						&cCampo := '0'
					ElseIf cAliCp+"_CONMUS" == alltrim(cCampo)
						&cCampo := '0'
					ElseIf cAliCp+"_CONMRD" == alltrim(cCampo)
						&cCampo := '0'
					ElseIf cAliCp+"_BLOPAG" == alltrim(cCampo)
						&cCampo := '0'
					ElseIf cAliCp+"_SITUAC" == alltrim(cCampo)
						&cCampo := '1'

					ElseIf cAliCp+"_VLRGLO" == alltrim(cCampo) .And. nPosBD7 > 0
                   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Unimed Origem        								                	 Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
                        If MV_PAR04 == 2//Unimed Origem
							If aGuiaOri[2][nI][2][nJ][nFielCodU] =="FIL"
							    &cCampo := aMatArq[nPosBD7,26]+aMatArq[nPosBD7,35]
							ElseIf aGuiaOri[2][nI][2][nJ][nFielCodU] $ "COP|COR"
								&cCampo := aMatArq[nPosBD7,23]+aMatArq[nPosBD7,32]
							Else
								&cCampo := aMatArq[nPosBD7,15]+aMatArq[nPosBD7,29]
							Endif
                  		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Unimed Executora                     									 Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
                        Else
                        	If aGuiaOri[2][nI][2][nJ][nFielCodU] =="FIL"
							    &cCampo := (aMatArq[nPosBD7,24] - aMatArq[nPosBD7,25]) + (aMatArq[nPosBD7,33] - aMatArq[nPosBD7,34])
							ElseIf aGuiaOri[2][nI][2][nJ][nFielCodU] $ "COP|COR"
								&cCampo := (aMatArq[nPosBD7,21] - aMatArq[nPosBD7,22]) + (aMatArq[nPosBD7,30] - aMatArq[nPosBD7,31])
							Else
								&cCampo := (aMatArq[nPosBD7,13] - aMatArq[nPosBD7,14]) + (aMatArq[nPosBD7,27] - aMatArq[nPosBD7,28])
							Endif
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Vou somar os valores acordados        									 Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							nVlrAcServ += aMatArq[nPosBD7,15] + aMatArq[nPosBD7,23] + aMatArq[nPosBD7,26]
											
							nVlrAcTax  += aMatArq[nPosBD7,29] + aMatArq[nPosBD7,32] + aMatArq[nPosBD7,35]			

                       EndIf
					ElseIf cAliCp+"_VLRPAG" == alltrim(cCampo) .And. nPosBD7 > 0

						If aGuiaOri[2][nI][2][nJ][nFielCodU] =="FIL"
						    &cCampo := aMatArq[nPosBD7,25]+aMatArq[nPosBD7,34]
						ElseIf aGuiaOri[2][nI][2][nJ][nFielCodU] $ "COP|COR"
							&cCampo := aMatArq[nPosBD7,22]+aMatArq[nPosBD7,31]
						Else
							&cCampo := aMatArq[nPosBD7,14]+aMatArq[nPosBD7,28]
						Endif

					ElseIf cAliCp+"_VLTXPG" == alltrim(cCampo) .And. nPosBD7 > 0

						If aGuiaOri[2][nI][2][nJ][nFielCodU] =="FIL"
						    &cCampo := aMatArq[nPosBD7,34]
						ElseIf aGuiaOri[2][nI][2][nJ][nFielCodU] $ "COP|COR"
							&cCampo := aMatArq[nPosBD7,31]
						Else
							&cCampo := aMatArq[nPosBD7,28]
						Endif
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   			//Ё VLRTPF tem tratamento diferenciado para definir coparticipacao			 Ё
	   				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				   	ElseIf cAliCp+"_VLRTPF" == alltrim(cCampo) .And. lConsolida
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Guia foi glosada integralmente (BLOCPA = SIM), mas na nova negociacao        Ё
						//Ё tem valor de pagamento.                                                      Ё
						//Ё - Copia valor de pagamento     	 										     Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If (aGuiaOri[2][nI][1][nPosBLOCPA] == "1") // .And. (nVlrPag > 0) .And. (aGuiaOri[2][nI][1][nPosVLRPAG] == 0)
					   		&cCampo := aGuiaOri[2][nI][1][nPosVLRTPF]
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   			//Ё Guia original com o BLOCPA 'NAO' e NUMTIT Vazio. Esta apta a cobranca,       Ё
			   			//Ё Devemos bloquear a original e cobrar a guia clonada.   					     Ё
		  				//Ё - Copia valor de pagamento   	 										     Ё
	 					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		  				ElseIf (aGuiaOri[2][nI][1][nPosBLOCPA] <> "1") .And. Empty(aGuiaOri[2][nI][1][nPosNUMTIT])
			   				&cCampo := aGuiaOri[2][nI][1][nPosVLRTPF]
			 			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			 			//Ё Guia original com o BLOCPA 'NAO' e NUMTIT Preenchido. Guia original ja foi   Ё
			 			//Ё cobrada. Guia original contina como apta a cobranca e bloqueamos o clone     Ё
						//Ё - Nao copia valor de pagamento      									     Ё
			 			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						ElseIf (aGuiaOri[2][nI][1][nPosBLOCPA] <> "1") .And. !Empty(aGuiaOri[2][nI][1][nPosNUMTIT])
			 				&cCampo := 0
						EndIf

					ElseIf Des550Field(cAliCp,cCampo)
						loop


						/* referencia
						BD7->BD7_VLRAPR  13
						BD7->BD7_VLRPAG  14
						BD6->BD6_QTDAPR	 18 x
						BD7->BD7_VLRAPR  19
						BD7->BD7_VLRAPR	 21
						BD7->BD7_VLRPAG  22
						BD7->BD7_VLRAPR  25
						BD7->BD7_VLRPAG  26
						BD7->BD7_VTXPAP  28
						BD7->BD7_VLTXPG  29
						BD7->BD7_VTXPAP  31
						BD7->BD7_VLTXPG  32
						BD7->BD7_VLTXPG  35
						BD6->BD6_QTDPRO  37 x
						*/

					Else

						&cCampo := aGuiaOri[2][nI][2][nJ][nK]
					Endif
				Next
				MsUnlock()
			Next
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Atualiza BD6_VLRPAG e BD6_VLRGLO    									 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			nVlrGlo := 0
			nVlrPag := 0
			BD7->(DbSetOrder(1))//BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODUNM
			If BD7->(DbSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
				While xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN) == ;
					xFilial("BD7")+BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) .And. !BD7->(Eof())
					nVlrGlo += BD7->BD7_VLRGLO
					nVlrPag += BD7->BD7_VLRPAG
					BD7->(DbSkip())
				EndDo
			EndIf
			DbSelectArea("BD6")
			Reclock("BD6",.F.)
			BD6->BD6_VLRGLO := nVlrGlo
			BD6->BD6_VLRPAG := nVlrPag
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Atualiza BD6_VLRTPF, BD6_BLOCPA e BD7_VLRTPF se nao houver valor de pagamentoЁ
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If lBloPFTOT .And. lConsolida .And. nVlrPag == 0
				BD6->BD6_VLRTPF := 0
		  		BD6->BD6_BLOCPA := "1"
		  		If BD7->(DbSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			 		While xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN) == ;
					xFilial("BD7")+BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) .And. !BD7->(Eof())

					Reclock("BD7",.F.)
					BD7->BD7_VLRTPF := 0
					BD7->(MsUnlock())

					BD7->(DbSkip())
			   		EndDo
		  		EndIf
			EndIf
			BD6->(MsUnlock())	
		EndIf	
	Next	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualiza BD5_VLRPAG e BD5_VLRGLO    									 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nVlrGlo := 0
	nVlrPag := 0
	BD6->(DbSetOrder(1))//BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO
	If BD6->(DbSeek(xFilial("BD6")+BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV)))
		While xFilial("BD5")+BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV) ==  ;
		      xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) .And. !BD6->(Eof())

   		      nVlrGlo += BD6->BD6_VLRGLO
			  nVlrPag += BD6->BD6_VLRPAG
			  BD6->(DbSkip())
		EndDo
	EndIf

	If cAlias="BD5"
		DbSelectArea("BD5")
		Reclock("BD5",.F.)
		BD5->BD5_VLRGLO := nVlrGlo
		BD5->BD5_VLRPAG := nVlrPag
		BD5->(MsUnlock())
	Else
		DbSelectArea("BE4")
		Reclock("BE4",.F.)
		BE4->BE4_VLRGLO := nVlrGlo
		BE4->BE4_VLRPAG := nVlrPag
		BE4->(MsUnlock())
	EndIf

	PLSFechaSem(nH,cSemGuia+".SMF")

	If cAlias="BD5"
		&(cAlias+"->(DbSeek('"+xFilial(cAlias)+cChaveGui+"'))")//depois da clonagem eu deixo posicionado na guia origem
	Else
		&(cAlias+"->(DbSeek('"+xFilial(cAlias)+cChaveBE4+"'))")//depois da clonagem eu deixo posicionado na guia origem
	Endif

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Alterando a situacao da guia original                                    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

	If cAlias= "BD5"
		cChavePes  := BD5->(BD5_FILIAL+BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV)

		If BD6->(DbSeek(cChavePes))
			While !BD6->(Eof()) .AND. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)=cChavePes
				//здддддддддддддддддддддддддддддддддддддддддд©
				//Ё ******** ImportaГУa do Tipo 1 ********** Ё
				//юдддддддддддддддддддддддддддддддддддддддддды
				If nOpcaImp = 1    // importacao do tipo 1

					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁBloqueando somente os itens que foram glosados na guia originalЁ
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

					If BD7->(DbSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
						While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
							xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

							nPosMatQrq:=Ascan( aMatArq,{|x| Alltrim(x[12]) == Alltrim(BD7->BD7_CODPRO) .and. Alltrim(x[20]) == Alltrim(BD7->BD7_SEQ500)})
							If nPosMatQrq > 0
								If aMatArq[nPosMatQrq,37]=="S" .AND. Alltrim(aMatArq[nPosMatQrq][17]) $ "01|02|13|14"
									BD7->(RecLock("BD7",.F.))
									BD7->BD7_BLOPAG:="1"
									BD7->(MsUnlock())
								Endif
							Endif
							BD7->(DbSkip())
						Enddo
					Endif
					BD6->(RecLock("BD6",.F.))
					BD6->BD6_BLOPAG	:="1"
					BD6->BD6_BLOCPA	:="1"
					BD6->BD6_MOTBPG	:=cCodCritica
					BD6->BD6_DESBPG	:=cDesCritica
					BD6->(MsUnlock())
				Endif

				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁImportando Tipos de Arquivos 3,4,5,7 e 8					 Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If alltrim(STR(nOpcaImp)) $ '3|4|5|7|8'

					nPosRegOri := Ascan( aMatArq,{|x| Alltrim(x[12]) == Alltrim(BD6->BD6_CODPRO) })

					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁBloqueando somente os itens que foram glosados na guia originalЁ
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If nPosRegOri > 0 .And. BD6->BD6_VLRGLO > 0 .And. aMatArq[nPosRegOri,17] $ "01|02|13|14"

							If BD7->(DbSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
								While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
									xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
									BD7->(RecLock("BD7",.F.))

									nPosMatQrq:=Ascan( aMatArq,{|x| Alltrim(x[12]) == Alltrim(BD7->BD7_CODPRO) .and. Alltrim(x[20]) == Alltrim(BD7->BD7_SEQ500)})
									//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё lConsolida define se sistema realizara consolidacao do clone  Ё
				   					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
									If lConsolida
										If BD7->BD7_BLOPAG <> "1"
										  	BD7->BD7_MOTBLO := cCodCritica
										  	BD7->BD7_DESBLO := cDesCritica
									   	Endif

										BD7->BD7_BLOPAG := "1"
									Else
										If nPosMatQrq > 0
											//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
											//Ё Para Bloquear os itens somente clonados						  Ё
							   		   		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
									    	If Alltrim(aMatArq[nPosMatQrq][37]) == "S" .AND. Alltrim(aMatArq[nPosMatQrq][17]) $ "01|02|13|14"
												BD7->BD7_BLOPAG:="1"
												BD7->BD7_MOTBLO := cCodCritica
											 	BD7->BD7_DESBLO := cDesCritica
											Else
												BD7->BD7_BLOPAG	:=" "
									   			BD7->BD7_MOTBLO	:=" "
									   	   		BD7->BD7_DESBLO	:=" "
									   	  	EndIf
										EndIf
									EndIf
									BD7->(MsUnlock())
									BD7->(DbSkip())
								Enddo
							Endif
							BD6->(RecLock("BD6",.F.))
							//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё lConsolida define se sistema realizara consolidacao do clone  Ё
				   			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							If lConsolida
								If BD6->BD6_BLOPAG <> "1"
									BD6->BD6_MOTBPG	:=cCodCritica
									BD6->BD6_DESBPG	:=cDesCritica
								EndIf
								BD6->BD6_BLOPAG	:="1"

								If Empty(BD6->BD6_NUMTIT)//Se ja ha titulo gerado, nao altero o Status do BLOCPA
							   		If BD6->BD6_BLOCPA	<> "1"
							   			BD6->BD6_MOTBPF := cCodCritica
										BD6->BD6_DESBPF := cDesCritica
									EndIf
							   		BD6->BD6_BLOCPA	:= "1"
							   	EndIf
						    Else
						    	If nPosMatQrq > 0
									//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё Para Bloquear os itens somente clonados						  Ё
					   		   		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							    	If Alltrim(aMatArq[nPosMatQrq][37]) == "S" .AND. Alltrim(aMatArq[nPosMatQrq][17]) $ "01|02|13|14"
								    	BD6->BD6_BLOPAG	:="1"
									   	BD6->BD6_BLOCPA	:="1"
								   		BD6->BD6_MOTBPG	:=cCodCritica
								   		BD6->BD6_DESBPG	:=cDesCritica
								   	EndIf
								 EndIf
								/*   	Else
										BD6->BD6_BLOPAG	:=" "
									   	BD6->BD6_BLOCPA	:=" "
								   		BD6->BD6_MOTBPG	:=" "
								   		BD6->BD6_DESBPG	:=" "
								   	EndIf
								Else
							   		BD6->BD6_BLOPAG	:="1"
									BD6->BD6_BLOCPA	:="1"
								   	BD6->BD6_MOTBPG	:=cCodCritica
								   	BD6->BD6_DESBPG	:=cDesCritica
								EndIf	*/
						    EndIf
							BD6->(MsUnlock())
						Else
							lGuiaTotGlo:=.F.
						Endif
				Endif

				BD6->(DbSkip())
			Enddo
		Endif

	Else

		cChavePes  := BE4->(BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_ORIMOV)

		If BD6->(DbSeek(cChavePes))
			While !BD6->(Eof()) .AND. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)=cChavePes

				//здддддддддддддддддддддддддддддддддддддддддд©
				//Ё ******** ImportaГУa do Tipo 1 ********** Ё
				//юдддддддддддддддддддддддддддддддддддддддддды
				If nOpcaImp = 1    // importacao do tipo 1
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁBloqueando somente os itens que foram glosados na guia originalЁ
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If BD6->BD6_VLRGLO > 0
						If BD7->(DbSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
							While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
								xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
								nPosMatQrq:=Ascan( aMatArq,{|x| x[12] == BD7->BD7_CODPRO .and. x[20] == BD7->BD7_SEQ500})

								If nPosMatQrq > 0
									If aMatArq[nPosMatQrq,37]="S" .AND. Alltrim(aMatArq[nPosMatQrq][17]) $ "01|02|13|14"
										BD7->(RecLock("BD7",.F.))
										BD7->BD7_BLOPAG:="1"
										BD7->(MsUnlock())
									EndIf
								Endif
								BD7->(DbSkip())
							Enddo
						Endif
						BD6->(RecLock("BD6",.F.))
						BD6->BD6_BLOPAG:="1"
						BD6->BD6_BLOCPA:="1"
						BD6->BD6_MOTBPG	:=cCodCritica
						BD6->BD6_DESBPG	:=cDesCritica
						BD6->(MsUnlock())
					Else
						lGuiaTotGlo:=.F.
					Endif
				Endif

				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁImportando Tipos de Arquivos 3,4,5,7 e 8						  Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If alltrim(STR(nOpcaImp)) $ '3|4|5|7|8'
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁBloqueando somente os itens que foram glosados na guia originalЁ
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If BD6->BD6_VLRGLO > 0
						If BD7->(DbSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
							While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
								xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
								BD7->(RecLock("BD7",.F.))

								nPosMatQrq:=Ascan( aMatArq,{|x| Alltrim(x[12]) == Alltrim(BD7->BD7_CODPRO) .and. Alltrim(x[20]) == Alltrim(BD7->BD7_SEQ500)})
								//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё lConsolida define se sistema realizara consolidacao do clone  Ё
				   				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
								If lConsolida
									If Empty(BD6->BD6_NUMTIT)
								   		If BD7->BD7_BLOPAG <> "1"
											BD7->BD7_MOTBLO := cCodCritica
									 		BD7->BD7_DESBLO := cDesCritica
								   		Endif
										BD7->BD7_BLOPAG := "1"
									EndIf
								Else
									If nPosMatQrq > 0
										//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
										//Ё Para Bloquear os itens somente clonados						  Ё
							   		   	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
									    If Alltrim(aMatArq[nPosMatQrq][37]) == "S" .AND. Alltrim(aMatArq[nPosMatQrq][17]) $ "01|02|13|14"
											BD7->BD7_BLOPAG:="1"
											BD7->BD7_MOTBLO := cCodCritica
										 	BD7->BD7_DESBLO := cDesCritica
										Else
											BD7->BD7_BLOPAG	:=" "
									   		BD7->BD7_MOTBLO	:=" "
									   		BD7->BD7_DESBLO	:=" "
									   	EndIf
									EndIf
								EndIf
								BD7->(MsUnlock())
								BD7->(DbSkip())
							Enddo
						Endif
						BD6->(RecLock("BD6",.F.))
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё lConsolida define se sistema realizara consolidacao do clone  Ё
	   					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If lConsolida
							If BD6->BD6_BLOPAG <> "1"
								BD6->BD6_MOTBPG	:=cCodCritica
								BD6->BD6_DESBPG	:=cDesCritica
							EndIf
							BD6->BD6_BLOPAG := "1"

							If Empty(BD6->BD6_NUMTIT)//Se ja ha titulo gerado, nao altero o Status do BLOCPA
								If BD6->BD6_BLOCPA <> "1"
									BD6->BD6_MOTBPF	:= cCodCritica
									BD6->BD6_DESBPF	:= cDesCritica
								EndIf
								BD6->BD6_BLOCPA := "1"
							EndIf
					    Else
						    If nPosMatQrq > 0
								//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Para Bloquear os itens somente clonados						  Ё
					   			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							   	If Alltrim(aMatArq[nPosMatQrq][37]) == "S" .AND. Alltrim(aMatArq[nPosMatQrq][17]) $ "01|02|13|14"
							    	BD6->BD6_BLOPAG	:="1"
								   	BD6->BD6_BLOCPA	:="1"
							   		BD6->BD6_MOTBPG	:=cCodCritica
							   		BD6->BD6_DESBPG	:=cDesCritica
							   	EndIf
							EndIf
					    EndIf
						BD6->(MsUnlock())
					Else
						lGuiaTotGlo:=.F.
					Endif
				Endif

				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁImportando Tipo 1- Inclusao Question para Unimed 2-Origem 	  Ё
				//Ё MV_PAR04= 1-Executora ou 2-Origem  						 	  Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If(nOpcaImp == 1 .And. MV_PAR04 ==2)

					If BD7->(DbSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
						While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
							xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
							BD7->(RecLock("BD7",.F.))
							BD7->BD7_BLOPAG:="1"
							BD7->(MsUnlock())
							BD7->(DbSkip())
						Enddo
					Endif
					BD6->(RecLock("BD6",.F.))
					BD6->BD6_BLOPAG:="1"
					BD6->BD6_BLOCPA:="1"
					BD6->BD6_MOTBPG	:=cCodCritica
					BD6->BD6_DESBPG	:=cDesCritica
					BD6->(MsUnlock())
				Endif

				BD6->(DbSkip())
			Enddo
		Endif
	Endif


	//здддддддддддддддддддддддддддддддддддддддддд©
	//Ё Unimed Origem - Retornado pelo BRJ		 Ё
	//юдддддддддддддддддддддддддддддддддддддддддды
	If MV_PAR04 == 2 // 2-Origem
		BRJ->(RecLock("BRJ",.F.))
		BRJ->BRJ_NIV550 := cTpArq
		
		//Campos de faturamento parcial 1 e 2 - Versao 7.0
		If Alltrim(mv_par01) >= "A550G" .And. Alltrim(STR(nOpcaImp)) $ "34" .And. BRJ->(FieldPos("BRJ_ARQPAR")) > 0 
			BRJ->BRJ_ARQPAR := cArqPar
		EndIf                                 
		
		BRJ->(MsUnLock())
	Endif

	/* - Avaliar este trecho ???
	If nOpcaImp == 6 .And. MV_PAR04 == 2
		BRJ->(RecLock("BRJ",.F.))
		BRJ->BRJ_NIV550 := cTpArq
		BRJ->(MsUnLock())
	Endif */

	End Transaction


	If !Empty(cFiltAli)
		DbSelectArea(cAlias)
		DbSetFilter({||&cFiltAli},cFiltAli)
	Endif
Endif


Return(.T.)



/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁDes550FieldЁ Autor Ё Daher		        | Data Ё 08.12.05 Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao ЁDado um campo, retorno se ele deve ser desconsiderado		  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
/*/
STATIC Function Des550Field(cAliCp,cCampo)
LOCAL lRet    := .F.
LOCAL aFields := {"_DTGRCP","_INTFAT","_STAFAT","_NUMFAT","_OPEFAT","_NUMSE1",;
"_SEQPF","_PERCEN","_VLRTPF","_VLRPAG",; //"_NUMLOT","_OPELOT" - foram removidos, pois preciso desta informacao para constar no Sinistro
"_PERPF"}
LOCAL nI	  := 0

For nI:= 1 to Len(aFields)
	If cAliCp+aFields[nI] == alltrim(cCampo)
		lRet := .T.
		exit
	Endif
Next

Return lRet


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Programa  Ё A1100CriaX1Ё Autor Ё                    Ё Data Ё 07.10.2011 Ё╠╠
╠╠цдддддддддддеддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠Ё Descri┤└o Ё Cria grupo de perguntas.                                    Ё╠╠
╠╠юдддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function CriaSX1(cPerg)
Local lAjusta := .F.

If SX1->(Dbseek(cPerg+'06'))

	If Alltrim(SX1->X1_PERGUNT) <> "Ree.Ane. Prest/Benef"
		SX1->(DbGoTop())
		If SX1->(Dbseek(cPerg))
			While !Eof() .And. Alltrim(SX1->X1_GRUPO) == Alltrim(cPerg)
				SX1->(RecLock("SX1",.F.))
				SX1->(DbDelete())
				SX1->(MsUnLock())
				SX1->(Dbskip())
			Enddo
		Endif   
		lAjusta := .T.
	EndIf	
Else
	lAjusta := .T.
EndIf

If lAjusta 
	PutSx1(cPerg,"01","Layout EDI   		","","","mv_ch1","C",06,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","", {"Informar o Layout do EDI para importaГЦo"}, {}, {}, "")
	PutSx1(cPerg,"02","Arquivo			 	","","","mv_ch2","C",50,0,0,"G","","BYRPLS","","","mv_par02","","","","","","","","","","","","","","","","", {"Nome do arquivo a ser importado"}, {}, {}, "")
		//PutSx1(cPerg,"03","Tipo Arquivo        ","","","mv_ch3","N",01,0,0,"C","" ,""      ,"","","mv_par03","1-Inc.Questinona","","","","Parcial","","","Complementar","","","Integral","","","","","", {"Tipo do aquivo a ser importado"}, {}, {}, "")
	PutSx1(cPerg,"03","Importa com Fase    ","","","mv_ch3","N",01,0,0,"C","" ,""      ,"","","mv_par03","1-Ativa/Pronta"  ,"","","","2-Ativa/Faturada","","","3-Ativa/Digita","","","","","","","","", {"Selecione o tipo de fase na importaГЦo"}, {}, {}, "")
	PutSx1(cPerg,"04","Executora/Origem    ","","","mv_ch4","N",01,0,0,"C","" ,""      ,"","","mv_par04","1-Executora"  ,"","","","2-Origem","","","","","","","","","","","", {"Selecione o tipo de fase na importaГЦo"}, {}, {}, "") 
	PutSx1(cPerg,"05","Reembolso Anestesista","","","mv_ch5","N",01,0,0,"C","" ,""      ,"","","mv_par05","1-Sim"  ,"","","","2-NЦo","","","","","","","","","","","", {"Indica se e um reembolso de anestesista"}, {}, {}, "")
	PutSx1(cPerg,"06","Ree.Ane. Prest/Benef","","","mv_ch6","N",01,0,0,"C","" ,""      ,"","","mv_par06","1-Or.Prestador"  ,"","","","2-Or.BeneficiАrio","","","","","","","","","","","", {"Indica se e um origem do prestador ou do beneficiario"}, {}, {}, "")
Endif

Return



/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPL550ImpOr╨Autor  ЁMicrosiga           ╨ Data Ё  03/16/12   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁUNIMED ORIGEM - Importa os Tipos de Arquivos 3,4,5,7 e 8    ╨╠╠
╠╠╨ 		 Ё															  ╨╠╠
╠╠╨          ЁEntrara na funcao quando o MV_PAR04 = 2 (Unimed Origem)	  ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Function PL550ImpOr()

LOCAL cPLSFiltro  := ""

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё cGerPtu = "0" Titulo de Contestacao foi criado no Lote de Pagto(PLSA470)      Ё
//Ё cGerPtu = "1" Titulo de Contestacao sera criado no momento da geracao do A560 Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If BRJ->(FieldPos("BRJ_GERPTU")) > 0
	cPLSFiltro := "@BRJ_FILIAL = '"+xFilial("BRJ")+"' AND BRJ_REGPRI = '1' "
    cPLSFiltro += " AND (((BRJ_NUMSE2 <> ' ' AND BRJ_PRESE2 <> ' ' AND BRJ_TIPSE2 <> ' ') OR (BRJ_TPCOB = '1' AND BRJ_PREE2N <> ' ' AND BRJ_NUME2N <> ' ') AND BRJ_GERPTU = '0')"
	cPLSFiltro += " OR ((BRJ_PREFIX <> ' ' AND BRJ_NUMTIT <> ' ') OR (BRJ_TPCOB = '1' AND BRJ_PRENDC <> ' ' AND BRJ_NRNDC <> ' ') AND BRJ_GERPTU = '1' ))"
	
	If BRJ->(FieldPos("BRJ_TIPLOT")) > 0
		If MV_PAR05 == 1 
			cPLSFiltro += " AND BRJ_TIPLOT = '2' "
		Else
	  		cPLSFiltro += " AND BRJ_TIPLOT <> '2' "
		EndIf 
	EndIf	
	cPLSFiltro += " AND D_E_L_E_T_ = ' '"
Else 
	If cGerPtu == "0"
		cPLSFiltro := "@BRJ_FILIAL = '"+xFilial("BRJ")+"' AND BRJ_REGPRI = '1' "
		cPLSFiltro += " AND ((BRJ_NUMSE2 <> ' ' AND BRJ_PRESE2 <> ' ' AND BRJ_TIPSE2 <> ' ') OR (BRJ_TPCOB = '1' AND BRJ_PREE2N <> ' ' AND BRJ_NUME2N <> ' '))"
		cPLSFiltro += " AND D_E_L_E_T_ = ' '"
	ElseIf cGerPtu == "1"
		cPLSFiltro := "@BRJ_FILIAL = '"+xFilial("BRJ")+"' AND BRJ_REGPRI = '1' "
		cPLSFiltro += " AND ((BRJ_PREFIX <> ' ' AND BRJ_NUMTIT <> ' ') OR (BRJ_TPCOB = '1' AND BRJ_PRENDC <> ' ' AND BRJ_NRNDC <> ' '))"
		cPLSFiltro += " AND D_E_L_E_T_ = ' '"
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifa se a tabela existe									 			 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !PlsAliasEx("B2A")
	MsgStop("A tabela B2A deve ser criada. Favor atualizar a versao.")
	Return
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifa indice															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SIX->( DbSetOrder(1) )
If !SIX->( MsSeek("B2A1") )
	MsgStop("Indice nЦo encontrado -> B2A_FILIAL + B2A_CODOPE + B2A_NUMTIT + B2A_SEQUEN")
	Return
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona a area														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("BRJ")
SET FILTER TO &cPLSFiltro
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Browse																	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BRJ->(MarkBrow("BRJ","BRJ_OK",nil,nil,,cMarcaBRJ,nil,,,,"PLSPA550MR()"))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona a area														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("BRJ")
SET FILTER TO




//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina														     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммямммммммммммммкмммммммямммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPl550Excluir ╨Autor  ЁMicrosiga        ╨ Data Ё  03/23/12   ╨╠╠
╠╠лммммммммммьмммммммммммммймммммммомммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁExclusЦo da Guias importadas                                ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Function Pl550Excluir(nTipoExclu1,lExibe)
LOCAL cAliasTrb	:= GetNextAlias()
LOCAL cChavePes	:=""
LOCAL aRegDelet:={}
LOCAL i:=0
LOCAL lDelTit   := .F.
LOCAL lExcGuia  := .F.
LOCAL lContGer  := .F.
LOCAL nGuiExcl  := 0
LOCAL nGuiNExcl := 0
LOCAL aAreaBTO  := {}
LOCAL lDelR507  := .F.
LOCAL cArqParImp := ""
Default lExibe:=.F.

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Reembolso de anestesista - pela BRJ									     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nTipoExclu1 = 1 .And. BRJ->BRJ_TIPLOT == "2"
	B7R->(DbSetOrder(1))//B7R_FILIAL+B7R_CODBRJ+B7R_SEQGUI  
	
	If BRJ->BRJ_NIV550 $ "345678" .And. B7R->(DbSeek(xFilial("B7R")+BRJ->BRJ_CODIGO))    
				
		While xFilial("B7R")+B7R->B7R_CODBRJ == xFilial("B7R")+BRJ->BRJ_CODIGO .And. !B7R->(Eof())
			If Empty(B7R->B7R_CONTIT) .And. (B7R->B7R_VLRPNE > 0 .Or. B7R->B7R_VLRGNE > 0 )
				B7R->( RecLock("B7R",.F.) )	
		 		B7R->B7R_VLRPNE := 0
		  		B7R->B7R_VLRGNE := 0
		   		B7R->( MsUnLock() )  
						
				lDelR507 := .T.
			Endif	
			B7R->(DbSkip()) 
		EndDo 

		If lDelR507    
			BRJ->(RecLock("BRJ",.F.))
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Quando for Parcial / Integral									 	     Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If BRJ->BRJ_NIV550 $ '3|4|5|6'   
				If BRJ->BRJ_NIV550 $ '3|4' .And. BRJ->(FieldPos("BRJ_ARQPAR")) > 0 
					If BRJ->BRJ_ARQPAR == "2"
						BRJ->BRJ_ARQPAR := "1"  
						BRJ->BRJ_NIV550 := "3"
					Else
						BRJ->BRJ_ARQPAR := " "
						BRJ->BRJ_NIV550 := "1" 
					EndIf
				Else
					BRJ->BRJ_NIV550 := "1"
				EndIf
				
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Quando for Complementar											 	     Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			ElseIf BRJ->BRJ_NIV550 == "7"
				BRJ->BRJ_NIV550 := "3"
			ElseIf BRJ->BRJ_NIV550 == "8"
				BRJ->BRJ_NIV550 := "4"
			EndIf
			BRJ->BRJ_OK		:=" "
			BRJ->(MsUnLock())   
		EndIf
		
		If lDelR507
			MsgInfo("Cancelamento realizado com suceso.")
		Else
	  		MsgInfo("NЦo foi possМvel realizar o cancelamento. A fatura nЦo foi importada ou jА foi paga (gerado arquivo A560).")
		EndIf	
	ElseIf BRJ->BRJ_NIV550 == "1" 
		MsgInfo("O arquivo A550 nЦo foi importado.")
	EndIf  
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Reembolso de anestesista - pela BTO									     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
ElseIf nTipoExclu1 = 1 .And. BTO->BTO_REEANE == "1"

	If BTO->BTO_NIV550 $ "2/3/4/5" .And. !Empty(BTO->BTO_GPFTIT)
		MsgInfo("NЦo И possМvel realizar o cancelamento, tМtulo de cobranГa jА gerado: "+BTO->BTO_GPFPRE+" "+BTO->BTO_GPFTIT)	
		Return .F.
	ElseIf BTO->BTO_NIV550 $ "6/7" .And. !Empty(BTO->BTO_GCOTIT)
  		MsgInfo("NЦo И possМvel realizar o cancelamento, tМtulo de cobranГa jА gerado: "+BTO->BTO_GCOPRE+" "+BTO->BTO_GCOTIT)
  		Return .F.
	EndIf     
	
	BTO->(RecLock("BTO",.F.))
	If BTO->BTO_NIV550 $ "7/8"
		BTO->BTO_NIV550 := "5 
		BTO->BTO_SLDGCO := 0
	ElseIf BTO->BTO_NIV550 $ "3/4/5/6"     
		BTO->BTO_NIV550 := "1"
		BTO->BTO_SLDGPF := 0
	EndIf
	BTO->(MsUnlock()) 
	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atraves da BRJ														     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
ElseIf nTipoExclu1 = 1
	If BRJ->BRJ_NIV550=="3" .OR. BRJ->BRJ_NIV550=="4" .OR. BRJ->BRJ_NIV550=="5" .Or. BRJ->BRJ_NIV550=="6" .OR. ;
	   BRJ->BRJ_NIV550=="7" .OR. BRJ->BRJ_NIV550=="8"


		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддP©
		//Ё(BD5)->Verificar no bd5 se hА guias com o numero de regisrtro de importaГУaЁ
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддPы

		BeginSql Alias cAliasTrb
			SELECT * FROM %table:BD5% BD5
			WHERE BD5.BD5_FILIAL = %exp:xFilial("BD5")% AND BD5.BD5_SEQIMP = %exp:BRJ->BRJ_CODIGO% AND BD5.%notDel%
		Endsql
		BD6->(DbSetOrder(1))
		BD7->(DbSetOrder(1))

		If (cAliasTrb)->(!Eof())
			While (cAliasTrb)->(!Eof())
			    lExcGuia := .F.
			    lContGer := .F.
				If Empty((cAliasTrb)->BD5_GUIORI)
					BD5->(DBGOTO((cAliasTrb)->R_E_C_N_O_))

					If !Empty(BRJ->BRJ_NUMTIT) .Or. !Empty(BRJ->BRJ_NUMNDC) .Or. ;
						(BRJ->(FieldPos("BRJ_CFTTIT")) > 0 .And. !Empty(BRJ->BRJ_CFTTIT)) .Or. ;
						(BRJ->(FieldPos("BRJ_CNDTIT")) > 0 .And. !Empty(BRJ->BRJ_CNDTIT))

						lContGer := .T.
					EndIf
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Nova regra: so atualiza guia se a Contestacao nao foi gerada ainda no A560 Ё
	   				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If !lContGer
						BD5->(RecLock("BD5",.F.))
						BD5->BD5_SITUAC:="1"
						BD5->BD5_GUESTO := ""
						BD5->BD5_ESTORI := ""
						BD5->(MsUnlock())
						cChavePes  := BD5->(BD5_FILIAL+BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV)

						If BD6->(DbSeek(cChavePes))
							While !BD6->(Eof()) .AND. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)=cChavePes
								If BD7->(DbSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
									While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
										xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
										BD7->(RecLock("BD7",.F.))
										If BD7->BD7_MOTBLO == cCodCritica .And. BD7->BD7_BLOPAG == "1"
											BD7->BD7_BLOPAG := "0"
											BD7->BD7_MOTBLO := ""
											BD7->BD7_DESBLO := ""
										EndIf
										BD7->BD7_SITUAC:="1"
										BD7->(MsUnlock())
										BD7->(DbSkip())
									Enddo
								Endif
								BD6->(RecLock("BD6",.F.))
								BD6->BD6_SITUAC := "1"
								If BD6->BD6_MOTBPF == cCodCritica
									BD6->BD6_MOTBPF := ""
									BD6->BD6_DESBPF := ""
									BD6->BD6_BLOCPA := ""
								EndIf
								If BD6->BD6_MOTBPG == cCodCritica
									BD6->BD6_MOTBPG := ""
									BD6->BD6_DESBPG := ""
									BD6->BD6_BLOPAG := ""
								EndIf
								BD6->(MsUnlock())
								BD6->(DbSkip())
							Enddo
						Endif
					EndIf
				Else

					BD5->(DBGOTO((cAliasTrb)->R_E_C_N_O_))
					cChavePes  := BD5->(BD5_FILIAL+BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV)

					If BD6->(DbSeek(cChavePes))
						While !BD6->(Eof()) .AND. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)=cChavePes
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Nova regra: so exclui guia se a Contestacao nao foi gerada ainda no A560 Ё
	   						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						    If Empty(BD6->BD6_CONTIT) .And. Empty (BD6->BD6_NDCTIT) .Or. ;
						        (BRJ->(FieldPos("BRJ_GERPTU")) == 0  .Or. BRJ->BRJ_GERPTU == "1")
								If BD7->(DbSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
									While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
										xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
										BD7->(RecLock("BD7",.F.))
										BD7->(DbDelete())
										BD7->(MsUnlock())
										BD7->(DbSkip())
									Enddo
								Endif
								BD6->(RecLock("BD6",.F.))
								BD6->(DbDelete())
								BD6->(MsUnlock())
								lExcGuia := .T.
								nGuiExcl ++
							Else
								nGuiNExcl ++
							EndIf
							BD6->(DbSkip())
						Enddo
					Endif
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Nova regra: so altera BD5 se a Contestacao nao foi gerada ainda no A560  Ё
	   				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If lExcGuia
						BD5->(RecLock("BD5",.F.))
						BD5->(DbDelete())
						BD5->(MsUnlock())
					EndIf
				Endif
				(cAliasTrb)->(Dbskip())
			Enddo
		Endif

		(cAliasTrb)->(DbCloseArea())


		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддP©
		//Ё(BE4)->Verificar no be4 se hА guias com o numero de regisrtro de importaГУaЁ
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддPы

		cAliasTrb	:= GetNextAlias()

		BeginSql Alias cAliasTrb
			SELECT * FROM %table:BE4% BE4
			WHERE BE4.BE4_FILIAL = %exp:xFilial("BE4")% AND BE4.BE4_SEQIMP = %exp:BRJ->BRJ_CODIGO% AND BE4.%notDel%
		Endsql
		BD7->(DbSetOrder(1))

		If (cAliasTrb)->(!Eof())
			While (cAliasTrb)->(!Eof())
			    lExcGuia := .F.
				lContGer := .F.
				If Empty((cAliasTrb)->BE4_GUIORI)

					If !Empty(BRJ->BRJ_NUMTIT) .Or. !Empty(BRJ->BRJ_NUMNDC) .Or. ;
						(BRJ->(FieldPos("BRJ_CFTTIT")) > 0 .And. !Empty(BRJ->BRJ_CFTTIT)) .Or. ;
						(BRJ->(FieldPos("BRJ_CNDTIT")) > 0 .And. !Empty(BRJ->BRJ_CNDTIT))

						lContGer := .T.
					EndIf
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Nova regra: so atualiza guia se a Contestacao nao foi gerada ainda no A560 Ё
	   				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If !lContGer
						BE4->(DBGOTO((cAliasTrb)->R_E_C_N_O_))
						BE4->(RecLock("BE4",.F.))
						BE4->BE4_SITUAC:="1"
						BE4->BE4_GUESTO := ""
						BE4->BE4_ESTORI := ""
						BE4->(MsUnlock())
						cChavePes  := BE4->(BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_ORIMOV)

						If BD6->(DbSeek(cChavePes))
							While !BD6->(Eof()) .AND. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)=cChavePes
								If BD7->(DbSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
									While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
										xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
										BD7->(RecLock("BD7",.F.))
										If BD7->BD7_MOTBLO == cCodCritica .And. BD7->BD7_BLOPAG == "1"
											BD7->BD7_BLOPAG := "0"
											BD7->BD7_MOTBLO := ""
											BD7->BD7_DESBLO := ""
										EndIf
										BD7->BD7_SITUAC:="1"
										BD7->(MsUnlock())
										BD7->(DbSkip())
									Enddo
								Endif
								BD6->(RecLock("BD6",.F.))
								BD6->BD6_SITUAC:="1"
								If BD6->BD6_MOTBPF == cCodCritica
									BD6->BD6_MOTBPF := ""
									BD6->BD6_DESBPF := ""
									BD6->BD6_BLOCPA := ""
								EndIf
								If BD6->BD6_MOTBPG == cCodCritica
									BD6->BD6_MOTBPG := ""
									BD6->BD6_DESBPG := ""
									BD6->BD6_BLOPAG := ""
								EndIf
								BD6->(MsUnlock())
								BD6->(DbSkip())
							Enddo
						Endif
					EndIf
				Else

					BE4->(DBGOTO((cAliasTrb)->R_E_C_N_O_))
					cChavePes  := BE4->(BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_ORIMOV)

					If BD6->(DbSeek(cChavePes))
						While !BD6->(Eof()) .AND. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)=cChavePes
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Nova regra: so exclui guia se a Contestacao nao foi gerada ainda no A560 Ё
	   						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						    If Empty(BD6->BD6_CONTIT) .And. Empty(BD6->BD6_NDCTIT) .Or. ;
							    (BRJ->(FieldPos("BRJ_GERPTU")) == 0  .Or. BRJ->BRJ_GERPTU == "1")
								If BD7->(DbSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
									While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
										xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
										BD7->(RecLock("BD7",.F.))
										BD7->(DbDelete())
										BD7->(MsUnlock())
										BD7->(DbSkip())
									Enddo
								Endif
								BD6->(RecLock("BD6",.F.))
								BD6->(DbDelete())
								BD6->(MsUnlock())
								lExcGuia := .T.
								nGuiExcl ++
							Else
								nGuiNExcl ++
							EndIf
							BD6->(DbSkip())
						Enddo
					Endif
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Nova regra: so altera BD5 se a Contestacao nao foi gerada ainda no A560  Ё
	   				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If lExcGuia
						BE4->(RecLock("BE4",.F.))
						BE4->(DbDelete())
						BE4->(MsUnlock())
					EndIf
				Endif
				(cAliasTrb)->(Dbskip())
			Enddo
		Endif
		(cAliasTrb)->(DbCloseArea())

		If nGuiExcl > 0
			BRJ->(RecLock("BRJ",.F.))
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Ajuste de indicador de fatura parcial							 	     Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If BRJ->(FieldPos("BRJ_ARQPAR")) > 0
				cArqParImp := BRJ->BRJ_ARQPAR 
				If BRJ->BRJ_NIV550 $ "3|4" .And. (BRJ->BRJ_ARQPAR == "1" .Or. Empty(BRJ->BRJ_ARQPAR))
					BRJ->BRJ_ARQPAR := ""	
				ElseIf BRJ->BRJ_NIV550 $ "3|4" .And. BRJ->BRJ_ARQPAR == "2"
					BRJ->BRJ_ARQPAR := "1"
				EndIf
			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Quando for Parcial / Integral									 	     Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If BRJ->BRJ_NIV550 $ '3|4|5|6'
				If !(Alltrim(mv_par01) >= "A550G" .And. cArqParImp == "2")
					BRJ->BRJ_NIV550 := "1"  
				EndIf	
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Quando for Complementar											 	     Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			ElseIf BRJ->BRJ_NIV550 = "7"
				BRJ->BRJ_NIV550 := "3"
			ElseIf BRJ->BRJ_NIV550 = "8"
				BRJ->BRJ_NIV550 := "4"
			EndIf
			BRJ->BRJ_OK		:=" "
			BRJ->(MsUnLock())

			MsgInfo(STR0055,STR0051)
			lDelTit := .T.
		ElseIf nGuiNExcl > 0
			MsgInfo(STR0061)//"NЦo foi possМvel efetuar o cancelamento, tМtulo de contestaГЦo jА gerado"
		EndIf
	Endif


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atraves da BTO														     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
ElseIf nTipoExclu1 = 2

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддP©
		//Ё(BTO)->Verificar no be4 se hА guias com o numero de regisrtro de importaГУaЁ
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддPы

		cAliasTrb	:= GetNextAlias()

		BD5->(DbSetOrder(1))
		BE4->(DbSetOrder(1))
		
		If BTO->BTO_TPMOV == "3"
			aAreaBTO := BTO->(GetArea())
			BTO->(DbSetOrder(1))//BTO_FILIAL + BTO_CODOPE + BTO_NUMERO + BTO_OPEORI
			cChaveBTO := BTO->(BTO_FILIAL + BTO_CODOPE + BTO_NUMERO + BTO_OPEORI)
			If BTO->(DbSeek(cChaveBTO)) 

				While BTO->(BTO_FILIAL + BTO_CODOPE + BTO_NUMERO + BTO_OPEORI) == cChaveBTO .And. !BTO->(Eof()) 
	
				   	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©    
					//Ё Nova regra manual de intercambio (Flaga o BTO_TPMOV)   					 Ё
					//Ё 2 = DOC_1 (Valor do Item + Taxa Administrativa)     					 Ё
					//Ё 3 = DOC_1 (Taxa Administrativa) + DOC_2 (Valor do Item)					 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды     
					If BTO->BTO_TPCOB == "1" //NDC-Servicos -> DOC2
						cNumNDC := BTO->BTO_NUMTIT
						cPreNDC := BTO->BTO_PREFIX 
						  
						If BTO->(FieldPos("BTO_ARQPAR")) > 0 .And. BTO->BTO_ARQPAR == "2" .And. BTO->BTO_NIV550 $ "3/4" 
							If !Empty(BTO->BTO_GP2TIT)   
								MsgInfo("NЦo И possМvel realizar o cancelamento, tМtulo de cobranГa jА gerado: "+BTO->BTO_GP2PRE+" "+BTO->BTO_GP2TIT)	
								Return .F.
							EndIf
						ElseIf BTO->BTO_NIV550 $ "3/4/5/6" .And. !Empty(BTO->BTO_GPFTIT)
							MsgInfo("NЦo И possМvel realizar o cancelamento, tМtulo de cobranГa jА gerado: "+BTO->BTO_GPFPRE+" "+BTO->BTO_GPFTIT)	
							Return .F.
						ElseIf BTO->BTO_NIV550 $ "7/8" .And. !Empty(BTO->BTO_GCOTIT)
					  		MsgInfo("NЦo И possМvel realizar o cancelamento, tМtulo de cobranГa jА gerado: "+BTO->BTO_GCOPRE+" "+BTO->BTO_GCOTIT)
					  		Return .F.
						EndIf
					    
					ElseIf BTO->BTO_TPCOB == "2" //Fatura-Taxas -> DOC1	  
						cNumTit := BTO->BTO_NUMTIT
						cPrefix := BTO->BTO_PREFIX       
						
						If BTO->(FieldPos("BTO_ARQPAR")) > 0 .And. BTO->BTO_ARQPAR == "2" .And. BTO->BTO_NIV550 $ "3/4" 
							If !Empty(BTO->BTO_GP2TIT)   
								MsgInfo("NЦo И possМvel realizar o cancelamento, tМtulo de cobranГa jА gerado: "+BTO->BTO_GP2PRE+" "+BTO->BTO_GP2TIT)	
								Return .F.
							EndIf
						ElseIf BTO->BTO_NIV550 $ "3/4/5/6" .And. !Empty(BTO->BTO_GPFTIT)
							MsgInfo("NЦo И possМvel realizar o cancelamento, tМtulo de cobranГa jА gerado: "+BTO->BTO_GPFPRE+" "+BTO->BTO_GPFTIT)	
							Return .F.
						ElseIf BTO->BTO_NIV550 $ "7/8" .And. !Empty(BTO->BTO_GCOTIT)
					  		MsgInfo("NЦo И possМvel realizar o cancelamento, tМtulo de cobranГa jА gerado: "+BTO->BTO_GCOPRE+" "+BTO->BTO_GCOTIT)
					  		Return .F.
						EndIf
					EndIf   
		
					BTO->(DbSkip())
				EndDo
			EndIf
			RestArea(aAreaBTO)	
		Else
			cNumTit := BTO->BTO_NUMTIT
			cPrefix := BTO->BTO_PREFIX
			
			If BTO->(FieldPos("BTO_ARQPAR")) > 0 .And. BTO->BTO_ARQPAR == "2" .And. BTO->BTO_NIV550 $ "3/4" 
				If !Empty(BTO->BTO_GP2TIT)   
					MsgInfo("NЦo И possМvel realizar o cancelamento, tМtulo de cobranГa jА gerado: "+BTO->BTO_GP2PRE+" "+BTO->BTO_GP2TIT)	
					Return .F.
				EndIf
			ElseIf BTO->BTO_NIV550 $ "3/4/5/6" .And. !Empty(BTO->BTO_GPFTIT)
				MsgInfo("NЦo И possМvel realizar o cancelamento, tМtulo de cobranГa jА gerado: "+BTO->BTO_GPFPRE+" "+BTO->BTO_GPFTIT)	
				Return .F.
			ElseIf BTO->BTO_NIV550 $ "7/8" .And. !Empty(BTO->BTO_GCOTIT)
		  		MsgInfo("NЦo И possМvel realizar o cancelamento, tМtulo de cobranГa jА gerado: "+BTO->BTO_GCOPRE+" "+BTO->BTO_GCOTIT)
		  		Return .F.
			EndIf
		EndIf
          
        /*здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Comentei esse trecho pq acredito que ninguem utiliza a importacao como   Ё   
		//Ё Unimed Executora. A query abaixo buscava o titulo de na BD6 mas posso    Ё	
		//Ё cancelar sem o titulo gerado, sendo assim, estava incorreta.             Ё
		//Ё Foi realizado ajuste para importar e pagar quando minha Unimed Executora Ё	
		//Ё para a Vale dos Sinos. Esse processo sera realizado quando a Executora   Ё	
		//Ё tiver valores para receber da Origem                                     Ё	
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        If (BTO->BTO_TPMOV == '3' .And. BTO->BTO_TPCOB == '1') .Or. BTO->BTO_TPMOV == '1'
		  	BeginSql Alias cAliasTrb
				SELECT * FROM %table:BD6% BD6
				WHERE BD6.BD6_FILIAL = %exp:xFilial("BD6")% AND BD6.BD6_PRENDC = %exp:BTO->BTO_PREFIX% AND BD6.BD6_NUMNDC = %exp:BTO->BTO_NUMTIT%
				AND BD6.BD6_PARNDC = %exp:BTO->BTO_PARCEL% AND BD6.BD6_TIPNDC = %exp:BTO->BTO_TIPTIT%  AND BD6.BD6_FASE ='3' AND BD6.%notDel%
				ORDER BY BD6.BD6_FILIAL,BD6.BD6_CODOPE,BD6.BD6_CODLDP,BD6.BD6_CODPEG,BD6.BD6_NUMERO,BD6.BD6_SEQUEN,BD6.BD6_CODPAD,BD6.BD6_CODPRO
			Endsql
		Else
			BeginSql Alias cAliasTrb
				SELECT * FROM %table:BD6% BD6
				WHERE BD6.BD6_FILIAL = %exp:xFilial("BD6")% AND BD6.BD6_PREFIX = %exp:BTO->BTO_PREFIX% AND BD6.BD6_NUMTIT = %exp:BTO->BTO_NUMTIT%
				AND BD6.BD6_PARCEL = %exp:BTO->BTO_PARCEL% AND BD6.BD6_TIPTIT = %exp:BTO->BTO_TIPTIT%  AND BD6.BD6_FASE ='3' AND BD6.%notDel%
				ORDER BY BD6.BD6_FILIAL,BD6.BD6_CODOPE,BD6.BD6_CODLDP,BD6.BD6_CODPEG,BD6.BD6_NUMERO,BD6.BD6_SEQUEN,BD6.BD6_CODPAD,BD6.BD6_CODPRO
			Endsql
		Endif */     
		If BTO->BTO_TPMOV == "3"   
			BeginSql Alias cAliasTrb
				SELECT * FROM %table:BD6% BD6
			    WHERE BD6.BD6_FILIAL = %exp:xFilial("BD6")% AND BD6.BD6_NUMNDC = %exp:cNumNDC% AND BD6.BD6_PRENDC = %exp:cPreNDC%    
			    AND BD6.BD6_NUMTIT = %exp:cNumTit% AND BD6.BD6_PREFIX = %exp:cPrefix%
			    AND BD6.BD6_GUIORI <> ' ' AND BD6.%notDel%
			    AND BD6.BD6_CONTIT = ' ' AND BD6.BD6_NDCTIT = ' ' 
			Endsql  
		Else
			BeginSql Alias cAliasTrb
				SELECT * FROM %table:BD6% BD6
			    WHERE BD6.BD6_FILIAL = %exp:xFilial("BD6")% AND BD6.BD6_NUMTIT = %exp:cNumTit% AND BD6.BD6_PREFIX = %exp:cPrefix% 
			    AND BD6.BD6_GUIORI <> ' ' AND BD6.%notDel%
			    AND BD6.BD6_CONTIT = ' ' AND BD6.BD6_NDCTIT = ' '
			Endsql  
		Endif
        
		While (cAliasTrb)->(!Eof())
			cChavePes  := (cAliasTrb)->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
			If	!((cAliasTrb)->(BD6_TIPGUI)$ "03#05#11") //NAO E INTERNAгцO
				BD5->(DbGotop())
				If BD5->(DbSeek(cChavePes))//depois da clonagem eu deixo posicionado na guia origem
				   If !Empty(BD5->BD5_GUIORI)
					   AADD(aRegDelet,{BD5->(RECNO()),"BD5"})
						BD6->(DbGoTo((cAliasTrb)->(R_E_C_N_O_)))
						If BD7->(DbSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
							While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
								xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
								BD7->(RecLock("BD7",.F.))
								BD7->(DbDelete())
								BD7->(MsUnlock())
								BD7->(DbSkip())
							Enddo
						Endif

						BD6->(RecLock("BD6",.F.))
						BD6->(DbDelete())
						BD6->(MsUnlock())
				   Endif
				Endif
			Else
				BE4->(DbGotop())
				If BE4->(DbSeek(cChavePes))
				   If !Empty(BE4->BE4_GUIORI)
					   AADD(aRegDelet,{BE4->(RECNO()),"BE4"})
   						BD6->(DbGoTo((cAliasTrb)->(R_E_C_N_O_)))

						If BD7->(DbSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
							While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
								xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
								BD7->(RecLock("BD7",.F.))
								BD7->(DbDelete())
								BD7->(MsUnlock())
								BD7->(DbSkip())
							Enddo
						Endif

						BD6->(RecLock("BD6",.F.))
						BD6->(DbDelete())
						BD6->(MsUnlock())
				   Endif
				Endif
			Endif
			(cAliasTrb)->(Dbskip())
		Enddo

		For i:=1 to Len(aRegDelet)
			If aRegDelet[i,2]="BD5"
				BD5->(DbGoTo(aRegDelet[i,1]))
				BD5->(RecLock(aRegDelet[i,2],.F.))
				BD5->(DbDelete())
				BD5->(MsUnlock())
			Else
				BE4->(DbGoTo(aRegDelet[i,1]))
				BE4->(RecLock(aRegDelet[i,2],.F.))
				BE4->(DbDelete())
				BE4->(MsUnlock())
			Endif

		Next i


		(cAliasTrb)->(DbCloseArea())
		aRegDelet:={}
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Ajusta BTO_NIV550                                              			 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
		aAreaBTO := BTO->(GetArea())
		BTO->(DbSetOrder(1))//BTO_FILIAL + BTO_CODOPE + BTO_NUMERO + BTO_OPEORI
		cChaveBTO := BTO->(BTO_FILIAL + BTO_CODOPE + BTO_NUMERO + BTO_OPEORI)
		If BTO->(DbSeek(cChaveBTO)) 
	
			While BTO->(BTO_FILIAL + BTO_CODOPE + BTO_NUMERO + BTO_OPEORI) == cChaveBTO .And. !BTO->(Eof()) 
	          
				BTO->(RecLock("BTO",.F.))
				
				If BTO->BTO_NIV550 $ "7/8"
					If BTO->BTO_NIV550 == "8"
						BTO->BTO_NIV550 := "4"
					ElseIf BTO->BTO_NIV550 == "7"
					  	BTO->BTO_NIV550 := "3"
					EndIf	
					BTO->BTO_SLDGCO := 0
					
				ElseIf BTO->BTO_NIV550 $ "3/4/5/6"     
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Ajuste de indicador de fatura parcial							 	     Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If BTO->(FieldPos("BTO_ARQPAR")) > 0
						cArqParImp := BTO->BTO_ARQPAR 
						If BTO->BTO_NIV550 $ "3|4" .And. (BTO->BTO_ARQPAR == "1" .Or. Empty(BTO->BTO_ARQPAR))
							BTO->BTO_ARQPAR := " "	
						ElseIf BTO->BTO_NIV550 $ "3|4" .And. BTO->BTO_ARQPAR == "2"
							BTO->BTO_ARQPAR := "1"
						EndIf
					EndIf
					
					If !(Alltrim(mv_par01) >= "A550G" .And. cArqParImp == "2")
						BTO->BTO_NIV550 := "1"
						BTO->BTO_SLDGPF := 0
					ElseIf BTO->(FieldPos("BTO_SLDGP2")) > 0
				 		BTO->BTO_SLDGP2 := 0
					EndIf

				EndIf
					
				BTO->(MsUnlock())
			
				BTO->(DbSkip())
			EndDo
		EndIf
		RestArea(aAreaBTO)	
			
		If lExibe
			MsgInfo(STR0055,STR0051) //"Cancelamento concluМdo","AtenГЦo"
		Endif
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se tipo 6 para Origem, cancela a baixa realizada na contestacao			 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nOpcaImp == 6  .And. lDelTit //.And. MV_PAR04 == 2
	SE1->(DbSetOrder(1))//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
	If !Empty(BRJ->(BRJ_PREFIX+BRJ_NUMTIT+BRJ_PARCEL+BRJ_TIPTIT))
		If SE1->(DbSeek(xFilial("SE1")+BRJ->(BRJ_PREFIX+BRJ_NUMTIT+BRJ_PARCEL+BRJ_TIPTIT))) .And. SE1->E1_STATUS == 'B'
			nRet := PLP550BXCA(6)
			MsgInfo(Iif(nRet==5,"Cancelada","ExcluМda")+" a baixa do tМtulo de contestaГЦo "+BRJ->BRJ_PREFIX+" "+BRJ->BRJ_NUMTIT+" "+BRJ->BRJ_TIPTIT)
		Else
		    MsgInfo("TМtulo de contestaГЦo "+BRJ->BRJ_PREFIX+" "+BRJ->BRJ_NUMTIT+" "+BRJ->BRJ_TIPTIT+" nЦo encontrado.")
		EndIf
	EndIf

	If !Empty(BRJ->(BRJ_PRENDC+BRJ_NUMNDC+BRJ_PARNDC+BRJ_TIPNDC))
		If SE1->(DbSeek(xFilial("SE1")+BRJ->(BRJ_PRENDC+BRJ_NUMNDC+BRJ_PARNDC+BRJ_TIPNDC))) .And. SE1->E1_STATUS == 'B'
			PLP550BXCA(6)
			MsgInfo("ExcluМda a baixa do tМtulo de contestaГЦo "+BRJ->BRJ_PRENDC+" "+BRJ->BRJ_NUMNDC+" "+BRJ->BRJ_TIPNDC)
		Else
		    MsgInfo("TМtulo de contestaГЦo "+BRJ->BRJ_PRENDC+" "+BRJ->BRJ_NUMNDC+" "+BRJ->BRJ_TIPNDC+" nЦo encontrado.")
		EndIf
	EndIf

EndIf

Return

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁTelaResumo╨Autor  ЁMicrosiga           ╨ Data Ё  03/26/12   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё                                                            ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                        ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/



Static Function TelaResumo()

Local	oDlg2		:= nil
Local 	cTitulo		:= STR0056
Local   oLbx		:=nil

If Len(aResumo)=0
	aResumo:=Array(1,5)
Endif

DEFINE MSDIALOG oDlg2 TITLE cTitulo FROM 0,0 TO 240,500 PIXEL

@ 10,10 LISTBOX oLbx FIELDS HEADER " Peg  ", "Guia original", "Guia Clonada", "Local", "Status"   SIZE 230,95 OF oDlg2 PIXEL

oLbx:SetArray( aResumo )
oLbx:bLine := {|| {aResumo[oLbx:nAt,1],aResumo[oLbx:nAt,2],aResumo[oLbx:nAt,3],aResumo[oLbx:nAt,4],aResumo[oLbx:nAt,5]}}


DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION oDlg2:End() ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg2 CENTER

aResumo := {}

Return

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPL550Imp6 ╨Autor  ЁMicrosiga           ╨ Data Ё  03/16/12   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁImporta o tipo 6 com base no BRJ 	que foi enviado o tipo 1  ╨╠╠
╠╠╨          ЁAtualizara as glosas (todas foram contestadas)              ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function PL550Imp6()

LOCAL cPLSFiltro  := ""

cPLSFiltro := "@BRJ_FILIAL = '"+xFilial("BRJ")+"' AND BRJ_REGPRI = '1' "
cPLSFiltro += " AND ((BRJ_PREFIX <> ' ' AND BRJ_NUMTIT <> ' ') OR (BRJ_TPCOB = '1' AND BRJ_PRENDC <> ' ' AND BRJ_NRNDC <> ' '))"
cPLSFiltro += " AND D_E_L_E_T_ = ' '"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifa se a tabela existe									 			 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !PlsAliasEx("B2A")
	MsgStop("A tabela B2A deve ser criada. Favor atualizar a versao.")
	Return
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifa indice															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SIX->( DbSetOrder(1) )
If !SIX->( MsSeek("B2A1") )
	MsgStop("Indice nЦo encontrado -> B2A_FILIAL + B2A_CODOPE + B2A_NUMTIT + B2A_SEQUEN")
	Return
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona a area														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("BRJ")
SET FILTER TO &cPLSFiltro
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Browse																	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BRJ->(MarkBrow("BRJ","BRJ_OK",nil,nil,,cMarcaBRJ,nil,,,,"PLSPA550MR()"))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona a area														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("BRJ")
SET FILTER TO
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina														     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPLP550BXCA╨Autor  ЁTOTVS               ╨ Data Ё  16/06/13   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁExecuta baixa de titulos por cancelamento quando o titulo   ╨╠╠
╠╠╨          Ёnao puder ser excluido na exclusao do lote.                 ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё O titulo deve estar posicionado...                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function PLP550BXCA(nOpc)
LOCAL aVetor      := {}
LOCAL cMvPar01    := MV_PAR01
LOCAL cMvPar02    := MV_PAR02
LOCAL cMvPar03    := MV_PAR03
LOCAL cMvPar04    := MV_PAR04
LOCAL cMvPar05    := MV_PAR05

Local oDlg
Local aOPC := {}
Local nRadio := 1
Local oRadio
Local bBlock := { |x| Iif( ValType( x ) == 'U', nRadio, nRadio:=x ) }

PRIVATE cNumTit   := SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA
PRIVATE dBaixa    := If(dDataBase < SE1->E1_EMISSAO, SE1->E1_EMISSAO, dDatabase)
PRIVATE cTipo     := SE1->E1_TIPO
PRIVATE cNsNum    := " "
PRIVATE dDataCred := SE1->E1_EMISSAO
PRIVATE nDespes   := 0
PRIVATE nDescont  := 0
PRIVATE nValRec   := SE1->E1_SALDO
PRIVATE nJuros    := 0
PRIVATE nMulta    := 0
PRIVATE nCM       := 0
PRIVATE nAcresc   := 0
PRIVATE nDescresc := 0
PRIVATE nTotAbat  := 0
PRIVATE cLoteFin  := ""
PRIVATE cMarca    := ""
PRIVATE cMotBx    := GetNewPar("MV_PLMOTBC","CAN")
PRIVATE cHist070  := "Titulo cancelado pelo Plano de Saude."
PRIVATE cBanco    := ""
PRIVATE cAgencia  := ""
PRIVATE cConta    := ""
PRIVATE nValEstrang
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁNAO RETIRAR ESSA VARIAVEL DAQUI,ELA EH USADA DENTRO DO FINA070...           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nValEstrang := 0
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Testa integridade do titulo...                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !SE1->( Deleted() ) .and. SE1->( !Eof() )
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Cancela a baixa do titulo (cancelamento da importacao                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If nOpc == 6
		aAdd( aOPC, "Cancelar baixa"      )
		aAdd( aOPC, "Excluir baixa"       )

		DEFINE MSDIALOG oDlg TITLE "Deseja cancelar ou excluir a baixa?" FROM 0,0 TO 150,285 OF oDlg PIXEL
  		@ 4, 5 TO 60,140 LABEL  " Selecione " OF oDlg PIXEL
  		oRadio := TRadMenu():New( 12, 10, aOPC, bBlock, oDlg, , NIL, , , , , ,80 ,10 )
  		@ 60,108 BUTTON "&Ok"     SIZE 32,10 PIXEL ACTION oDlg:End()
		ACTIVATE MSDIALOG oDlg CENTER

        If nRadio == 1
        	nOpc := 5
        Else
        	nOpc := 6
        EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Baixa titulo no Contas a Receber                                           Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			lMsErroAuto := .F.
			aVetor  := {	{"E1_PREFIXO"	,SE1->E1_PREFIXO		,Nil},;
	        		     	{"E1_NUM"		,SE1->E1_NUM			,Nil},;
			             	{"E1_PARCELA"	,SE1->E1_PARCELA		,Nil},;
	        		     	{"E1_TIPO"		,SE1->E1_TIPO			,Nil},;
				          	{"E1_NATUREZ"	,SE1->E1_NATUREZ		,Nil},;
				          	{"E1_CLIENTE"	,SE1->E1_CLIENTE		,Nil}}

			MSExecAuto({|x,y| Fina070(x,y)},aVetor,nOpc) //Exclusao
			If lMsErroAuto
				MOSTRAERRO()
			Endif
	Else
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
 		//Ё Baixa o titulo (o saldo ficou zerado, toda a minha glosa foi contestada    Ё
   		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		fA070Grv(.F.,nOpc,.F./*lCtbBaixa*/,cNsNum,.F.,dDataBase,.F.,"","",nil)
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina de baixa de titulos por cancelamento...                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MV_PAR01 := cMvPar01
MV_PAR02 := cMvPar02
MV_PAR03 := cMvPar03
MV_PAR04 := cMvPar04
MV_PAR05 := cMvPar05

Return(nOpc)


/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPL550PesqTit╨Autor  ЁTOTVS            ╨ Data Ё  16/06/13   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁPesquisa e realiza posicionamento do browse pelo titulo     ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function PL550PesqTit()
Local cTitulo	:= STR0062			//'Pesquisa por Prefixo+TМtulo+Parc+Tipo'
Local oLbx		:= NIL
Local cGetTit	:= Space(30)
Private oDlg2	:= nil

DEFINE MSDIALOG oDlg2 TITLE cTitulo FROM 0,0 TO 100,300 PIXEL
@ 010,010 GET cGetTit Picture '@!' OF oDlg2 SIZE 130,010 PIXEL
DEFINE SBUTTON FROM 030,010 TYPE 1 ACTION MsAguarde( {|| PesqTitLt(AllTrim(cGetTit),1) }, STR0063, "", .T. ) ENABLE OF oDlg2		// "Pesquisando" 
ACTIVATE MSDIALOG oDlg2 CENTER

Return


/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPLP550PesqLot╨Autor  ЁTOTVS            ╨ Data Ё  16/06/13   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁPesquisa e realiza posicionamento do browse pelo lote       ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function PL550PesqLot()
Local cTitulo	:= STR0064 		// 'Pesquisa por Lote'
Local oLbx		:= NIL
Local cGetTit	:= Space(30)
Private oDlg2		:= nil

DEFINE MSDIALOG oDlg2 TITLE cTitulo FROM 0,0 TO 100,300 PIXEL
@ 010,010 GET cGetTit Picture '@!' OF oDlg2 SIZE 130,010 PIXEL
DEFINE SBUTTON FROM 030,010 TYPE 1 ACTION MsAguarde( {|| PesqTitLt(AllTrim(cGetTit),2) }, STR0063, "", .T. ) ENABLE OF oDlg2		// "Pesquisando"
ACTIVATE MSDIALOG oDlg2 CENTER

Return


/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPLP550PesqLot╨Autor  ЁTOTVS            ╨ Data Ё  16/06/13   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁPesquisa e realiza posicionamento do browse pelo lote       ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Static Function PesqTitLt(cPesquisa,nTipo) 
Default cPesquisa	:= ''
Default nTipo		:= ''

oDlg2:End()
If nTipo == 1				// Pesquisa por Pref+TМtulo+Parc+Tipo
	BTO->(dbSetOrder(3))
	dbSeek(xFilial('BTO')+cPesquisa, .T.)
Else						// Pesquisa por Lote
	BTO->(dbSetOrder(2))
	dbSeek(xFilial('BTO')+PlsIntPad()+cPesquisa, .T.)
EndIf

Return
                
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁImpReemAne╨Autor  ЁTOTVS               ╨ Data Ё  19/10/15   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Importa reembolso de anestesista                           ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function ImpReemAne(cTpArq,aGuias,nTipoOpe,cArqPar)
Local nI        := 0  
Local aOk       := {}
Local cNota     := "" 
Local cSeqA500  := ""   
Local cGuiaAtu  := ""
Local nVlrAcord := 0
Default cArqPar := ""

B7R->(DbSetOrder(2))//B7R_FILIAL+B7R_CODBRJ+B7R_NRSEQ, R_E_C_N_O_, D_E_L_E_T_
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Origem Beneficiario - Lote pela BTO                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nTipoOpe == 2    
	For nI := 1 to len(aGuias) 
		If Alltrim(aGuias[nI][5]) $ "01|02|13|14"    
			nVlrAcord += aGuias[nI][3]
		EndIf	
	Next		
	
	If nVlrAcord > 0 
		BTO->( RecLock("BTO",.F.) )	
		If alltrim(STR(nOpcaImp)) $ "3/4/5/6"  
			If Alltrim(mv_par01) >= "A550G" .And. BTO->(FieldPos("BTO_ARQPAR")) > 0 .And. alltrim(STR(nOpcaImp)) $ "3/4"
	    		BTO->BTO_ARQPAR := cArqPar 
	    		If cArqPar == "1"
	    			BTO->BTO_SLDGPF  := nVlrAcord
	    		ElseIf cArqPar == "2" 
	    			BTO->BTO_SLDGP2  := nVlrAcord
	    		EndIf	
	    	Else
				BTO->BTO_SLDGPF  := nVlrAcord
			EndIf	
	    ElseIf alltrim(STR(nOpcaImp)) $ "7/8" 
		    BTO->BTO_SLDGCO  := nVlrAcord
	    EndIf 
	    BTO->BTO_NIV550 := alltrim(STR(nOpcaImp))    
	    
	    
	    BTO->( MsUnLock() )
	EndIf	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Origem Prestador - Lote pela BRJ                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Else
	For nI := 1 to len(aGuias)     
		cNota    := Alltrim(aGuias[nI][6])
	    cSeqA500 := Alltrim(aGuias[nI][1])
	    cGuiaAtu := "NЦo"
	    
		If B7R->(DbSeek(xFilial("B7R")+BRJ->BRJ_CODIGO+cSeqA500)) .And. Alltrim(aGuias[nI][5]) $ "01|02|13|14"
			B7R->( RecLock("B7R",.F.) )	
			B7R->B7R_VLRPNE := aGuias[nI][2] //16 VL_RECONH_SERV
			B7R->B7R_VLRGNE := aGuias[nI][3] //17 VL_ACORDO_SERV   
			B7R->( MsUnLock() )  
			cGuiaAtu := "Sim"
		Endif    
	    	
		AaDd(aOK,{cNota,cSeqA500,cGuiaAtu})
	                                                   
		BRJ->( RecLock("BRJ",.F.) )	
		BRJ->BRJ_NIV550 := cValtoChar(cTpArq)
		If BRJ->(FieldPos("BRJ_ARQPAR")) > 0 .And. Alltrim(mv_par01) >= "A550G" .And. alltrim(STR(nOpcaImp)) $ "3/4"
			BRJ->BRJ_ARQPAR := cArqPar 
		Endif
		BRJ->( MsUnLock() )
		
	Next
EndIf

MsgInfo("ImportaГЦo realizada com sucesso.")
//PLSCRIGEN(aOK,{ {"Nota","@C",20},{"Sequenc. A500","@C",8},{"Guia Atualizada","@C",3} }, "Resumo") //"Operadora Origem"###"Status"###"Arquivo Gerado"###"  Resumo "

Return()    

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁValidImp  ╨Autor  ЁTOTVS               ╨ Data Ё  19/10/15   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Importa reembolso de anestesista                           ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function ValidImp(cAlias,nOpcaImp,cArqPar)
Local lRet := .T.

If Alltrim(mv_par01) >= "A550G" .And. nOpcaImp == 3 .And. cAlias == "BRJ" .And. BRJ->BRJ_NIV550 == '1' .And. cArqPar == "2" .And. ;
	Empty(BRJ->BRJ_NUMTIT) .And. Empty(BRJ->BRJ_PREFIX)     
   
	Aviso("O processamento nЦo pode ser realizado","Ainda nЦo foi importado o arquivo Parcial 1, И necessАrio importА-lo antes de importar a Parcial 2",{"Fechar"})
	lRet := .F.
EndIf

If  nOpcaImp == 3 .AND. &(cAlias+"->"+cAlias+"_NIV550") == '3'   //Tipo 3     
	If Alltrim(mv_par01) >= "A550G" 
		If  &(cAlias+"->"+cAlias+"_ARQPAR") == "1" .And. cArqPar == "1" .Or. &(cAlias+"->"+cAlias+"_ARQPAR") == "2" 
			Aviso("O processamento nЦo pode ser realizado","O arquivo parcial "+cArqPar+" jА foi importado"+STR0058,{"Fechar"})
			lRet := .F.
		EndIf 
		If cAlias == "BRJ" 
			If cArqPar == "2" .And. Empty(BRJ->BRJ_NUMTIT) .And. Empty(BRJ->BRJ_PREFIX)     
				Aviso("O processamento nЦo pode ser realizado","NЦo foi gerado o tМtulo da importaГЦo parcial 1. Para continuar, gere o tМtulo atravИs da geraГЦo do PTU A560.",{"Fechar"})
				lRet := .F.
			EndIf
		EndIf
	Else
		Aviso("O processamento nЦo pode ser realizado",STR0057+"3"+STR0058,{"Fechar"})
	    lRet := .F.
    EndIf
Endif

If  nOpcaImp == 4 .AND. &(cAlias+"->"+cAlias+"_NIV550") == '4'   //Tipo 4
	If Alltrim(mv_par01) >= "A550G" 
		If  &(cAlias+"->"+cAlias+"_ARQPAR") == "1" .And. cArqPar == "1" .Or. &(cAlias+"->"+cAlias+"_ARQPAR") == "2" 
			Aviso("O processamento nЦo pode ser realizado","O arquivo parcial "+cArqPar+" jА foi importado"+STR0058,{"Fechar"})
			lRet := .F.
		EndIf
	Else
		Aviso("O processamento nЦo pode ser realizado",STR0057+"4"+STR0058,{"Fechar"})//"Item jА importado como tipo ###", caso queira importar o mesmo dedeverА ser excluido e depois importado novamente" 
		lRet := .F.  
	EndIf
Endif

If  nOpcaImp == 5 .AND. &(cAlias+"->"+cAlias+"_NIV550") == '5'   //Tipo 5
	Aviso("O processamento nЦo pode ser realizado",STR0057+"5"+STR0058,{"Fechar"})//"Item jА importado como tipo ###", caso queira importar o mesmo dedeverА ser excluido e depois importado novamente" 
	lRet := .F.
Endif
If  nOpcaImp == 6 .AND. &(cAlias+"->"+cAlias+"_NIV550") == '6'   //Tipo 6
	Aviso("O processamento nЦo pode ser realizado",STR0057+"6"+STR0058,{"Fechar"})//"Item jА importado como tipo ###", caso queira importar o mesmo dedeverА ser excluido e depois importado novamente" 
	lRet := .F.
Endif
If  nOpcaImp == 7 .AND. &(cAlias+"->"+cAlias+"_NIV550") == '7'   //Tipo 7
	Aviso("O processamento nЦo pode ser realizado",STR0057+"7"+STR0058,{"Fechar"})//"Item jА importado como tipo ###", caso queira importar o mesmo dedeverА ser excluido e depois importado novamente" 
	lRet := .F.
Endif
If  nOpcaImp == 8 .AND. &(cAlias+"->"+cAlias+"_NIV550") == '8'   //Tipo 8
	Aviso("O processamento nЦo pode ser realizado",STR0057+"8"+STR0058,{"Fechar"})//"Item jА importado como tipo ###", caso queira importar o mesmo dedeverА ser excluido e depois importado novamente" 
	lRet := .F.
Endif    

Return lRet

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Programa  ЁAJUSTASXB Ё Autor Ё                    Ё Data Ё 23.11.2011 Ё╠╠
╠╠цдддддддддддеддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠Ё Descri┤└o Ё 															Ё╠╠
╠╠юдддддддддддеддддддддддддедддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠|			  | 															|╠╠
╠╠юдддддддддддаддддддддддддедддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function AJUSTASXB()
Local nJ 	:= 0, nI := 0
Local aSXB 	:= {}      
Local aEstrut := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
                             
dbSelectArea("SXB")
SXB->(DbSetOrder(1))

If SXB->(MsSeek("BYRPLS"+"5"+"01"+"01")) .and. Alltrim(SXB->XB_CONTEM) <> "M->&(READVAR())"
	RecLock("SXB")
	SXB->XB_CONTEM := "M->&(READVAR())"
	MsUnLock()
Endif  

Return()