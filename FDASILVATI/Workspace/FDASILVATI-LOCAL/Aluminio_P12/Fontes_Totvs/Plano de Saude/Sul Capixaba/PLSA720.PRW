#INCLUDE "PLSA720.ch"
#define __aCdCri032 {"540",STR0001} //"Erro controlado SIGAPLS."
#define __aCdCri049 {"020",STR0002} //"O valor contratato e diferente do valor informado/apresentado."
#define __aCdCri070 {"536",STR0003} //"Existem campos obrigatorios que nao foram informados para esta GIH."
#define __aCdCri087 {"053",STR0004} //"A quantidade autorizada e diferente da quantidade apresentada/cobrada pela operadora destino."
#define __aCdCri088 {"054",STR0005} //"O usuario autorizado e diferente do usuario que esta sendo cobrado pela operadora destino."
#define __aCdCri089 {"055",STR0006} //"A Data/Hora autorizada e diferente da Data/Hora apresentada/cobrada pela operadora destino."
#define __aCdCri091 {"057",STR0007} //"Usuario importado invalido. Deve ser alterado o usuario para o correto ou glosada a nota."
#define __aCdCri097 {"061",STR0008} //"Glosa de taxa administrativa, devido a data limite para recebimento de faturas de intercambio."
#define __aCdCri099 {"063","Participacao de servico informada invalida."}//"Participacao de servico informada invalida."
#define __aCdCri109 {"066",STR0009} //"Evento de alto custo. O valor a ser cobrado/pago deve ser analisado."
#define __aCdCri110 {"067",STR0010} //"Evento de alto custo. NF de Entrada nao foi localizada. O valor a ser cobrado/pago deve ser atualizado manualmente."
#define __aCdCri111 {"068",STR0011} //"Evento de alto custo. Valor ja foi pago atraves da NF de Entrada."
#define __aCdCri051 {"025",STR0012} //"Para este procedimento necessita Auditoria."
#define __aCdCri166 {"094",STR0113} //"Incluido bloqueado pelo Resumo de internaГЦo"
#define __aCdCri169 {"097",STR0114} //"Bloqueio de pagamento e cobranГa, participaГЦo nЦo informada"          
#define __aCdCri178 {"09E",STR0118} //"Bloqueio de pagamento ou exclusao da composicao ao negar sub-item."
#define __aCdCri179 {"09F",STR0119} //"Bloqueio de pagamento, composicao nao autorizada no Atendimento...... "  
#define __aCdCri09Z {"09Z","Guia Juridica - Esta guia nЦo serА submetida aos critИrios de validaГЦo do sistema!"}
#define STR0132  "Preenchimento do mИdico solicitante foi configurado como obrigatСrio, preencha o campo C.R. Solic.(BD5_REGSOL)."

STATIC cMsgGloCB := STR0013 //"Bloq. em funcao de glosa pagto"
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Usada para retornar o valor da taxa para o vlrpag caso exista mais de uma critica   Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

STATIC aVolBD7   := {}                                                                      	
STATIC aCampBD7  := {'BD7_VLRBPF','BD7_VLRBPR','BD7_VLRGLO','BD7_VLRMAN','BD7_VLRPAG','BD7_VLRTPF'}
STATIC aCampBD6  := {'BD6_VLRBPF','BD6_VLRBPR','BD6_VLRGLO','BD6_VLRMAN','BD6_VLRPAG','BD6_VLRPF','BD6_VLRTPF'}  
STATIC aCpVrInfo := LancFtCpo(1) // Info de valores de co-participacao
STATIC aTpVrInfo := LancFtCpo(2) // Info de valores de taxa-copart
STATIC aCoVrInfo := LancFtCpo(3) // Info de valores de custo operacional 
STATIC aToVrInfo := LancFtCpo(4) // Info de valores de taxa-custo
STATIC __aLanBXZ := {}
STATIC __aLanFil := {}
STATIC lMVPLPGPAN := .F.

#define K_Cancel   8
#define K_Bloqueio 9
#define K_Desbloq  10

#include "PLSMGER.CH"
#include "PROTHEUS.CH"

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSA720INI Ё Autor Ё Tulio Cesar       Ё Data Ё 15.08.2002 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Inicializador padrao de campos guia de consulta            Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720INI(aPar) 
LOCAL cTipoGuia := aPar[1]               
LOCAL cGuiRel   := aPar[2]    
LOCAL cTipoTran := aPar[3]                   
LOCAL nOpc      := aPar[4]
LOCAL aDadRda   := PLSGETRDA()
LOCAL cCodRda
LOCAL cCodLoc
LOCAL cCodEsp
LOCAL aRetFun
LOCAL cAliasAux  
LOCAL _dDatPro
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё testa se e algum processo externo via api...                        Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If (cTipoGuia $ "01,02,06,10" .Or. cGuiRel $ "01,02,06,10" ) .And. Len(aDadRda) == 0 .And. nOpc == K_Visualizar
   aRetFun := PLSDADRDA(BD5->BD5_OPERDA,BD5->BD5_CODRDA,"1",BD5->BD5_DATPRO,BD5->BD5_CODLOC,BD5->BD5_CODESP,BD6->BD6_CODPAD,BD6->BD6_CODPRO)
   If aRetFun[1]
      aDadRDA := PLSGETRDA()
   Endif
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ponto de Entrada para alterar a Busca Padrao do campo BD5_LOCATE    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ExistBlock("P720BPAD")
	aDadRda := ExecBlock("P720BPAD",.F.,.F.,{aDadRda})
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define valores default para os parametros...                        Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ( cTipoGuia $ "01#02#06#10" .Or. cGuiRel $ "01#02#06#10" ) .And. ( nOpc == K_Incluir )
   M->BD5_LOCATE := aDadRda[18]
   M->BD5_CODESP := aDadRda[15]
   M->BD5_DESESP := aDadRda[17]
   M->BD5_CODLOC := aDadRda[18]
   M->BD5_LOCAL  := aDadRda[13]
   M->BD5_DESLOC := aDadRda[19]
   M->BD5_ENDLOC := aDadRda[20]
   M->BD5_CPFRDA := aDadRda[16]
Endif   

If ( cTipoGuia $ "01" .Or. cGuiRel $ "01" ) .And. ( nOpc == K_Incluir )
   M->BD5_CODPAD := Subs(GETMV("MV_PLSCDCO"),1,2)
   M->BD5_CODPRO := Subs(GETMV("MV_PLSCDCO"),3,16)
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta se necessario medico executante de forma automatica...        Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ( nOpc == K_Incluir ) .And. Len(aDadRda) >= 23 .And. aDadRda[23] == "1"
   cCodRda := aDadRda[2]
   cCodLoc := aDadRda[12]
   cCodEsp := aDadRda[15]

   BC1->(DbSetOrder(1))
   If BC1->(MsSeek(xFilial("BC1")+cCodRda+cCodLoc+cCodEsp))
      BC1->(DbSkip())
      If BC1->(BC1_FILIAL+BC1_CODIGO+BC1_CODLOC+BC1_CODESP) <> xFilial("BC1")+cCodRda+cCodLoc+cCodEsp
         BC1->(DbSkip(-1)) 
         
         cAliasAux := If(cTipoGuia$"03#05","BE4","BD5")                       
         
      	If BC1->(FieldPos("BC1_DATBLO")) > 0 
      	
      		If BD6->BD6_DATPRO == M->BD5_DATPRO
      			_dDatPro := BD6->BD6_DATPRO
      		Else
      			_dDatPro := M->BD5_DATPRO
      		EndIf
      			
			If Empty(BC1->BC1_DATBLO) .Or. BC1->BC1_DATBLO > _dDatPro
		         BB0->(DbSetOrder(1))
		         If BB0->(MsSeek(xFilial("BB0")+BC1->BC1_CODPRF))
		            &("M->"+cAliasAux+"_REGEXE") := BB0->BB0_NUMCR
		            &("M->"+cAliasAux+"_NOMEXE") := BB0->BB0_NOME
		            &("M->"+cAliasAux+"_CDPFRE") := BC1->BC1_CODPRF
		            &("M->"+cAliasAux+"_ESTEXE") := BB0->BB0_ESTADO
		         Endif
		 	Endif   
         Else
	         BB0->(DbSetOrder(1))
	         If BB0->(MsSeek(xFilial("BB0")+BC1->BC1_CODPRF))
	            &("M->"+cAliasAux+"_REGEXE") := BB0->BB0_NUMCR
	            &("M->"+cAliasAux+"_NOMEXE") := BB0->BB0_NOME
	            &("M->"+cAliasAux+"_CDPFRE") := BC1->BC1_CODPRF
	            &("M->"+cAliasAux+"_ESTEXE") := BB0->BB0_ESTADO
	         Endif 
         EndIf  
      Endif
   Endif
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retorno da funcao...                                                Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSA720SAI Ё Autor Ё Tulio Cesar       Ё Data Ё 15.08.2002 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Saida da tela guia de consulta                             Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720SAI(aPar)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define valores default para os parametros...                        Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL cTipoGuia		:= aPar[1]
LOCAL cSeekBD6		:= ""
LOCAL lRet      	:= .T.
LOCAL aDadRda   	:= PLSGETRDA()  
LOCAL nPosCodPad	:= 0
LOCAL nPosCodPro	:= 0

//para guia de consulta,Guia de honorarios, ou procedimento de consulta em outras guias, nao precisa de solicitante
If cTipoGuia $ "02,03,04,05" .And. !PlsIsCon(oBrwBD6:aCols[oBrwBD6:oBrowse:NAT,aScan(oBrwBD6:aHeader,{|x| x[2] == "BD6_CODPAD"})],oBrwBD6:aCols[oBrwBD6:oBrowse:NAT,aScan(oBrwBD6:aHeader,{|x| x[2] == "BD6_CODPRO"})]) .And. GetNewPar("MV_PLSOSOL","0") == "1" .AND. Empty(M->BD5_REGSOL)
	MsgAlert(STR0132)
	lRet := .F.
Endif
              
If Len(aDadRda) > 0 .And. aDadRda[23] == "1" .And. Empty(M->BD5_REGEXE)
   Help("",1,"PLSA090EXE")
   lRet := .F.
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica para nao deixar informar valor apresentado no BD6 e no BD7 Ё
//Ё simultaneamente	- Helio 21/12/2006									Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lRet .And. cTipoGuia $ "02" 
	If FindFunction("VldVlApr")	.And. Type("oBrwBD6") <> "U" .And. Type("oBrwBD7") <> "U"
		lRet := VldVlApr()
	Else
		Conout("PLSA720SAI - "+STR0014) //"Por favor atualize o seu fonte PLSMCTMD.PRW"
	Endif                         
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//ЁSe a guia for odontologica o preenchimento do campo BD5_TIPSAI e opcional |
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды		
If  Type("oBrwBD6") <> "U" .And. Len(oBrwBD6:aCols) > 0
	nPosCodPad 	:= Ascan(oBrwBD6:aHeader,{|X| AllTrim(X[2]) == "BD6_CODPAD"})
	nPosCodPro 	:= Ascan(oBrwBD6:aHeader,{|X| AllTrim(X[2]) == "BD6_CODPRO"})
	If nPosCodPad > 0 .And. nPosCodPro > 0
		cSeekBD6 	:= oBrwBD6:aCols[1,nPosCodPad]+ oBrwBD6:aCols[1,nPosCodPro]
		If BR8->(MsSeek(xFilial("BR8")+cSeekBD6)) .And. BR8->(BR8_ODONTO) <> "1".And. TYPE(M->BD5_TIPSAI) <> "U";
		 	.And. Empty(M->BD5_TIPSAI) .And. cTipoGuia <> "04"
			MsgInfo(STR0116,STR0117) //"Favor, preencher o campo Tipo Saida (BD5_TIPSAI)","ValidaГЦo"
			lRet := .F.
		EndIf  
	EndIf
EndIf

Return(lRet)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSA720EDT Ё Autor Ё Tulio Cesar       Ё Data Ё 15.08.2002 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Validacao guia de consulta                                 Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720EDT()
Return(.T.)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSA720GRV Ё Autor Ё Tulio Cesar       Ё Data Ё 15.08.2002 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Gravacao  guia de consulta                                 Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720GRV(aPar)
LOCAL nPosPad
LOCAL nPosPro
LOCAL nPosDF 
LOCAL nPosVlr
LOCAL nPosSeq
LOCAL nPosAux1
LOCAL nPosAux2
LOCAL aCposPad 
LOCAL nForCpo
LOCAL cMacro            
LOCAL cCampoOri                                  
LOCAL nPosQtd
LOCAL aCpoNiv
LOCAL nFor
LOCAL aCodTab  
LOCAL cCodPro
LOCAL cCodPad                            
LOCAL cDente		:= ""
LOCAL cDesDen   	:= ""                         
LOCAL cFace     	:= ""
LOCAL cDesFac   	:= ""                         
LOCAL cChaveBDH     := ""                         
LOCAL dDtAlta 		:= ''
LOCAL cHrAlta 		:= ''
LOCAL cTipFat 		:= ''
LOCAL cGuiInt 		:= ""	
LOCAL aRetAux		:= {}
LOCAL nQtdTot  		:= 0               
LOCAL nPerc      	:= 0       
LOCAL _aColsBD7    	:= 0
LOCAL _nPosSeq     	:= 0
LOCAL _nPosUni     	:= 0
LOCAL _nPosLan     	:= 0
LOCAL nI		   	:= 0
LOCAL nPosBD6	   	:= 0                 
LOCAL nForHea 	   	:= 1
LOCAL cStatus	   	:= "1"	
LOCAL cGrpEmpInt 	:= GetNewPar("MV_PLSGEIN","0050")
LOCAL lAltUsr    	:= .F.    
LOCAL cMatrOrig  	:= ""
LOCAL cMatrNova  	:= ""
LOCAL cMatrCNova 	:= ""
LOCAL cAnoMesBDH 	:= ""                           
LOCAL lDesBBD7   	:= .F.
LOCAL lAltBD7    	:= .F.
LOCAL aDadUsr    	:= PLSGETUSR()
LOCAL lCodProFound 	:= .F.
LOCAL aChaveGen	   	:= {}
LOCAL aUniAti 	   	:= {}
LOCAL nOpc      	:= aPar[1]
LOCAL cNumGui   	:= aPar[5]
LOCAL cAlias    	:= aPar[7]
LOCAL cTipoGuia 	:= aPar[8]
LOCAL cGuiRel   	:= aPar[9]
LOCAL cOriMov   	:= aPar[10]
LOCAL aItens       	:= If(Len(aPar)>=11,aPar[11],{})
LOCAL aHeadItens   	:= If(Len(aPar)>=12,aPar[12],{})
LOCAL aColsDF      	:= If(Len(aPar)>=13,aPar[13],{})  
LOCAL aHeaderDF    	:= If(Len(aPar)>=14,aPar[14],{})
LOCAL aColsB47     	:= If(Len(aPar)>=15,aPar[15],{})
LOCAL aHeadB47	   	:= If(Len(aPar)>=16,aPar[16],{})
LOCAL cCodBlo	   	:= If(Len(aPar)>=17,aPar[17],"")
LOCAL cDesBlo	   	:= If(Len(aPar)>=18,aPar[18],"")
LOCAL cMotBlo      	:= If(Len(aPar)>=19,aPar[19],"")
LOCAL aMatCom      	:= If(Len(aPar)>=20,aPar[20],{})
LOCAL aPartic       := If(Len(aPar)>=21,aPar[21],{})
LOCAL cCodPla    	:= If(Len(aDadUsr)>=11,aDadUsr[11],BA3->BA3_CODPLA)
LOCAL cOpeOri    	:= If(Len(aDadUsr)>=45,aDadUsr[45],BA1->BA1_OPEORI)
LOCAL cUrgEmer     	:= GetNewPar("MV_PLSCDIU","4,5")
Local cHorCir		:= ""
Local cCodAti		:= ""
Local cCodRda 		:= ""
Local cCodInt 		:= ""
Local cCodTab 		:= ""
Local dDatAna		:= StoD("")
Local nPerHE		:= 0
Local aCompo		:= {}
Local nPosUnd		:= 0
Local cMes        := ""
Local cAno	:=""
LOCAL lAliaEx       := PLSALIASEXI("B0I") 
LOCAL lBQC_CLAINS   := BQC->(FieldPos("BQC_CLAINS")) > 0
LOCAL lBQC_ENTFIL   := BQC->(FieldPos("BQC_ENTFIL")) > 0
LOCAL lBD5_TIPADM   := BD5->(FieldPos("BD5_TIPADM")) > 0
LOCAL lBD6_SEQIMP   := BD6->(FieldPos("BD6_SEQIMP")) > 0 
LOCAL lBD6_MATCOB   := BD6->(FieldPos("BD6_MATCOB")) > 0
LOCAL lBD6_ENVCON   := BD6->(FieldPos("BD6_ENVCON")) > 0 
LOCAL lBD6_SALDO    := BD6->(FieldPos("BD6_SALDO")) > 0 
LOCAL lBD7_SEQIMP   := BD7->(FieldPos("BD7_SEQIMP")) > 0
LOCAL lBD7_CLAINS   := BD7->(FieldPos("BD7_CLAINS")) > 0
LOCAL lBD7_NOMUSR   := BD7->(FieldPos("BD7_NOMUSR")) > 0
LOCAL lBD7_DTDIG1   := BD7->(FieldPos("BD7_DTDIG1")) > 0
LOCAL lBD7_ESPSOL   := BD7->(FieldPos("BD7_ESPSOL")) > 0
LOCAL lBD7_ESPEXE   := BD7->(FieldPos("BD7_ESPEXE")) > 0 
LOCAL lBD7_PERPRO   := BD7->(FieldPos("BD7_PERPRO")) > 0
LOCAL lBY5_VIGINI   := BY5->(FieldPos("BY5_VIGINI")) > 0
LOCAL lBY5_VIGFIN   := BY5->(FieldPos("BY5_VIGFIN")) > 0

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Gravacao e atualizacao
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If ( nOpc == K_Incluir .Or. nOpc == K_Alterar ) .And. ( cTipoGuia == "01" .Or. cGuiRel == "01" )

       If Len(aItens) > 0
       
          nPosPad := PLRETPOS("BE2_CODPAD",aHeadItens,.F.)
          
          If nPosPad > 0
          
             nPosPro := PLRETPOS("BE2_CODPRO",aHeadItens,.F.)
             cCodPad := aItens[1,nPosPad]
             cCodPro := aItens[1,nPosPro]    
             
			 //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			 //Ё Dente e face quando e procedimento de consulta no odontologico		 Ё
			 //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
			 
             nPosDF  := PLRETPOS("BE2_DENREG",aHeadItens,.F.)
             cDente	 := Iif(nPosDF > 0,aItens[1,nPosDF],"")
             nPosDF  := PLRETPOS("BE2_DESREG",aHeadItens,.F.)
             cDesDen := Iif(nPosDF > 0,aItens[1,nPosDF],"")

             nPosDF  := PLRETPOS("BE2_FADENT",aHeadItens,.F.)
             cFace   := Iif(nPosDF > 0,aItens[1,nPosDF],"")
             nPosDF  := PLRETPOS("BE2_FACDES",aHeadItens,.F.)
             cDesFac := Iif(nPosDF > 0,aItens[1,nPosDF],"")
             
             lCodProFound := .T.
             
          Endif
          
          nPosPad := PLRETPOS("BE2_STATUS",aHeadItens,.F.)
          
          If nPosPad > 0
             cStatus := aItens[1,nPosPad]
          EndIf
          
       Endif   
       
       If ! lCodProFound
       
          If Type('M->BD5_CODPRO') <> "C"
             cCodPro := Subs(GETMV("MV_PLSCDCO"),3,16)
          Else
             cCodPro := M->BD5_CODPRO
          Endif
          
          If Type('M->BD5_CODPAD') <> "C"   
             cCodPad := Subs(GETMV("MV_PLSCDCO"),1,2)
          Else
             cCodPad := M->BD5_CODPAD
          Endif   
          
       Endif
       
       cCodPro := cCodPro+Space(16-Len(cCodPro))
       cCodPad := cCodPad+Space(02-Len(cCodPad))

       aCpoNiv := PLSUpCpoNv(cCodPad,cCodPro,"BD6")

       BD6->(DbSetOrder(1))
       If ! BD6->(MsSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))
       
          BD6->(RecLock("BD6",.T.))
          
       Else
       
          BD6->(RecLock("BD6",.F.))
          
          If BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG) <> &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")
             
             lAltUsr        := .T.
             cMatrOrig      := BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)
             cMatrNova      := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")
             cMatrCNova     := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_DIGITO")
             cAnoMesBDH     := BD6->(BD6_ANOPAG+BD6_MESPAG)
             
          Endif
          
          If cCodPad+cCodPro <> BD6->(BD6_CODPAD+BD6_CODPRO)
             lAltBD7 := .T.
          Endif
          
       Endif     
   
       For nFor := 1 To Len(aCpoNiv)
           &(aCpoNiv[nFor,1]) := (aCpoNiv[nFor,2])
       Next 

       BD6->BD6_FILIAL := xFilial("BD6")
       BD6->BD6_CODPLA := cCodPla
       BD6->BD6_SEQUEN := "001"
       BD6->BD6_CODPAD := cCodPad
       BD6->BD6_CODPRO := cCodPro
	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Dente e face quando e procedimento de consulta no odontologico	   Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   If !Empty(cDente)
		   BD6->BD6_DENREG := cDente
		   BD6->BD6_DESREG := cDesDen
	   EndIf
	   	   
	   If !Empty(cFace)
		   BD6->BD6_FADENT := cFace
		   BD6->BD6_FACDES := cDesFac
	   EndIf	   
	   
       BD6->BD6_DESPRO := BR8->(Posicione("BR8",1,xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO),"BR8_DESCRI"))
       BD6->BD6_QTDPRO := 1 
       BD6->BD6_ORIMOV := BCL->BCL_CDORIT
       BD6->BD6_NIVEL  := BR8->BR8_NIVEL         
       BD6->BD6_STATUS := cStatus
       BD6->BD6_MODCOB := BA3->BA3_MODPAG
       If BQC->(FieldPos("BQC_ENTFIL")) > 0
          BD6->BD6_TIPUSR := If(BG9->BG9_TIPO=="1",BA3->BA3_TIPOUS,IF(BQC->BQC_ENTFIL=="1","3",BA3->BA3_TIPOUS))
       Else
          BD6->BD6_TIPUSR := BA3->BA3_TIPOUS
       Endif         
       
       If lAltUsr .And. BD6->(FieldPos("BD6_MATCOB")) > 0 .And. ! Empty(BD6->BD6_MATCOB)
          BD6->BD6_MATCOB := cMatrCNova
          If BD6->(FieldPos("BD6_ENVCON")) > 0 .And. BD6->BD6_ENVCON == "1" .And. BD6->BD6_MOTBPG == __aCdCri091[1]
             lDesBBD7        := .T.
             BD6->BD6_BLOPAG := "0"
             BD6->BD6_MOTBPG := ""
             BD6->BD6_DESBPG := ""
             BD6->BD6_ENVCON := ""
          Endif
       Endif   
       
       IF BD6->(FieldPos("BD6_REGPAG")) > 0 .and. BE2->(FieldPos("BE2_REGPAG")) > 0 
       		BD6->BD6_REGPAG := BE2->BE2_REGPAG
       Endif                            
       
       IF BD6->(FieldPos("BD6_REGCOB")) > 0 .and. BE2->(FieldPos("BE2_REGCOB")) > 0 
       		BD6->BD6_REGCOB := BE2->BE2_REGCOB
       Endif               
       
       aCposPad := Eval( { || DbSelectArea(cAlias), DbStruct() })
                   
       For nForCpo := 1 To Len(aCposPad)
           cMacro := ("BD6->BD6_"+Subs(aCposPad[nForCpo,1],5,10))
           
           If cMacro $ "BD6->BD6_BLOPAG,BD6->BD6_MOTBPG,BD6->BD6_DESBPG"
              Loop
           Endif   
           
           If AllTrim(aCposPad[nForCpo,1]) $ PlRtCpoNGrv(nOpc,cAlias,cTipoGuia)
              Loop
           Endif
           
           If Type(cMacro) <> "U" 
              cCampoOri := cAlias+"->"+cAlias+"_"+Subs(aCposPad[nForCpo,1],5,10)
              &(cMacro) := &(cCampoOri)
           Endif   
       Next     
       BD6->BD6_OPEORI := cOpeOri
       BD6->BD6_CHVNIV := BE2->BE2_CHVNIV
       BD6->BD6_NIVAUT := BE2->BE2_NIVAUT
       BD6->BD6_INTERC := If(BA3->BA3_CODEMP==cGrpEmpInt,"1","0") 
       BD6->BD6_TIPINT := If(BA3->BA3_CODEMP==cGrpEmpInt,BT5->BT5_TIPOIN,"0") 
    
       aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,;
                            BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,BD6->BD6_SUBESP,BD6->(BD6_CODLOC+BD6_LOCAL),;
                            BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"1","1",nil,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(BD6->BD6_TIPGUI=='04'))

       If aCodTab[1]
          BD6->BD6_CODTAB := aCodTab[3]
          BD6->BD6_ALIATB := aCodTab[4]
       Endif
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё forco a gravaГЦo destes campos, pois na guia de consulta nao faz sentido o usuario ter que altera-losЁ
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       BD6->BD6_NRAOPE := BD5->BD5_NRAOPE
       BD6->BD6_NRAEMP := BD5->BD5_NRAEMP

		//иммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╩
		//╨ Verifica o Calculo do Horario Especial.									╨
		//хммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪  
		If lBD5_TIPADM
		 
				cHorCir := BD5->BD5_HORPRO
				dDatAna	:= BD5->BD5_DATPRO
				cTipAdm := BD5->BD5_TIPADM
				lHorEspec := GetNewPar("MV_PLSHESP",.F.) //conceito para pagar horario especial so para urgencia e emergencia 

				If !Empty(cHorCir)
				
					BY5->(DbSetOrder(1)) //BY5_FILIAL, BY5_CODIGO, BY5_CODINT, BY5_CODHON, BY5_CODATI
					BF8->(DbSetOrder(1)) //BF8_FILIAL, BF8_CODINT, BF8_CODIGO
					
					cCodAti := GetNewPar("MV_PLSGHEP","001")
					BAS->(DbSetOrder(2))
					cCodRda := BD5->BD5_CODRDA
					cCodInt := BD5->BD5_CODOPE
					cCodTab := BD6->BD6_CODPAD
					
					lFlag := .T.
					If lHorEspec
						lFlag := .F.
						If AllTrim(cTipAdm) $ AllTrim(cUrgEmer)
							lFlag := .T.
						Endif	
					Endif
						
					If lFlag .and. BY5->(MsSeek(xFilial("BY5")+cCodRda+cCodInt+cCodTab))
						
						If BY5->( FieldPos("BY5_VIGINI") ) > 0 .And. BY5->( FieldPos("BY5_VIGFIN") ) > 0
							While BY5->(Eof()) .and. BY5->BY5_CODIGO ==  cCodRda .And. BY5->BY5_CODINT == cCodInt .And. ALLTRIM(BY5->BY5_CODHON) == ALLTRIM(cCodTab)
								If  ( (Dtos(dDatAna) >= Dtos( BY5->BY5_VIGINI )) .Or. Empty( BY5->BY5_VIGINI )) .And.;
									( (Dtos(dDatAna) <= Dtos( BY5->BY5_VIGFIN )) .Or. Empty( BY5->BY5_VIGFIN )) 
										cCodAti		:= BY5->BY5_CODATI
										nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir)
								EndIf
								BY5->(dbSkip())
							EndDo
						Else
							cCodAti		:= BY5->BY5_CODATI
							nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir)
						EndIf
						
					ElseIf lFlag .and. BF8->(MsSeek(xFilial("BF8")+cCodInt+cCodTab)) .And. !Empty(BF8->BF8_CODATI)
						cCodAti		:= BF8->BF8_CODATI
						nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir)
					ElseIf lFlag .and. BAS->(MsSeek(xFilial("BAS")+cCodAti))
						nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir)
					Else
						nPerHE		:= 0
					EndIf
					
					If ExistBLock("PLSHRESP")
						nPerHE		:= ExecBlock("PLSHRESP",.F.,.F.,{nPerHE,dDatAna,cHorCir,cCodTab,.f.,.f.,cCodPad,cCodPro,.f.})
					Endif
	
					//иммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╩
					//╨ Caso haja incidencia de H.E. registra a % no campo.						╨
					//хммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪
					If nPerHE > 0
						BD6->BD6_PERHES := nPerHE
					Endif
					
				EndIf
				
			
       Endif
	   If BD6->BD6_STATUS <> '1' .And. !Empty(cCodBlo) //Nao Autorizado
	   
		    BD6->BD6_BLOPAG := '1'
		    BD6->BD6_MOTBPG := cCodBlo
		    BD6->BD6_DESBPG := cDesBlo
		    
		    BD6->BD6_BLOCPA := '1'
		    BD6->BD6_MOTBPF := cCodBlo
		    BD6->BD6_DESBPF := cDesBlo
		    
	   EndIf
	   
		If IsInCallStack("PLSA500MOV")
			 BD6->BD6_LIBERA := '0'
   		EndIf
   		
       BD6->(MsUnLock())
       
       If nOpc == K_Incluir .Or. lAltBD7
       
          If lAltBD7
          
             BD7->(DbSetOrder(1))
             While BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
                
                      BD7->( RecLock("BD7",.F.) )
	                      BD7->( DbDelete() )
                      BD7->( MsUnLock() )
                                            
             Enddo
             
          Endif
          PLS720IBD7(&(cAlias+"->"+cAlias+"_PACOTE"),BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
                     BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",BD6->BD6_SEQUEN,;
                     BCL->BCL_CDORIT,BCL->BCL_TIPGUI,BD6->BD6_DATPRO,,,,,,,,aMatCom,aPartic)
       
       Else
       
          BD7->(DbSetOrder(1))
          
          If BD7->(MsSeek(xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))
          	 aCompo := PLSCOMEVE(BD6->BD6_CODTAB,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODOPE,BD6->BD6_DATPRO)

             While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV) == xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))
             
                   BD7->(RecLock("BD7",.F.))
                   BD7->BD7_OPEUSR := BD6->BD6_OPEUSR
                   BD7->BD7_CODEMP := BD6->BD6_CODEMP
                   BD7->BD7_MATRIC := BD6->BD6_MATRIC
                   BD7->BD7_TIPREG := BD6->BD6_TIPREG
                   BD7->BD7_CODEMP := BD6->BD6_CODEMP
                   BD7->BD7_CODPLA := BD6->BD6_CODPLA
                   BD7->BD7_INTERC := BD6->BD6_INTERC
                   BD7->BD7_TIPINT := BD6->BD6_TIPINT
                   BD7->BD7_USUINT := BD6->BD6_USUINT
                   BD7->BD7_TIPUSR := BD6->BD6_TIPUSR
                   BD7->BD7_MODCOB := BA3->BA3_MODPAG
                   BD7->BD7_CODESP := BD6->BD6_CODESP
                   BD7->BD7_DESESP := Posicione("BAQ",1,xFilial("BAQ")+BAX->BAX_CODINT+BD6->BD6_CODESP,"BAQ_DESCRI")
                   BD7->BD7_DATPRO := BD6->BD6_DATPRO
                   BD7->BD7_CC     := BD6->BD6_CC
                   If lBD7_SEQIMP .And. lBD6_SEQIMP
                      BD7->BD7_SEQIMP := BD6->BD6_SEQIMP
                   Endif                                                                 
                   
                   BD7->BD7_CODLOC := subs(BD7->BD7_LOCATE,1,3)
                   BD7->BD7_LOCAL  := subs(BD7->BD7_LOCATE,4,3)
                   
                   If lBD7_CLAINS .And. lBQC_CLAINS .And. FindFunction("PLSCLAINS")
                      BD7->BD7_CLAINS := PLSCLAINS() //Considera o BD6 posicionado!!!
                   Endif

                   If lBD7_NOMUSR
		              BD7->BD7_NOMUSR := BD6->BD6_NOMUSR 
		           Endif                  
                                    
                   If lDesBBD7
                      BD7->BD7_BLOPAG := "0"
                      BD7->BD7_MOTBLO := ""
                      BD7->BD7_DESBLO := ""
                   Endif

					// Se na composiГЦo a unidade de medida estiver configurado para calcular Hor. Especial...
					If (nPosUnd := Ascan(aCompo,{|x| AllTrim(x[1]) == AllTrim(BD7->BD7_CODUNM)})) > 0
                    	If aCompo[nPosUnd,10] == "1" .AND. aCompo[nPosUnd,18]
                   			BD7->BD7_PERHES := BD6->BD6_PERHES
                    	Else
							BD7->BD7_PERHES := 0
                        EndIf
					EndIf

                   BD7->(MsUnLock())
                   
             BD7->(DbSkip())
             Enddo
             
          Endif
          
       Endif                                               

       If Existblock("P720GRVG")
       		Execblock("P720GRVG",.f.,.f.,{xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")),;//chave da guia
         								  nOpc,;//nopc padrao
                 						  '1'})//de onde foi chamado o pto de entrada
       Endif
       
ElseIf ( nOpc == K_Incluir .Or. nOpc == K_Alterar ) .And. ( cTipoGuia $ "02,03" .Or. cGuiRel $ "02,03" )

        DbSelectArea(cAlias)
        RecLock(cAlias,.F.)
        If     Type('oBrwBD6') == "O"
               nPosQtd := PLRETPOS("BD6_QTDPRO",oBrwBD6:aHeader)
               aEval(oBrwBD6:aCols,{|x| If(!x[Len(oBrwBD6:aHeader)+1],nQtdTot += x[nPosQtd],nil) })
               &(cAlias+"->"+cAlias+"_QTDEVE") := nQtdTot
        ElseIf Type('oBrwPro') == "O"         
               nPosQtd := PLRETPOS("BE2_QTDPRO",oBrwPro:aHeader)
               aEval(oBrwPro:aCols,{|x| If(!x[Len(oBrwPro:aHeader)+1],nQtdTot += x[nPosQtd],nil) })
               &(cAlias+"->"+cAlias+"_QTDEVE") := nQtdTot
        Endif       
        MsUnLock()
        //otimizar este passo... ele sempre deleta todos os BYT
 		If Len(aColsDF) > 0 .and. cTipoGuia == '02'
			
			BYT->( DbSetOrder(1) )
			While 	BYT->(MsSeeK(xFilial("BYT")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)+cNumGui))
					BYT->(RecLock("BYT",.F.))
					BYT->(DbDelete())
					BYT->(MsUnLock())
			Enddo
			For nFor := 1 To Len(aColsDF)                   
			    If BD6->(MsSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")+aColsDF[nFor,PLRETPOS("BYT_SEQUEN",aHeaderDF)])))
					If aColsDF[nFor][Len(aColsDF[nFor])] == .F.
						BYT->( DbSetOrder(1) )
						If ! BYT->(MsSeeK(xFilial("BYT")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)+cNumGui+aColsDF[nFor,PLRETPOS("BYT_SEQUEN",aHeaderDF)]+aColsDF[nFor,PLRETPOS("BYT_CODIGO",aHeaderDF)] ))
							BYT->(RecLock("BYT",.T.))
						Else
							BYT->(RecLock("BYT",.F.))
						EndIf                         
						BYT->BYT_FILIAL := xFilial("BYT")
						BYT->BYT_CODOPE := aColsDF[nFor,PLRETPOS("BYT_CODOPE",aHeaderDF)]
						BYT->BYT_CODLDP := aColsDF[nFor,PLRETPOS("BYT_CODLDP",aHeaderDF)]
						BYT->BYT_CODPEG := aColsDF[nFor,PLRETPOS("BYT_CODPEG",aHeaderDF)]
						BYT->BYT_NUMERO := cNumGui
						BYT->BYT_SEQUEN := aColsDF[nFor,PLRETPOS("BYT_SEQUEN",aHeaderDF)]
						BYT->BYT_CODIGO := aColsDF[nFor,PLRETPOS("BYT_CODIGO",aHeaderDF)]
						BYT->BYT_DESCRI := aColsDF[nFor,PLRETPOS("BYT_DESCRI",aHeaderDF)]
						BYT->BYT_TIPO   := aColsDF[nFor,PLRETPOS("BYT_TIPO",aHeaderDF)]
						BYT->BYT_SEGMEN := aColsDF[nFor,PLRETPOS("BYT_SEGMEN",aHeaderDF)]
						BYT->BYT_DESSEG := aColsDF[nFor,PLRETPOS("BYT_DESSEG",aHeaderDF)]
						BYT->BYT_M_ARCO := aColsDF[nFor,PLRETPOS("BYT_M_ARCO",aHeaderDF)]
						BYT->BYT_DESARC := aColsDF[nFor,PLRETPOS("BYT_DESARC",aHeaderDF)]	
						BYT->BYT_CODPAD := aColsDF[nFor,PLRETPOS("BYT_CODPAD",aHeaderDF)]		
						BYT->BYT_CODPSA := aColsDF[nFor,PLRETPOS("BYT_CODPSA",aHeaderDF)]
						BYT->BYT_FACES  := aColsDF[nFor,PLRETPOS("BYT_FACES",aHeaderDF)]
						BYT->(MsUnLock())		
					EndIf   
				Endif
			Next		        		
        Endif
        
        If cTipoGuia $ "03#05" 
           BE4->(RecLock("BE4",.F.))
	           BE4->BE4_CODOPE := BCI->BCI_CODOPE
	           BE4->BE4_CODLDP := BCI->BCI_CODLDP
	           BE4->BE4_CODPEG := BCI->BCI_CODPEG
	           BE4->BE4_NUMERO := cNumGui
	           BE4->BE4_ORIMOV := cOriMov
	           BE4->BE4_SITUAC := IIF(lAliaEx,"3","1") // Se existir tela Nova Resumo - Bloqueia
           BE4->(MsUnLock())
        Endif   
       
        If PLSALIASEXI("B43") .and. Type('aColsB43') <> 'U' .and. Type('aHeaderB43') <> 'U' .and. Type('aVetTrabB43') <> 'U'                                                        			
			aChaveGen := {}                               			
			aadd(aChaveGen,{"B43_CODOPE",BCI->BCI_CODOPE})
			aadd(aChaveGen,{"B43_CODLDP",BCI->BCI_CODLDP})
			aadd(aChaveGen,{"B43_CODPEG",BCI->BCI_CODPEG})
			aadd(aChaveGen,{"B43_NUMERO",cNumGui})
			aadd(aChaveGen,{"B43_ORIMOV",cOriMov})
			PLUPTCOLS("B43",aColsB43,aHeaderB43,aVetTrabB43,nOpc,aChaveGen,.T.)
        Endif    
        
      
        BD6->(DbSetOrder(1))
        If BD6->(MsSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))

           If ! lAltUsr .And. BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG) <> &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")
              lAltUsr    := .T.
              cMatrOrig  := BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)
              cMatrNova  := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")
              cMatrCNova := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_DIGITO")
              cAnoMesBDH := BD6->(BD6_ANOPAG+BD6_MESPAG)
           Endif

           While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
                                       xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))
                 lDesBBD7 := .F.
                                       
                 BR8->(DbSetOrder(1))
                 BR8->(MsSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO)))
                 
                 aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,If(Empty(BD6->BD6_DATPRO),&(cAlias+"->"+cAlias+"_DATPRO"),BD6->BD6_DATPRO),;
                                      BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,"",BD6->(BD6_CODLOC+BD6_LOCAL),;
                                      If(Empty(BD6->BD6_DATPRO),&(cAlias+"->"+cAlias+"_DATPRO"),BD6->BD6_DATPRO),"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"1","1",;
                                      nil,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(BD6->BD6_TIPGUI=='04'))

                 BD6->(RecLock("BD6",.F.))

                 aCposPad := Eval( { || DbSelectArea(cAlias), DbStruct() })
                 For nForCpo := 1 To Len(aCposPad)
                     If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_HORPRO"
                        If ! Empty(BD6->BD6_HORPRO)
                           Loop
                        Endif
                     Endif             

                     If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_QUACOB"
                        Loop
                     Endif             
                     
                     If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_GUIACO"
                        Loop
                     Endif             
                     
                     If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_BLOPAG"
                        Loop
                     Endif             

                     If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_MOTBPG"
                        Loop
                     Endif             

                     If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_DESBPG"
                        Loop
                     Endif             

                     If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_VLRAPR"
                        Loop
                     Endif                                              
                     
                     If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_STATUS"
                        If ! Empty(BD6->BD6_STATUS)
                        	Loop                  
                        Endif
                     Endif             
                        
                     If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_DATPRO" 
                        If ! Empty(BD6->BD6_DATPRO)
                           Loop
                        Endif
                     Endif       
                     
                     If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_CODESP"
                        If ! Empty(BD6->BD6_CODESP)
                        	Loop                  
                        Endif
                     Endif  

                     If AllTrim(aCposPad[nForCpo,1]) $ PlRtCpoNGrv(nOpc,cAlias,cTipoGuia)
                    	Loop                 
                     Endif
                           
                     cMacro := ("BD6->BD6_"+Subs(aCposPad[nForCpo,1],5,10))
                     If Type(cMacro) <> "U"
                        cCampoOri := cAlias+"->"+cAlias+"_"+Subs(aCposPad[nForCpo,1],5,10)
                        &(cMacro) := &(cCampoOri)
                     Endif   
                 Next     

                 If lAltUsr .And. lBD6_MATCOB .And. ! Empty(BD6->BD6_MATCOB)
                    BD6->BD6_MATCOB := cMatrCNova
                    If lBD6_ENVCON .And. BD6->BD6_ENVCON == "1" .And. BD6->BD6_MOTBPG == __aCdCri091[1]
                       lDesBBD7        := .T.
                       BD6->BD6_BLOPAG := "0"
                       BD6->BD6_MOTBPG := ""
                       BD6->BD6_DESBPG := ""
                       BD6->BD6_ENVCON := ""
                    Endif
                 Endif   
                 
                 If aCodTab[1]
                    BD6->BD6_CODTAB := aCodTab[3]
                    BD6->BD6_ALIATB := aCodTab[4]
                 Endif 

				//иммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╩
				//╨ Verifica o Calculo do Horario Especial.									╨
				//хммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪  
				If lBD5_TIPADM
						
						cHorCir := BD5->BD5_HORPRO
						dDatAna	:= BD5->BD5_DATPRO
						cTipAdm := BD5->BD5_TIPADM
						lHorEspec := GetNewPar("MV_PLSHESP",.F.) //conceito para pagar horario especial so para urgencia e emergencia 

						If !Empty(cHorCir)
						
							BY5->(DbSetOrder(1)) //BY5_FILIAL, BY5_CODIGO, BY5_CODINT, BY5_CODHON, BY5_CODATI
							BF8->(DbSetOrder(1)) //BF8_FILIAL, BF8_CODINT, BF8_CODIGO
							
							cCodAti := GetNewPar("MV_PLSGHEP","001")
							BAS->(DbSetOrder(2))
							cCodRda := BD5->BD5_CODRDA
							cCodInt := BD5->BD5_CODOPE
							cCodTab := BD6->BD6_CODTAB
							
							lFlag := .T.
							If lHorEspec
								lFlag := .F.
								If AllTrim(cTipAdm) $ AllTrim(cUrgEmer)
									lFlag := .T.
								Endif	
							Endif
						
							If lFlag .and. BY5->(MsSeek(xFilial("BY5")+cCodRda+cCodInt+cCodTab))
								
								If lBY5_VIGINI .And. lBY5_VIGFIN
									While BY5->BY5_CODIGO ==  cCodRda .And. BY5->BY5_CODINT == cCodInt .And. ALLTRIM(BY5->BY5_CODHON) == ALLTRIM(cCodTab)
										If  ( (Dtos(dDatAna) >= Dtos( BY5->BY5_VIGINI )) .Or. Empty( BY5->BY5_VIGINI )) .And.;
											( (Dtos(dDatAna) <= Dtos( BY5->BY5_VIGFIN )) .Or. Empty( BY5->BY5_VIGFIN )) 
												cCodAti		:= BY5->BY5_CODATI
												nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir)
										
										EndIf
										BY5->(dbSkip())
									EndDo
								Else
									cCodAti		:= BY5->BY5_CODATI
									nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir)
								EndIf
								
							ElseIf lFlag .and. BF8->(MsSeek(xFilial("BF8")+cCodInt+cCodTab)) .And.;
								!Empty(BF8->BF8_CODATI)
								cCodAti		:= BF8->BF8_CODATI
								nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir)
							ElseIf lFlag .and. BAS->(MsSeek(xFilial("BAS")+cCodAti))
								nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir)
							Else
								nPerHE		:= 0
							EndIf
							
							If ExistBLock("PLSHRESP")
								nPerHE		:= ExecBlock("PLSHRESP",.F.,.F.,{nPerHE,dDatAna,cHorCir,cCodTab,.f.,.f.,cCodPad,cCodPro,.f.})
							Endif
			
							//иммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╩
							//╨ Caso haja incidencia de H.E. registra a % no campo.						╨
							//хммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪
							If nPerHE > 0
								BD6->BD6_PERHES := nPerHE
							Endif
							
						EndIf
						
					
		 		Endif
                 
                 BD6->BD6_MODCOB := BA3->BA3_MODPAG
                 If lBQC_ENTFIL
                    BD6->BD6_TIPUSR := If(BG9->BG9_TIPO=="1",BA3->BA3_TIPOUS,IF(BQC->BQC_ENTFIL=="1","3",BA3->BA3_TIPOUS))
                 Else
                    BD6->BD6_TIPUSR := BA3->BA3_TIPOUS
                 Endif   
                 BD6->BD6_INTERC := If(BA3->BA3_CODEMP==cGrpEmpInt,"1","0")
                 BD6->BD6_TIPINT := If(BA3->BA3_CODEMP==cGrpEmpInt,BT5->BT5_TIPOIN,"0") 
                 BD6->BD6_OPEORI := cOpeOri
                 BD6->BD6_CODPLA := cCodPla
          
                 If BD6->BD6_STATUS <> '1' .And. !Empty(cCodBlo) //Nao Autorizado
				    BD6->BD6_BLOPAG := '1'
				    BD6->BD6_MOTBPG := cCodBlo
				    BD6->BD6_DESBPG := cDesBlo
				    
				    BD6->BD6_BLOCPA := '1'
				    BD6->BD6_MOTBPF := cCodBlo
				    BD6->BD6_DESBPF := cDesBlo
			     EndIf
			     If IsInCallStack("PLSA500MOV")              
				     	 BD6->BD6_LIBERA := '0'		
	      		     Endif
                 If cTipoGuia == "03" .And. lBD6_SALDO
                 	BD6->BD6_SALDO := BD6->BD6_QTDPRO
				 Endif
                 
                 BD6->(MsUnLock())   

                 If nOpc == K_Incluir
                    // so entra aqui uma vez, para fins de otimizacao
                 	If  Type('oBrwBD7') == "O" .and. Len(aUniAti) == 0
                    	_aColsBD7 := oBrwBD7:RetAcols()
                    	_nPosSeq  := PLRETPOS("BD7_SEQUEN",oBrwBD7:aHeader,.F.)
                    	_nPosUni  := PLRETPOS("BD7_CODUNM",oBrwBD7:aHeader,.F.)                                  
                    	_nPosLan  := PLRETPOS("BD7_NLANC" ,oBrwBD7:aHeader,.F.)                                  
                    	If _nPosSeq > 0 .and. _nPosUni > 0 .and. _nPosLan > 0 
	                    	For nI:=1 to Len(_aColsBD7)                     
	                    		//se nao estah deletado
	                    		If !_aColsBD7[nI][Len(_aColsBD7[nI])] 
	                    			aadd(aUniAti,{_aColsBD7[nI][_nPosSeq],_aColsBD7[nI][_nPosUni],_aColsBD7[nI][_nPosLan]})
	                    		endif
	                    	Next
                    	Endif
                    Endif
                    PLS720IBD7(&(cAlias+"->"+cAlias+"_PACOTE"),BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
                               BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",;
                               BD6->BD6_SEQUEN,BCL->BCL_CDORIT,BCL->BCL_TIPGUI,BD6->BD6_DATPRO,NIL,NIL,aUniAti,NIL,NIL,NIL,cCodpla,aMatCom,aPartic)
                 Else
                    BD7->(DbSetOrder(1))
                    If BD7->(MsSeek(xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")+BD6->BD6_SEQUEN)))
						aCompo := PLSCOMEVE(BD6->BD6_CODTAB,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODOPE,BD6->BD6_DATPRO)

                       While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
                                                   xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")+BD6->BD6_SEQUEN)
                             BD7->(RecLock("BD7",.F.))
	                             BD7->BD7_OPEUSR := BD6->BD6_OPEUSR
	                             BD7->BD7_CODEMP := BD6->BD6_CODEMP
	                             BD7->BD7_MATRIC := BD6->BD6_MATRIC
	                             BD7->BD7_TIPREG := BD6->BD6_TIPREG
	                             BD7->BD7_CODEMP := BD6->BD6_CODEMP
	                             BD7->BD7_CODPLA := BD6->BD6_CODPLA
	                             BD7->BD7_INTERC := BD6->BD6_INTERC
	                             BD7->BD7_TIPINT := BD6->BD6_TIPINT
	                             BD7->BD7_USUINT := BD6->BD6_USUINT
	                             BD7->BD7_TIPUSR := BD6->BD6_TIPUSR
	                             BD7->BD7_MODCOB := BA3->BA3_MODPAG
	                             
	                             If lBD7_DTDIG1 .and. Empty(BD7->BD7_DTDIG1)
	                             	BD7->BD7_DTDIG1 := dDataBase
	                             endif
	                             //ATENCAO!! TEM QUE SER ASSIM POIS O CARA PODE IR LA NO BD7 E MUDAR A ESPECIALIDADE DO PRESTADOR
	                             //NAO POSSO SEMPRE LIMPAR O BD7 POIS O VALOR DA US PODE ESTAR RELACIONADO A ESPECIALIADE
	                             //E EVENTUALMENTE O USUARIO VAI ALTERAR A ESPECIALIDADE 
	                             //ANALISAR FUTURAMENTE
	                             If Empty(BD7->BD7_CODESP)
		                             BD7->BD7_CODESP := BD6->BD6_CODESP
		                         Endif
	                          	 BD7->BD7_DESESP := Posicione("BAQ",1,xFilial("BAQ")+BAX->BAX_CODINT+BD7->BD7_CODESP,"BAQ_DESCRI")	                             
	                             BD7->BD7_DATPRO := BD6->BD6_DATPRO
	                             BD7->BD7_CC     := BD6->BD6_CC
	                             
	                             If lBD7_SEQIMP .And. lBD6_SEQIMP
	                                BD7->BD7_SEQIMP := BD6->BD6_SEQIMP
	                             Endif   
	                             
	                             If lBD7_CLAINS .And. lBQC_CLAINS .And. FindFunction("PLSCLAINS")
	                                BD7->BD7_CLAINS := PLSCLAINS() //Considera o BD6 posicionado!!!
	                             Endif              
	                             
						         If lBD7_NOMUSR
						             BD7->BD7_NOMUSR := BD6->BD6_NOMUSR 
						         Endif                      
								 BD7->BD7_CODLOC := subs(BD7->BD7_LOCATE,1,3)
	                             BD7->BD7_LOCAL  := subs(BD7->BD7_LOCATE,4,3)
	
	                             If lDesBBD7
	                                BD7->BD7_BLOPAG := "0"
	                                BD7->BD7_MOTBLO := ""
	                                BD7->BD7_DESBLO := ""    	
	                             Endif
							     
							      If lBD7_ESPSOL
							             BD7->BD7_ESPSOL := BD6->BD6_ESPSOL
							      Endif   
							
							      If lBD7_ESPEXE .and. (Empty(BD7->BD7_ESPEXE) .or. BD6->BD6_CDPFRE == BD7->BD7_CDPFPR)
							             BD7->BD7_ESPEXE := BD6->BD6_ESPEXE
							      Endif   
							
								// Se na composiГЦo a unidade de medida estiver configurado para calcular Hor. Especial...
								If (nPosUnd := Ascan(aCompo,{|x| AllTrim(x[1]) == AllTrim(BD7->BD7_CODUNM)})) > 0
									If aCompo[nPosUnd,10] == "1" .AND. aCompo[nPosUnd,18]
										BD7->BD7_PERHES := BD6->BD6_PERHES
									Else
										BD7->BD7_PERHES := 0
									EndIf 
									
								    If lBD7_PERPRO .and. Len(aCompo[nPosUnd]) >= 19
								 		BD7->BD7_PERPRO := aCompo[nPosUnd,19]       
						            Endif
						          
								EndIf

                             BD7->(MsUnLock())

                       BD7->(DbSkip())
                       Enddo      
                    Endif
                 Endif              
                 If Existblock("P720GRVG")
                 	Execblock("P720GRVG",.f.,.f.,{xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")),;//chave da guia
                 								  nOpc,;//nopc padrao
                 								  '2'})//de onde foi chamado o pto de entrada
                 Endif 
                                 
           		 BD6->(DbSkip())                   
           		 
           Enddo
           
        Endif
        
ElseIf nOpc == K_Excluir .And. ( cTipoGuia $ "01,02,03,04,05,06,10" .Or. cGuiRel $ "01,02,03,04,05,06,10" )

        BD6->(DbSetOrder(1))
        
        While BD6->(MsSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+cNumGui+cOriMov)))
              BD6->(RecLock("BD6",.F.))
              BD6->(DbDelete())
              BD6->(MsUnLock())    
        Enddo

        BD7->(DbSetOrder(1))
        While BD7->(MsSeek(xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+cNumGui+cOriMov)))
              BD7->(RecLock("BD7",.F.))
              BD7->(DbDelete())
              BD7->(MsUnLock())    
        Enddo
                          
        If PlsAliasExi("B43")
	        B43->(DbSetOrder(1))
	        While B43->(MsSeek(xFilial("B43")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+cNumGui+cOriMov)))
	              B43->(RecLock("B43",.F.))
	              B43->(DbDelete())
	              B43->(MsUnLock())    
	        Enddo
        Endif
        
        If PlsAliasExi("B11")
	        B11->(DbSetOrder(1))
	        While B11->(MsSeek(xFilial("B11")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+cNumGui+cOriMov)))
	              B11->(RecLock("B11",.F.))
	              B11->(DbDelete())
	              B11->(MsUnLock())    
	        Enddo
        Endif
        
ElseIf ( nOpc == K_Cancel .Or. nOpc == K_Desbloq .Or. nOpc == K_Bloqueio ) 

       cChaveBDH := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+;
                     &(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_ANOPAG")+&(cAlias+"->"+cAlias+"_MESPAG")+&(cAlias+"->"+cAlias+"_SEQPF")

       BDH->(DbSetOrder(3))
       If BDH->(DbSeek(xFilial("BDH")+cChaveBDH))  
          PLSM180Del() //Se esta consolidado exclui todos as ligacoes de eventos relativos a esta consolidacao
          BDH->(RecLock("BDH",.F.)) //Exclui a consolidacao referente a guia atual e a outras que estajam ligadas
          BDH->(DbDelete())
          BDH->(MsUnLock())
       Endif   
       cMes := SUBSTR(DTOC(dDataBase),4,2)//variАvel para armazenar o mЙs em que a guia foi gerada
       cAno := SUBSTR(DTOC(dDataBase),7,4)//variАvel para armazenar o ano em que a guia foi gerada
       If nOpc == K_Desbloq //Desbloqueio pode refazer competencia de guia...
          If GetNewPar("MV_PLMDTPB","0") == "0"
             aRetAux := PLSXVLDCAL(dDataBase,PLSINTPAD(),.T.,"","")
			  //taratamento para que a guia nЦo suma do acols qdo desbloqueada em mЙs posterior
             If cAlias+"->"+cAlias+"_ANOPAG" <> cAno .OR.  cAlias+"->"+cAlias+"_MESPAG" <> cMes
                aRetAux[4] := cAno
                aRetAux[5] := cMes
             Endif   
          Else         
             aRetAux := PLSXVLDCAL(&(cAlias+"->"+cAlias+"_DATPRO"),PLSINTPAD(),.T.,"","")
          Endif   
       Endif   
       //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
       //Ё Ponto de Entrada para tratamento da data de competencia no momento do  desbloqueioЁ
       //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
       If ExistBlock("PL720COMPE")
          aRetAux := ExecBlock("PL720COMPE",.F.,.F.,{aRetAux,&(cAlias+"->"+cAlias+"_DATPRO"),&(cAlias+"->"+cAlias+"_ANOPAG"),&(cAlias+"->"+cAlias+"_MESPAG")})
       Endif
       DbSelectArea(cAlias)
       RecLock(cAlias,.F.)                             
       
       If     nOpc == K_Cancel
              &(cAlias+"->"+cAlias+"_SITUAC") := "2" //Cancelado
       ElseIf nOpc == K_Desbloq                 
              &(cAlias+"->"+cAlias+"_SITUAC") := "1" //Ativo                    
	          &(cAlias+"->"+cAlias+"_MOTBLO") := ""		// limpa codigo do bloqueio
              
       ElseIf nOpc == K_Bloqueio
              &(cAlias+"->"+cAlias+"_SITUAC") := "3" //Bloqueado                
       Endif                                    

       If nOpc == K_Desbloq .And. aRetAux[1]
          &(cAlias+"->"+cAlias+"_ANOPAG") := aRetAux[4]
          &(cAlias+"->"+cAlias+"_MESPAG") := aRetAux[5]
       Endif

       If nOpc == K_Bloqueio .And. &(cAlias+"->(FieldPos('"+cAlias+"_MOTBLO'))") > 0 
          &(cAlias+"->"+cAlias+"_MOTBLO") := cMotBlo
	   EndIf    
	   
       MsUnLock()

       BD6->(DbSetOrder(1))
       If BD6->(MsSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))
          While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
                                       xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))
                BD6->(RecLock("BD6",.F.))
                If     nOpc == K_Cancel
                       BD6->BD6_SITUAC := "2" //Cancelado
                ElseIf nOpc == K_Desbloq                 
                       BD6->BD6_SITUAC := "1" //Ativo
                       If aRetAux[1]                
                          BD6->BD6_ANOPAG := aRetAux[4]
                          BD6->BD6_MESPAG := aRetAux[5]
                       Endif   
                ElseIf nOpc == K_Bloqueio
                       BD6->BD6_SITUAC := "3" //Bloqueado
                Endif                                    
                BD6->(MsUnLock())    
                 
          BD6->(DbSkip())
          Enddo
       Endif         

       BD7->(DbSetOrder(1))
       If BD7->(MsSeek(xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))
          While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV) == ;
                                       xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))
                  
                BD7->(RecLock("BD7",.F.))
                If     nOpc == K_Cancel
                       BD7->BD7_SITUAC := "2" //Cancelado
                ElseIf nOpc == K_Desbloq                 
                       BD7->BD7_SITUAC := "1" //Ativo
                       If aRetAux[1]                
                          BD7->BD7_ANOPAG := aRetAux[4]
                          BD7->BD7_MESPAG := aRetAux[5]
                       Endif   
                ElseIf nOpc == K_Bloqueio
                       BD7->BD7_SITUAC := "3" //Bloqueado
                Endif                
                BD7->(MsUnLock())    

          BD7->(DbSkip())
          Enddo
       Endif         
      If (nOpc == K_Desbloq .OR. nOpc == K_Bloqueio) .And. GetNewPar("MV_PLATIOD","0") == "1" .AND. GetNewPar("MV_PLADPAG","0") == "1"
				PLS90CRDB(	&(cAlias+"->"+cAlias+"_OPERDA"),&(cAlias+"->"+cAlias+"_CODRDA"),&(cAlias+"->"+cAlias+"_CODLDP"),&(cAlias+"->"+cAlias+"_CODPEG"),&(cAlias+"->"+cAlias+"_NUMERO"),;
	        					&(cAlias+"->"+cAlias+"_OPEUSR"),&(cAlias+"->"+cAlias+"_CODEMP"),&(cAlias+"->"+cAlias+"_MATRIC"),&(cAlias+"->"+cAlias+"_TIPREG"),&(cAlias+"->"+cAlias+"_CONEMP"),;
	        					&(cAlias+"->"+cAlias+"_VERCON"),GetNewPar("MV_PLCDADD","900"),nOpc)
	  Endif
	  
ElseIf ( nOpc == K_Incluir .Or. nOpc == K_Alterar ) .And. ( cTipoGuia $ "04" .Or. cGuiRel $ "04" )

        DbSelectArea(cAlias)
        RecLock(cAlias,.F.)
        If Type('oBrwPro') == "O"         
               nPosQtd := PLRETPOS("B45_QTDPRO",oBrwPro:aHeader)
               aEval(oBrwPro:aCols,{|x| If(!x[Len(oBrwPro:aHeader)+1],nQtdTot += x[nPosQtd],nil) })
               &(cAlias+"->"+cAlias+"_QTDEVE") := nQtdTot
        Endif       
        MsUnLock()
       
        BD6->(DbSetOrder(1))
        If BD6->(MsSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))

           If ! lAltUsr .And. BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG) <> &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")
           
              lAltUsr    := .T.
              cMatrOrig  := BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)
              cMatrNova  := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")
              cMatrCNova := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_DIGITO")
              cAnoMesBDH := BD6->(BD6_ANOPAG+BD6_MESPAG)
              
           Endif

           While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
                                       xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))
                                       
                 BR8->(DbSetOrder(1))
                 BR8->(MsSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO)))
                 
                 aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,;
                                      BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,"",BD6->(BD6_CODLOC+BD6_LOCAL),;
                                      BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"1","1",nil,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(BD6->BD6_TIPGUI=='04'))

                 BD6->(RecLock("BD6",.F.))

                 aCposPad := Eval( { || DbSelectArea(cAlias), DbStruct() })
                 For nForCpo := 1 To Len(aCposPad)
                     If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_HORPRO"
                        If ! Empty(BD6->BD6_HORPRO)
                           Loop
                        Endif
                     Endif             

                     If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_BLOPAG"
                        Loop
                     Endif             

                     If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_MOTBPG"
                        Loop
                     Endif             

                     If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_DESBPG"
                        Loop
                     Endif             

                     If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_VLRAPR"
                        Loop
                     Endif             
                        
                     If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_DATPRO" 
                        If ! Empty(BD6->BD6_DATPRO)
                           Loop
                        Endif
                     Endif       

                     If AllTrim(aCposPad[nForCpo,1]) $ PlRtCpoNGrv(nOpc,cAlias,cTipoGuia)
                    	Loop                 
                     Endif
                           
                     cMacro := ("BD6->BD6_"+Subs(aCposPad[nForCpo,1],5,10))
                     If Type(cMacro) <> "U"
                        cCampoOri := cAlias+"->"+cAlias+"_"+Subs(aCposPad[nForCpo,1],5,10)
                        &(cMacro) := &(cCampoOri)
                     Endif   
                 Next  
                 If aCodTab[1]
                    BD6->BD6_CODTAB := aCodTab[3]
                    BD6->BD6_ALIATB := aCodTab[4]
                 Endif   
                 
                 BD6->BD6_MODCOB := BA3->BA3_MODPAG
                 If lBQC_ENTFIL
                    BD6->BD6_TIPUSR := If(BG9->BG9_TIPO=="1",BA3->BA3_TIPOUS,IF(BQC->BQC_ENTFIL=="1","3",BA3->BA3_TIPOUS))
                 Else
                    BD6->BD6_TIPUSR := BA3->BA3_TIPOUS
                 Endif   
                 BD6->BD6_INTERC := If(BA3->BA3_CODEMP==cGrpEmpInt,"1","0")
                 BD6->BD6_TIPINT := If(BA3->BA3_CODEMP==cGrpEmpInt,BT5->BT5_TIPOIN,"0") 
                 BD6->BD6_OPEORI := cOpeOri
                 BD6->BD6_CODPLA := cCodPla

                 If BD6->BD6_STATUS <> '1' .And. !Empty(cCodBlo) //Nao Autorizado
				    BD6->BD6_BLOPAG := '1'
				    BD6->BD6_MOTBPG := cCodBlo
				    BD6->BD6_DESBPG := cDesBlo
				    
				    BD6->BD6_BLOCPA := '1'
				    BD6->BD6_MOTBPF := cCodBlo
				    BD6->BD6_DESBPF := cDesBlo
			     EndIf
                 
                 BD6->(MsUnLock())    
				
				 If &(cAlias+"->(FieldPos('"+cAlias+"_REGATE'))") > 0 .and. &(cAlias+"->(FieldPos('"+cAlias+"_GUIINT'))") > 0 .and. &(cAlias+"->(FieldPos('"+cAlias+"_REGFOR'))") > 0
         			cMatricUsr:=&(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_DIGITO")
					_uVar := PLSUSRINTE(cMatricUsr,BD6->BD6_DATPRO,BD6->BD6_HORPRO,.T.,.F.,cAlias)
   					aArea      := GetArea()
   					DbSelectArea(cAlias)
 					RecLock(cAlias,.F.)
   
					If ValType(_uVar) == "A"
						If Len(_uVar) > 0
							&(cAlias+"->"+cAlias+"_REGATE") := iif(_uVar[1],"1","2")
				   			If &(cAlias+"->"+cAlias+"_REGATE") == "1" .and. Empty(&(cAlias+"->"+cAlias+"_GUIINT")) 
									&(cAlias+"->"+cAlias+"_GUIINT") := _uVar[2]+_uVar[3]+_uVar[4]+_uVar[5]
			     			Endif
						Else
							&(cAlias+"->"+cAlias+"_REGATE") := "2"
						Endif
					Else
	   					&(cAlias+"->"+cAlias+"_REGATE") := iif(_uVar,"1","2")
						If &(cAlias+"->"+cAlias+"_REGATE") == "1" .and. Empty(&(cAlias+"->"+cAlias+"_GUIINT"))
							&(cAlias+"->"+cAlias+"_GUIINT") := "N/A"
						Endif
					Endif
	
					MsUnlock()
					RestArea(aArea)
				Endif
				
				
				 //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				 //Ё Grava os BD7 com base nos B47						                 Ё
				 //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды			             
				 PLSB47BD7(aHeadB47,aColsB47,BD6->(BD6_CODPAD+BD6_CODPRO))
				 
           BD6->(DbSkip())
           EndDo
        EndIf
        
ElseIf ( nOpc == K_Incluir .Or. nOpc == K_Alterar ) .And. ( cTipoGuia $ "05" .Or. cGuiRel $ "05" )

	DbSelectArea(cAlias)
	RecLock(cAlias,.F.)
	If Type('oBrwPro') == "O"
		nPosQtd := PLRETPOS("B0J_QTDPRO",oBrwPro:aHeader)
		aEval(oBrwPro:aCols,{|x| If(!x[Len(oBrwPro:aHeader)+1],nQtdTot += x[nPosQtd],nil) })
		&(cAlias+"->"+cAlias+"_QTDEVE") := nQtdTot
	Endif
	MsUnLock()
	       
	nRecBE4 := BE4->(Recno())
	nOrdBE4 := BE4->(IndexOrd())        
	dDtAlta := &(cAlias+"->"+cAlias+"_DTALTA")
	cTipAlt := &(cAlias+"->"+cAlias+"_TIPALT")
	cHrAlta := &(cAlias+"->"+cAlias+"_HRALTA")
	cTipFat := &(cAlias+"->"+cAlias+"_TIPFAT")
	cTipAl1 := Posicione('BIY',1,xFilial('BIY')+&(cAlias+"->"+cAlias+"_CODOPE")+&(cAlias+"->"+cAlias+"_TIPALT"),'BIY_MOTSAI')
	cGuiInt := ""
							
	If !Empty(&(cAlias+"->"+cAlias+"_GUIINT")) 
		//se eu estou digitando um resumo com tipo de faturamento total eu tenho que ir na solicitacao e fechar ela
		If cTipFat == 'T' .and. alltrim(cTipAl1) <> '31' //tabela de dominio tipo de saida por transferencia para outro estabelecimento
		    cGuiInt := &(cAlias+"->"+cAlias+"_GUIINT")
		    cSql := " SELECT R_E_C_N_O_ REC FROM "+RetSqlName('BE4')
		    cSql += " WHERE BE4_FILIAL = '"+xFilial('BE4')+"'"
		    cSql += " AND BE4_CODOPE   = '"+substr(cGuiInt,1,4)+"'"
		    cSql += " AND BE4_CODLDP   = '"+substr(cGuiInt,5,4)+"'"
		    cSql += " AND BE4_CODPEG   = '"+substr(cGuiInt,9,8)+"'"
		    cSql += " AND BE4_NUMERO   = '"+substr(cGuiInt,17,8)+"'"
		    cSql += " AND D_E_L_E_T_   = ' '"
		    PlsQuery(cSql,'TrbBe4d')
		    If !TrbBe4d->(Eof())
					BE4->(DbGoTo(TrbBe4d->(REC)))      
					BE4->(RecLock("BE4",.F.))
						BE4->BE4_DTALTA := dDtAlta
						BE4->BE4_HRALTA := cHrAlta
						BE4->BE4_TIPFAT := cTipFat
						BE4->BE4_TIPALT := cTipAlt
					BE4->(MsUnLock())			
			Endif
			TrbBe4d->(DbCloseArea())
		Endif
		
	Endif

	BE4->(DbSetORder(nOrdBE4))
	BE4->(DbGoto(nRecBE4))

   If PLSALIASEXI("B43") .and. Type('aColsB43') <> 'U' .and. Type('aHeaderB43') <> 'U' .and. Type('aVetTrabB43') <> 'U'                                                        			
		aChaveGen := {}                               			
		aadd(aChaveGen,{"B43_CODOPE",BCI->BCI_CODOPE})
		aadd(aChaveGen,{"B43_CODLDP",BCI->BCI_CODLDP})
		aadd(aChaveGen,{"B43_CODPEG",BCI->BCI_CODPEG})
		aadd(aChaveGen,{"B43_NUMERO",cNumGui})
		aadd(aChaveGen,{"B43_ORIMOV",cOriMov})
		PLUPTCOLS("B43",aColsB43,aHeaderB43,aVetTrabB43,nOpc,aChaveGen,.T.)
   Endif    
	
	BD6->(DbSetOrder(1))
	If BD6->(MsSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))
		
		If ! lAltUsr .And. BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG) <> &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")

			lAltUsr    := .T.
			cMatrOrig  := BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)
			cMatrNova  := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")
			cMatrCNova := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_DIGITO")
			cAnoMesBDH := BD6->(BD6_ANOPAG+BD6_MESPAG)

		Endif
		
		While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
									xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))
			
			BR8->(DbSetOrder(1))
			BR8->(MsSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO)))
			
			aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,;
								 BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,"",BD6->(BD6_CODLOC+BD6_LOCAL),;
								 BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"1","1",nil,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(BD6->BD6_TIPGUI=='04'))
			
			BD6->(RecLock("BD6",.F.))
			
			aCposPad := Eval( { || DbSelectArea(cAlias), DbStruct() })
			For nForCpo := 1 To Len(aCposPad)
				If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_HORPRO"
					If ! Empty(BD6->BD6_HORPRO)
						Loop
					Endif
				Endif
				
				If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_BLOPAG"
					Loop
				Endif
				
				If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_MOTBPG"
					Loop
				Endif
				
				If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_DESBPG"
					Loop
				Endif
				
				If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_VLRAPR"
					Loop
				Endif
				
				If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_DATPRO"
					If ! Empty(BD6->BD6_DATPRO)
						Loop
					Endif
				Endif
				
				If AllTrim(aCposPad[nForCpo,1]) $ PlRtCpoNGrv(nOpc,cAlias,cTipoGuia)
					Loop
				Endif
				
				cMacro := ("BD6->BD6_"+Subs(aCposPad[nForCpo,1],5,10))
				If Type(cMacro) <> "U"
					cCampoOri := cAlias+"->"+cAlias+"_"+Subs(aCposPad[nForCpo,1],5,10)
					&(cMacro) := &(cCampoOri)
				Endif
			Next
			If aCodTab[1]
				BD6->BD6_CODTAB := aCodTab[3]
				BD6->BD6_ALIATB := aCodTab[4]
			Endif
			
			BD6->BD6_MODCOB := BA3->BA3_MODPAG
			If lBQC_ENTFIL
				BD6->BD6_TIPUSR := If(BG9->BG9_TIPO=="1",BA3->BA3_TIPOUS,IF(BQC->BQC_ENTFIL=="1","3",BA3->BA3_TIPOUS))
			Else
				BD6->BD6_TIPUSR := BA3->BA3_TIPOUS
			Endif                         
			
			BD6->BD6_INTERC := If(BA3->BA3_CODEMP==cGrpEmpInt,"1","0")
			BD6->BD6_TIPINT := If(BA3->BA3_CODEMP==cGrpEmpInt,BT5->BT5_TIPOIN,"0")
			BD6->BD6_OPEORI := cOpeOri
			BD6->BD6_CODPLA := cCodPla
			
			If BD6->BD6_STATUS <> '1' .And. !Empty(cCodBlo)//Nao Autorizado
				BD6->BD6_BLOPAG := '1'
				BD6->BD6_MOTBPG := cCodBlo
				BD6->BD6_DESBPG := cDesBlo				
				BD6->BD6_BLOCPA := '1'
				BD6->BD6_MOTBPF := cCodBlo
				BD6->BD6_DESBPF := cDesBlo
			EndIf
			
			BD6->(MsUnLock())    
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			//Ё Grava os BD7 
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд			            
			
			If nOpc == K_Incluir
                    // so entra aqui uma vez, para fins de otimizacao
                 	If  Type('oBrwBD7') == "O" .and. Len(aUniAti) == 0
                    	_aColsBD7 := oBrwBD7:RetAcols()
                    	_nPosSeq  := PLRETPOS("BD7_SEQUEN",oBrwBD7:aHeader,.F.)
                    	_nPosUni  := PLRETPOS("BD7_CODUNM",oBrwBD7:aHeader,.F.)                                  
                    	_nPosLan  := PLRETPOS("BD7_NLANC" ,oBrwBD7:aHeader,.F.)                                  
                    	If _nPosSeq > 0 .and. _nPosUni > 0 .and. _nPosLan > 0 
	                    	For nI:=1 to Len(_aColsBD7)                     
	                    		//se nao estah deletado
	                    		If !_aColsBD7[nI][Len(_aColsBD7[nI])] 
	                    			aadd(aUniAti,{_aColsBD7[nI][_nPosSeq],_aColsBD7[nI][_nPosUni],_aColsBD7[nI][_nPosLan]})
	                    		endif
	                    	Next
                    	Endif
                    Endif
                    PLS720IBD7(nil,BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
                               BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",;
                               BD6->BD6_SEQUEN,BCL->BCL_CDORIT,BCL->BCL_TIPGUI,BD6->BD6_DATPRO,NIL,NIL,aUniAti,NIL,NIL,NIL,cCodpla,aMatCom,aPartic)
			
   			Else
                    BD7->(DbSetOrder(1))
                    If BD7->(MsSeek(xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")+BD6->BD6_SEQUEN)))
					aCompo := PLSCOMEVE(BD6->BD6_CODTAB,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODOPE,BD6->BD6_DATPRO)

                       While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
                                                   xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")+BD6->BD6_SEQUEN)
                             BD7->(RecLock("BD7",.F.))
                             BD7->BD7_OPEUSR := BD6->BD6_OPEUSR
                             BD7->BD7_CODEMP := BD6->BD6_CODEMP
                             BD7->BD7_MATRIC := BD6->BD6_MATRIC
                             BD7->BD7_TIPREG := BD6->BD6_TIPREG
                             BD7->BD7_CODEMP := BD6->BD6_CODEMP
                             BD7->BD7_CODPLA := BD6->BD6_CODPLA
                             BD7->BD7_INTERC := BD6->BD6_INTERC
                             BD7->BD7_TIPINT := BD6->BD6_TIPINT
                             BD7->BD7_USUINT := BD6->BD6_USUINT
                             BD7->BD7_TIPUSR := BD6->BD6_TIPUSR
                             BD7->BD7_MODCOB := BA3->BA3_MODPAG
                             
                             If lBD7_DTDIG1 .and. Empty(BD7->BD7_DTDIG1)
                             	BD7->BD7_DTDIG1 := dDataBase
                             endif
                             //ATENCAO!! TEM QUE SER ASSIM POIS O CARA PODE IR LA NO BD7 E MUDAR A ESPECIALIDADE DO PRESTADOR
	                         //NAO POSSO SEMPRE LIMPAR O BD7 POIS O VALOR DA US PODE ESTAR RELACIONADO A ESPECIALIADE
	                         //E EVENTUALMENTE O USUARIO VAI ALTERAR A ESPECIALIDADE
	                         If Empty(BD7->BD7_CODESP)    
	                             BD7->BD7_CODESP := BD6->BD6_CODESP
	                         Endif
                          	 BD7->BD7_DESESP := Posicione("BAQ",1,xFilial("BAQ")+BAX->BAX_CODINT+BD6->BD6_CODESP,"BAQ_DESCRI")
                             BD7->BD7_DATPRO := BD6->BD6_DATPRO
                             BD7->BD7_CC     := BD6->BD6_CC

                             If lBD7_SEQIMP .And. lBD6_SEQIMP
                                BD7->BD7_SEQIMP := BD6->BD6_SEQIMP
                             Endif   
                             
                             If lBD7_CLAINS .And. lBQC_CLAINS .And. FindFunction("PLSCLAINS")
                                BD7->BD7_CLAINS := PLSCLAINS() //Considera o BD6 posicionado!!!
                             Endif              

							 If lBD7_NOMUSR
					             BD7->BD7_NOMUSR := BD6->BD6_NOMUSR 
					         Endif                      
							 BD7->BD7_CODLOC := subs(BD7->BD7_LOCATE,1,3)
                             BD7->BD7_LOCAL  := subs(BD7->BD7_LOCATE,4,3)

                             If lDesBBD7
                                BD7->BD7_BLOPAG := "0"
                                BD7->BD7_MOTBLO := ""
                                BD7->BD7_DESBLO := ""    	
                             Endif

							// Se na composiГЦo a unidade de medida estiver configurado para calcular Hor. Especial...
							If (nPosUnd := Ascan(aCompo,{|x| AllTrim(x[1]) == AllTrim(BD7->BD7_CODUNM)})) > 0
								If aCompo[nPosUnd,10] == "1" .AND. aCompo[nPosUnd,18]
									BD7->BD7_PERHES := BD6->BD6_PERHES
								Else
									BD7->BD7_PERHES := 0
								EndIf 
								
							    If lBD7_PERPRO .and. Len(aCompo[nPosUnd]) >= 19
							 		BD7->BD7_PERPRO := aCompo[nPosUnd,19]       
					            Endif
					          
							EndIf
							If lBD7_ESPSOL
						 		BD7->BD7_ESPSOL := BD6->BD6_ESPSOL
						    Endif   
						
						    If lBD7_ESPEXE .and. (Empty(BD7->BD7_ESPEXE) .or. BD6->BD6_CDPFRE == BD7->BD7_CDPFPR)
						    	BD7->BD7_ESPEXE := BD6->BD6_ESPEXE
						    Endif   
						
							BD7->(MsUnLock())

                       		BD7->(DbSkip())
                       Enddo      
            		Endif
            Endif                   
			BD6->(dbSkip())
		Enddo
	Endif        
	
ElseIf ( nOpc == K_Incluir .Or. nOpc == K_Alterar ) .And. ( cTipoGuia $ "06,10" .Or. cGuiRel $ "06,10" )

	lHonor := .F.//( cTipoGuia $ "06" .Or. cGuiRel $ "06" )
	
	DbSelectArea(cAlias)
	RecLock(cAlias,.F.)
	If Type('oBrwPro') == "O"
		nPosQtd := PLRETPOS("B0E_QTDPRO",oBrwPro:aHeader)
		aEval(oBrwPro:aCols,{|x| If(!x[Len(oBrwPro:aHeader)+1],nQtdTot += x[nPosQtd],nil) })
		&(cAlias+"->"+cAlias+"_QTDEVE") := nQtdTot
	Endif
	MsUnLock()
	
	BD6->(DbSetOrder(1))
	cChave := Iif(cAlias == 'B0D',BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+BE4->(BE4_NUMERO+BE4_ORIMOV)),BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")))
	If BD6->(MsSeek(xFilial("BD6")+cChave))
		
		If ! lAltUsr .And. ;
			BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG) <> &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")
			
			lAltUsr    := .T.
			cMatrOrig  := BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)
			cMatrNova  := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")
			cMatrCNova := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_DIGITO")
			cAnoMesBDH := BD6->(BD6_ANOPAG+BD6_MESPAG)
		Endif
		
		While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
									xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))
			
			BR8->(DbSetOrder(1))
			BR8->(MsSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO)))
			
			aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,;
								 BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,"",BD6->(BD6_CODLOC+BD6_LOCAL),;
								 BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"1","1",nil,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(BD6->BD6_TIPGUI=='04'))
			
			BD6->(RecLock("BD6",.F.))
			
			aCposPad := Eval( { || DbSelectArea(cAlias), DbStruct() })
			For nForCpo := 1 To Len(aCposPad)
				If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_HORPRO"
					If ! Empty(BD6->BD6_HORPRO)
						Loop
					Endif
				Endif
				
				If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_BLOPAG"
					Loop
				Endif
				
				If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_MOTBPG"
					Loop
				Endif
				
				If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_DESBPG"
					Loop
				Endif
				
				If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_VLRAPR"
					Loop
				Endif
				
				If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_DATPRO"
					If ! Empty(BD6->BD6_DATPRO)
						Loop
					Endif
				Endif
				
				If AllTrim(aCposPad[nForCpo,1]) $ PlRtCpoNGrv(nOpc,cAlias,cTipoGuia)
					Loop
				Endif
				
				cMacro := ("BD6->BD6_"+Subs(aCposPad[nForCpo,1],5,10))
				If Type(cMacro) <> "U"
					cCampoOri := cAlias+"->"+cAlias+"_"+Subs(aCposPad[nForCpo,1],5,10)
					&(cMacro) := &(cCampoOri)
				Endif
			Next
			If aCodTab[1]
				BD6->BD6_CODTAB := aCodTab[3]
				BD6->BD6_ALIATB := aCodTab[4]
			Endif
			//иммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╩
			//╨ Verifica o Calculo do Horario Especial.									╨
			//хммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪  
			If lBD5_TIPADM
				
					cHorCir   := BD5->BD5_HORPRO
					dDatAna	  := BD5->BD5_DATPRO                                          
					cTipAdm	  := BD5->BD5_TIPADM
					lHorEspec := GetNewPar("MV_PLSHESP",.F.) //conceito para pagar horario especial so para urgencia e emergencia 

					If !Empty(cHorCir)
					
						BY5->(DbSetOrder(1)) //BY5_FILIAL, BY5_CODIGO, BY5_CODINT, BY5_CODHON, BY5_CODATI
						BF8->(DbSetOrder(1)) //BF8_FILIAL, BF8_CODINT, BF8_CODIGO
						
						cCodAti := GetNewPar("MV_PLSGHEP","001")
						BAS->(DbSetOrder(2))
						cCodRda := BD5->BD5_CODRDA
						cCodInt := BD5->BD5_CODOPE
						cCodTab := BD6->BD6_CODTAB
						    
						lFlag := .T.
						If lHorEspec
							lFlag := .F.
							If AllTrim(cTipAdm) $ AllTrim(cUrgEmer)
								lFlag := .T. 
							Endif	
						Endif
							
						If lFlag .and. BY5->(MsSeek(xFilial("BY5")+cCodRda+cCodInt+cCodTab))
							                               							
							If lBY5_VIGINI .And. lBY5_VIGFIN
								While !BY5->(Eof()) .and. BY5->BY5_CODIGO ==  cCodRda .And. BY5->BY5_CODINT == cCodInt .And. ALLTRIM(BY5->BY5_CODHON) == ALLTRIM(cCodTab)
										If  ( (Dtos(dDatAna) >= Dtos( BY5->BY5_VIGINI )) .Or. Empty( BY5->BY5_VIGINI )) .And.;
											( (Dtos(dDatAna) <= Dtos( BY5->BY5_VIGFIN )) .Or. Empty( BY5->BY5_VIGFIN )) 
											cCodAti		:= BY5->BY5_CODATI
											nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir)
										Endif
									BY5->(dbSkip())
								EndDo
							Else
								cCodAti		:= BY5->BY5_CODATI
								nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir)
							EndIf
							
						ElseIf lFlag .and. BF8->(MsSeek(xFilial("BF8")+cCodInt+cCodTab)) .And.;
							!Empty(BF8->BF8_CODATI)
							cCodAti		:= BF8->BF8_CODATI
							nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir)
						ElseIf lFlag .and. BAS->(MsSeek(xFilial("BAS")+cCodAti))
							nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir)
						Else
							nPerHE		:= 0
						EndIf
						
						If ExistBLock("PLSHRESP")
							nPerHE		:= ExecBlock("PLSHRESP",.F.,.F.,{nPerHE,dDatAna,cHorCir,cCodTab,.f.,.f.,cCodPad,cCodPro,.f.})
						Endif
		
						//иммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╩
						//╨ Caso haja incidencia de H.E. registra a % no campo.						╨
						//хммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪
						If nPerHE > 0
							BD6->BD6_PERHES := nPerHE
						Endif
						
					EndIf
				
			Endif
			
			BD6->BD6_MODCOB := BA3->BA3_MODPAG
			If lBQC_ENTFIL
				BD6->BD6_TIPUSR := If(BG9->BG9_TIPO=="1",BA3->BA3_TIPOUS,IF(BQC->BQC_ENTFIL=="1","3",BA3->BA3_TIPOUS))
			Else
				BD6->BD6_TIPUSR := BA3->BA3_TIPOUS
			Endif                         
			
			BD6->BD6_INTERC := If(BA3->BA3_CODEMP==cGrpEmpInt,"1","0")
			BD6->BD6_TIPINT := If(BA3->BA3_CODEMP==cGrpEmpInt,BT5->BT5_TIPOIN,"0")
			BD6->BD6_OPEORI := cOpeOri
			BD6->BD6_CODPLA := cCodPla
			
			If BD6->BD6_STATUS <> '1' .And. !Empty(cCodBlo)//Nao Autorizado
				BD6->BD6_BLOPAG := '1'
				BD6->BD6_MOTBPG := cCodBlo
				BD6->BD6_DESBPG := cDesBlo				
				BD6->BD6_BLOCPA := '1'
				BD6->BD6_MOTBPF := cCodBlo
				BD6->BD6_DESBPF := cDesBlo
			EndIf
			
			BD6->(MsUnLock())    
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			//Ё Grava os BD7 
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд			            
			
			If nOpc == K_Incluir
                    // so entra aqui uma vez, para fins de otimizacao
                 	If  Type('oBrwBD7') == "O" .and. Len(aUniAti) == 0
                    	_aColsBD7 := oBrwBD7:RetAcols()
                    	_nPosSeq  := PLRETPOS("BD7_SEQUEN",oBrwBD7:aHeader,.F.)
                    	_nPosUni  := PLRETPOS("BD7_CODUNM",oBrwBD7:aHeader,.F.)                                  
                    	_nPosLan  := PLRETPOS("BD7_NLANC" ,oBrwBD7:aHeader,.F.)                                  
                    	If _nPosSeq > 0 .and. _nPosUni > 0 .and. _nPosLan > 0 
	                    	For nI:=1 to Len(_aColsBD7)                     
	                    		//se nao estah deletado
	                    		If !_aColsBD7[nI][Len(_aColsBD7[nI])] 
	                    			aadd(aUniAti,{_aColsBD7[nI][_nPosSeq],_aColsBD7[nI][_nPosUni],_aColsBD7[nI][_nPosLan]})
	                    		endif
	                    	Next
                    	Endif
                    Endif
                    PLS720IBD7(nil,BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
                               BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",;
                               BD6->BD6_SEQUEN,BCL->BCL_CDORIT,BCL->BCL_TIPGUI,BD6->BD6_DATPRO,NIL,NIL,aUniAti,NIL,NIL,NIL,cCodpla,aMatCom,aPartic,, lHonor)
   			Else
                    BD7->(DbSetOrder(1))
                    If BD7->(MsSeek(xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")+BD6->BD6_SEQUEN)))
					aCompo := PLSCOMEVE(BD6->BD6_CODTAB,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODOPE,BD6->BD6_DATPRO)
					cDesEspBD7 := Posicione("BAQ",1,xFilial("BAQ")+BAX->BAX_CODINT+BD6->BD6_CODESP,"BAQ_DESCRI")

                       While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
                                                   xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")+BD6->BD6_SEQUEN)
                             BD7->(RecLock("BD7",.F.))
                             BD7->BD7_OPEUSR := BD6->BD6_OPEUSR
                             BD7->BD7_CODEMP := BD6->BD6_CODEMP
                             BD7->BD7_MATRIC := BD6->BD6_MATRIC
                             BD7->BD7_TIPREG := BD6->BD6_TIPREG
                             BD7->BD7_CODEMP := BD6->BD6_CODEMP
                             BD7->BD7_CODPLA := BD6->BD6_CODPLA
                             BD7->BD7_INTERC := BD6->BD6_INTERC
                             BD7->BD7_TIPINT := BD6->BD6_TIPINT
                             BD7->BD7_USUINT := BD6->BD6_USUINT
                             BD7->BD7_TIPUSR := BD6->BD6_TIPUSR
                             BD7->BD7_MODCOB := BA3->BA3_MODPAG
                             
                             If lBD7_DTDIG1 .and. Empty(BD7->BD7_DTDIG1)
                             	BD7->BD7_DTDIG1 := dDataBase
                             endif
                             
                             //ATENCAO!! TEM QUE SER ASSIM POIS O CARA PODE IR LA NO BD7 E MUDAR A ESPECIALIDADE DO PRESTADOR
	                         //NAO POSSO SEMPRE LIMPAR O BD7 POIS O VALOR DA US PODE ESTAR RELACIONADO A ESPECIALIADE
	                         //E EVENTUALMENTE O USUARIO VAI ALTERAR A ESPECIALIDADE
	                         If Empty(BD7->BD7_CODESP)		                         
	                             BD7->BD7_CODESP := BD6->BD6_CODESP
	                         Endif
                          	 BD7->BD7_DESESP := cDesEspBD7
                             BD7->BD7_DATPRO := BD6->BD6_DATPRO
                             BD7->BD7_CC     := BD6->BD6_CC

                             If lBD7_SEQIMP .And. lBD6_SEQIMP
                                BD7->BD7_SEQIMP := BD6->BD6_SEQIMP
                             Endif   
                             
                             If lBD7_CLAINS .And. lBQC_CLAINS .And. FindFunction("PLSCLAINS")
                                BD7->BD7_CLAINS := PLSCLAINS() //Considera o BD6 posicionado!!!
                             Endif              
                             
					                             
							 If lBD7_NOMUSR
					             BD7->BD7_NOMUSR := BD6->BD6_NOMUSR 
					         Endif                      
							 BD7->BD7_CODLOC := subs(BD7->BD7_LOCATE,1,3)
                             BD7->BD7_LOCAL  := subs(BD7->BD7_LOCATE,4,3)

                             If lDesBBD7
                                BD7->BD7_BLOPAG := "0"
                                BD7->BD7_MOTBLO := ""
                                BD7->BD7_DESBLO := ""    	
                             Endif

							// Se na composiГЦo a unidade de medida estiver configurado para calcular Hor. Especial...
							If (nPosUnd := Ascan(aCompo,{|x| AllTrim(x[1]) == AllTrim(BD7->BD7_CODUNM)})) > 0
								If aCompo[nPosUnd,10] == "1" .AND. aCompo[nPosUnd,18]
									BD7->BD7_PERHES := BD6->BD6_PERHES
								Else
									BD7->BD7_PERHES := 0
								EndIf 
								
							    If lBD7_PERPRO .and. Len(aCompo[nPosUnd]) >= 19
							 		BD7->BD7_PERPRO := aCompo[nPosUnd,19]       
					            Endif
					          
							EndIf

                             BD7->(MsUnLock())

                       BD7->(DbSkip())
                       Enddo      
				Endif
            Endif                   
			BD6->(dbSkip())
		Enddo
	Endif        
	
Endif   
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se foi alteracao e teve mudanca de usuario ajustar BDH              Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lAltUsr

   BDH->(DbSetOrder(1))
   If BDH->(DbSeek(xFilial("BDH")+cMatrOrig+cAnoMesBDH+"1") )
      While ! BDH->(Eof()) .And. BDH->(BDH_FILIAL+BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT+BDH_STATUS) == ;
            xFilial("BDH")+cMatrOrig+cAnoMesBDH+"1"
            If FindFunction("PLSM180Del")
               PLSM180Del() //limpa seqpf a partir de um bdh              
               BDH->(RecLock("BDH",.F.))
               BDH->(DbDelete())
               BDH->(MsUnLock())
            Else
               Conout("SIGAPLS - "+STR0109+" !!! "+STR0015) //"Atualizar pat com fonte PLSM180." //"ATENCAO"
            Endif   
      BDH->(DbSkip())
      Enddo      
   Else
      LimSEQPFGU(cAlias)
   Endif   

   BDH->(DbSetOrder(1))
   If BDH->(DbSeek(xFilial("BDH")+cMatrNova+cAnoMesBDH+"1"))
      While ! BDH->(Eof()) .And. BDH->(BDH_FILIAL+BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT+BDH_STATUS) == ;
            xFilial("BDH")+cMatrNova+cAnoMesBDH+"1"
            If FindFunction("PLSM180Del")
               PLSM180Del() //limpa seqpf a partir de um bdh              
               BDH->(RecLock("BDH",.F.))
               BDH->(DbDelete())
               BDH->(MsUnLock())
            Else
               Conout("SIGAPLS - "+STR0109+" !!! "+STR0015) //"Atualizar pat com fonte PLSM180." //"ATENCAO"
            Endif   
      BDH->(DbSkip())
      Enddo      
   Else
      LimSEQPFGU(cAlias)
   Endif   

Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina...                                                    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return Nil
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA720EVEЁ Autor Ё Tulio Cesar           Ё Data Ё 13.06.00 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Calcula o valor do evento ...                              Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720EVE(cTipoGuia,cGuiRel,lHelp,cAnoPag,cMesPag,cAlias,cChaveGui,aDadUsr,cLocalExec,aDadRda,;
         			lValorCobr,lValorPagto,lBD6Pos,lMsgProc,lProcRev,nDifUs,nVlrDifUs,aRetCom,lRotAudit,;
         			aComEve,aMatCom,aPartic,cChaveLib,lAuditoria,lMudarFase,lRecGlo,lAnaGloCP)
LOCAL aValor     := {}                                      
LOCAL aRetAux  
LOCAL cCodPad    := ""
LOCAL cCodPro    := ""
LOCAL cCodPla	 
LOCAL cVerPla	:= "001"
LOCAL cCodInt  
LOCAL cCodRDA  
LOCAL cEspec   
LOCAL cSubEsp  
LOCAL cCodLoc  
LOCAL cCodFil
LOCAL nQtd    
LOCAL aAux       := {}            
LOCAL dDatPro  
LOCAL cHorPro
LOCAL aMedicam 
LOCAL aMaterial
LOCAL aTaxas
LOCAL nQtdDia
LOCAL cCodDia
LOCAL nInd
LOCAL nCont
LOCAL nVlrTot    := 0    
LOCAL nVlrBPF    := 0
LOCAL nVlrPF     := 0
LOCAL nPerTAD    := 0
LOCAL nVlrTAD    := 0
LOCAL nVlrTPF    := 0     
LOCAL nPerCop    := 0
LOCAL cAliasEn   := ""
LOCAL cPgNoAto   := ""
LOCAL cPadInt    := ""
LOCAL cPadCon    := ""
LOCAL cRegInt	 := ""
LOCAL cRegAte    := ""
LOCAL _nVlrBPF   := 0
LOCAL _nVlrPF    := 0
LOCAL _nVlrTAD   := 0
LOCAL _nVlrTPF   := 0
LOCAL cPacote
LOCAL lRet       := .T.               
LOCAL lCompra    := .F.
LOCAL aCri       := {}                      
LOCAL nVlrPac       
LOCAL cMatricUsr := &(cAlias+"->("+cAlias+"_OPEUSR+"+cAlias+"_CODEMP+"+cAlias+"_MATRIC+"+cAlias+"_TIPREG)")
LOCAL cMatricComp:= &(cAlias+"->("+cAlias+"_OPEUSR+"+cAlias+"_CODEMP+"+cAlias+"_MATRIC+"+cAlias+"_TIPREG"+cAlias+"_DIGITO)")
LOCAL aRetFun    := {.T.,{}}
LOCAL nOrdBCL   	:= BCL->(IndexOrd())
LOCAL nRecBCL   	:= BCL->(Recno())
LOCAL nTotGuia   := 0
LOCAL cGrpInt    := ""                            
LOCAL aQtdPer    := {} 
LOCAL cCodTab   
LOCAL cAliasTab
LOCAL nPercHEsp  := 0 
LOCAL nPrCbHEsp  := 0
LOCAL aRdas      := {}
LOCAL nRegBAU    := BAU->(Recno())
LOCAL nOrdBAU    := BAU->(IndexOrd())
LOCAL bRest      := { || BAU->(DbSetOrder(nOrdBAU)), BAU->(DbGoTo(nRegBAU)) }
LOCAL aCompoPF         
LOCAL cTipPreFor              
LOCAL aValAcu    := {}
LOCAL aCobAcu    := {}
LOCAL aValAcu2   := {}
LOCAL aBDXSeAnGl := {.T.,{}}
LOCAL cAutNiv	 := ""                          
LOCAL cChvNiv	 := ""
LOCAL cGuiaOpe	 := ""                          
LOCAL cGuiaEmp	 := ""                          
LOCAL aCobertPro := {}
LOCAL dDatCir
LOCAL cHorCir                        
LOCAL nVlrPagLiq := 0
LOCAL cOpeRDA    := &(cAlias+"->"+cAlias+"_OPERDA")
LOCAL cFilBD6    := xFilial("BD6")
LOCAL cFilBCL    := xFilial("BCL")
LOCAL cFilBR8    := xFilial("BR8")
LOCAL cFilBAU    := xFilial("BAU")
LOCAL cFilBC1    := xFilial("BC1")
LOCAL lPos3      := BR8->(FieldPos("BR8_QTDPER"))>0
LOCAL lPos4      := BD6->(FieldPos("BD6_CHVNIV"))>0
LOCAL lPos5      := BD7->(FieldPos("BD7_VLRTPF"))>0 
LOCAL aVlBloq    := {}
LOCAL nPrTxPag   := 0
LOCAL nVlrTxPg	 := 0
LOCAL nLimFra    := 0
LOCAL nSlvBase   := 0
LOCAL nSlvPerc   := 0
LOCAL nSlvTx     := 0
LOCAL nSlvTotal  := 0
LOCAL nPerda     := 0
LOCAL cFranquia  := ""
LOCAL aUnidsBlo  := {}            
LOCAL aUnidsRPB  := {}
LOCAL nValCop    := 0   
LOCAL lGerarLog  := PLSLGPLS() 
LOCAL cArqLog    := __PLSFLOGX
LOCAL nHorIni    := 0
LOCAL nVlrAprCob := 0
LOCAL aUndBloCob := {}
LOCAL nVlrTBlo   := 0
LOCAL lDoppler   := .F.   
LOCAL nRegBD6Pos := 0
LOCAL lCirurgico := .F.
LOCAL nPerVia   := 100
LOCAL aPacote	:= {0,0,{},""}
LOCAL aUnNotCob := {0,{}}
LOCAL aSlvBloCob:= {} 
LOCAL nOldPF     := 0
LOCAL nOldBPF    := 0
LOCAL nOldTAD    := 0
LOCAL nOldTPF    := 0
LOCAL nQtdPto	  := 0
LOCAL cRegPag 	 := ""
LOCAL cRegCob    := ""
LOCAL aArea
LOCAL nQtdApr
Local lDesblBD7
Local lTemNFE
Local lTemCobr                 
LOCAL lCopPag	   := .F.
Local nJ 		   := 1                      
Local nTotBD7    := 0                            
Local nRecBD7    := 0
Local nSlvCob    := 0
Local nRecBD6    := 0
Local lNaoCobra  := .T.
Local cTbCompara := GetNewPar("MV_PLTBCPA","")
Local cUnCompara := GetNewPar("MV_PLUNCPA","")
Local lBloqUnd   := .F.
Local nPosUnd	 := 0 
Local lCalcTX    := .T.
Local cFinAte	 := ""
Local aRdaAux   :={}                       
Local nTbPg      := 0
Local nRecBD5 := 0
Local nRecBE4 := 0
Local nRecBAU	:= 0
Local nOrdBD5 := 0
Local nOrdBE4 := 0
Local nOrdBD7 := 0
Local nOrdBD6 := 0
Local cGuiInt := ''
Local cTipAdm := ''
LOCAL lBD5_PADINT := BD5->(Fieldpos("BD5_PADINT")) > 0
LOCAL lBD5_PADCON := BD5->(Fieldpos("BD5_PADCON")) > 0
LOCAL lBD6_QTDAPR := BD6->(FieldPos("BD6_QTDAPR")) > 0
LOCAL lBD6_REGPAG := BD6->(FieldPos("BD6_REGPAG")) > 0
LOCAL lBD6_REGCOB := BD6->(FieldPos("BD6_REGCOB")) > 0 
LOCAL lBD6_NFE    := BD6->(FieldPos("BD6_NFE")) > 0
LOCAL lBD6_ENVCON := BD6->(FieldPos("BD6_ENVCON")) > 0
LOCAL lBD6_VLRACB := BD6->(FieldPos("BD6_VLRACB")) == 0
LOCAL lBD6_DENREG := BD6->(FieldPos("BD6_DENREG")) > 0
LOCAL lBD6_FADENT := BD6->(FieldPos("BD6_FADENT")) > 0
LOCAL lBD6_CNTCOP := BD6->(FieldPos("BD6_CNTCOP")) > 0
LOCAL lBD6_MAJORA := BD6->(FieldPos("BD6_MAJORA")) > 0
LOCAL lBD6_CDTBRC := BD6->(FieldPos("BD6_CDTBRC")) > 0
LOCAL lBD6_CONSFR := BD6->(FieldPos("BD6_CONSFR")) > 0
LOCAL lBD6_F_VLPF := BD6->(FieldPos("BD6_F_VLPF")) > 0
LOCAL lBD6_PAGRDA := BD6->(FieldPos("BD6_PAGRDA")) > 0
LOCAL lBD6_VRPRDA := BD6->(FieldPos("BD6_VRPRDA")) > 0
LOCAL lBD7_PERVIA := BD7->(FieldPos("BD7_PERVIA")) > 0
LOCAL lBD7_NFE    := BD7->(FieldPos("BD7_NFE")) > 0 
LOCAL lBD7_CONSFT := BD7->(FieldPos("BD7_CONSFT")) > 0
LOCAL lBD7_CODLOC := BD7->(FieldPos("BD7_CODLOC")) > 0
LOCAL lBD7_CODESP := BD7->(FieldPos("BD7_CODESP")) > 0
LOCAL lBD3_CONSVA := BD3->(FieldPos("BD3_CONSVA")) > 0
LOCAL lBR8_ALTCUS := BR8->(FieldPos("BR8_ALTCUS")) > 0
LOCAL lBI3_CPFM   := BI3->(FieldPos("BI3_CPFM")) > 0  
LOCAL lBT6_CPFM   := BT6->(FieldPos("BT6_CPFM")) > 0
LOCAL lBC1_DATBLO := BC1->(FieldPos("BC1_DATBLO")) > 0
LOCAL lBRJ_TPCOB  := BRJ->(FieldPos("BRJ_TPCOB")) > 0  	
LOCAL lBQC_TABCOP := BQC->(FieldPos("BQC_TABCOP")) > 0
LOCAL lBI3_TABCOP := BI3->(FieldPos("BI3_TABCOP")) > 0
Local aAreaBQC	:= BGJ->(GetArea())
Local aAreaBA3	:= BA3->(GetArea())
Local aAreaBI3	:= BGJ->(GetArea())
Local aSadt  	:= {}
Local cCodOpe	:= ""
Local cCodLdp	:= ""
Local cCodPeg	:= ""
Local cNumero	:= ""
Local cMatric	:= ""
Local cCodEmp	:= ""
Local cTipReg	:= ""
Local cChvBA3	:= ""
Local cChvBQC	:= ""   
Local cHorPro6C := ""
Local lCopyVCob := .F.
Local lNovaCoP  := .F.
local lReembolso := .f.
Local aUndBd7 := {}
Local nValCopF	:= 0
Local nX		:= 0
Local aDadBD6	:= {}
Local cSequen	:= If(Len(Alltrim(cChaveGui))=25,"",BD6->BD6_SEQUEN)      // tratamento para que a analise de glosa seja mais rapida para os itens de mais 1500 procedimentos numa guia 
Local nDif		:= 0
Local nSoma	:= 0
Local nValRed := 0
Local nValTot := 0
Local nValDec := 0
Local nValFin := 0

Private lGlosa := IsInCallStack('PLSA500RCB') .Or. IsInCallStack('PLSA500GML')
Private nVlrPag := 0
							
DEFAULT lHelp       := .T.
DEFAULT lValorCobr  := .T.
DEFAULT lValorPagto := .T.                                                    
DEFAULT lBD6Pos     := .F.
DEFAULT lMsgProc    := .F.
DEFAULT lProcRev    := .F.
DEFAULT nDifUs 		:= 1
DEFAULT nVlrDifUs	:= 0
DEFAULT aRetCom		:= {}
DEFAULT lRotAudit   := .F.
DEFAULT aComEve		:= {}
DEFAULT aMatCom     := {}
DEFAULT aPartic		:= {}  
DEFAULT cChaveLib	:= "" 
DEFAULT lAuditoria	:= .F.   
DEFAULT lMudarFase  := .F.
DEFAULT lRecGlo		:= .F.

aVolBD7 := {}

If lGerarLOG
   nHorIni := Seconds()
Endif

If lBD6Pos
   nRegBD6Pos := BD6->(Recno()) //Salva o recno do BD6 para o caso de ter que revalorizar somente o posicionado...
Else
	If BD6->(IndexOrd()) <> 1
		BD6->(DbSetOrder(1))
	EndIf
	BD6->(MsSeek(cFilBD6+cChaveGui)) 
	nRegBD6Pos := BD6->(Recno())  
Endif

//Verifica se o campo de bloqueio da participacao financeira do evento esta configurado como SIM, caso esteja o valor nao sera somado no resumo financeiro do cabecalho da guia.
lCopyVCob := Iif(Type("BD6->BD6_BLOCPA") <> "U",Iif(BD6->BD6_BLOCPA == "1",.F.,.T.),.F.)

If lValorCobr .And. lValorPagto .And. &(cAlias)->(FieldPos(cAlias+"_ERRO")) > 0 .And. &(cAlias+"->"+cAlias+"_ERRO") == "1"
   PLS720ZCB("3",cChaveGui,cAlias)
Endif

If BCL->BCL_TIPGUI <> BD6->BD6_TIPGUI
	BCL->(DbSetOrder(1))
	BCL->(MsSeek(cFilBCL+BD6->(BD6_CODOPE+BD6_TIPGUI)))
EndIf

cCodInt   := &(cAlias+"->"+cAlias+"_OPEUSR")
cCodRDA   := &(cAlias+"->"+cAlias+"_CODRDA")
cEspec    := &(cAlias+"->"+cAlias+"_CODESP")
cSubEsp   := &(cAlias+"->"+cAlias+"_SUBESP")
cCodLoc   := &(cAlias+"->"+cAlias+"_CODLOC")
dDatPro   := &(cAlias+"->"+cAlias+"_DATPRO")
cHorPro   := &(cAlias+"->"+cAlias+"_HORPRO")
cPacote   := &(cAlias+"->"+cAlias+"_PACOTE")      
nVlrPac   := &(cAlias+"->"+cAlias+"_VLRPAC")     
cGuiaOpe  := &(cAlias+"->"+cAlias+"_NRAOPE")     
cGuiaEmp  := &(cAlias+"->"+cAlias+"_NRAEMP")
                            
If &(cAlias)->(FieldPos(cAlias+"_TIPPAC")) > 0 
   cFinAte := &(cAlias+"->"+cAlias+"_TIPPAC")
Else
   cFinAte := GetNewPar("MV_PLSTPAA","1")
Endif        
                                                           	
cGrpInt := ""
If &(cAlias)->(FieldPos(cAlias+"_GRPINT")) > 0 .And. &(cAlias)->(FieldPos(cAlias+"_TIPINT")) > 0
   cGrpInt := &(cAlias+"->"+cAlias+"_GRPINT")+&(cAlias+"->"+cAlias+"_TIPINT")
Endif                         
                        
             
cTipAdm := ""
If &(cAlias)->(FieldPos(cAlias+"_TIPADM")) > 0
   cTipAdm := &(cAlias+"->"+cAlias+"_TIPADM")
Endif      

if cTipoGuia=='04'
	lReembolso := .t.
endIf	
            
//quando for guia de honorario individual eu tenho que pegar o tipo de admissao na guia de solicitacao
//pois no layout de guia de honoraroi nao existe a TAG CARATERDESOLICITACAO, logo nao consigo saber o tipo
//de admissao. Essa informacao eh importante no calculo do horario especial
If cTipoGuia == '06' .and. &(cAlias+"->(FieldPos('"+cAlias+"_GUIINT'))") > 0 .and. !Empty(&(cAlias+"->"+cAlias+"_GUIINT")) 
	If BE4->(FieldPos("BE4_TIPADM")) > 0
		nRecBD5 := &(cAlias+"->(Recno())")
		nOrdBD5 := &(cAlias+"->(IndexOrd())")     
		cGuiSol := &(cAlias+"->"+cAlias+"_GUIINT")  
		BE4->(DbSetOrder(1))
		If BE4->(MsSeek(xFilial('BE4')+cGuiSol))
			cTipAdm := BE4->BE4_TIPADM
		Endif
		&(cAlias+"->(DbGoto("+alltrim(str(nRecBD5))+"))")
		&(cAlias+"->(DbSetOrder("+alltrim(str(nOrdBD5))+"))")
	Endif
Endif		

If &(cAlias)->(FieldPos(cAlias+"_TIPPRE")) > 0 
   cTipPreFor := &(cAlias+"->"+cAlias+"_TIPPRE")
Else
   cTipPreFor := ""
Endif        


If Empty(cTipPreFor)
   BAU->(DbSetOrder(1))
   BAU->(MsSeek(xFilial("BAU")+cCodRDA))
   cTipPreFor := BAU->BAU_TIPPRE
   Eval(bRest)
Endif

If lGerarLog
   PlsLogFil(Space(03)+"-> "+STR0016+" 1    -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Valorizacao prep. ambiente parte" //"Segundo(s)"
   nHorIni := Seconds()
Endif
                      
If &(cAlias+"->(FieldPos('"+cAlias+"_REGATE'))") > 0 .and. &(cAlias+"->(FieldPos('"+cAlias+"_GUIINT'))") > 0 .and. &(cAlias+"->(FieldPos('"+cAlias+"_REGFOR'))") > 0
		        
	_uVar := PLSUSRINTE(cMatricUsr,dDatPro,cHorPro,.T.,.F.,cAlias)
 	
 	aArea      := GetArea()
	DbSelectArea(cAlias)
 	RecLock(cAlias,.F.)
   
	If ValType(_uVar) == "A"
		If Len(_uVar) > 0
			&(cAlias+"->"+cAlias+"_REGATE") := iif(_uVar[1],"1","2")
			If &(cAlias+"->"+cAlias+"_REGATE") == "1"
				If Empty(&(cAlias+"->"+cAlias+"_GUIINT")) .OR. &(cAlias+"->"+cAlias+"_TIPGUI") <> '06'
					&(cAlias+"->"+cAlias+"_GUIINT") := _uVar[2]+_uVar[3]+_uVar[4]+_uVar[5]
				Endif
			Endif
		Else
			&(cAlias+"->"+cAlias+"_REGATE") := "2"
		Endif
	Else
		&(cAlias+"->"+cAlias+"_REGATE") := iif(_uVar,"1","2")
		If &(cAlias+"->"+cAlias+"_REGATE") == "1"
			If Empty(&(cAlias+"->"+cAlias+"_GUIINT"))
				&(cAlias+"->"+cAlias+"_GUIINT") := "N/A"
			Endif
		Endif
	Endif
	
	MsUnlock()
	RestArea(aArea)
Endif

If cTipoGuia $ "01,02,06"
   cRegAte := IF(PLSUSRINTE(cMatricUsr,dDatPro,cHorPro,.F.,.T.,cAlias),"1","2")
Else                       
   cRegAte := "1" //Guia de GIH estou em regime de internacao
Endif   
//1-Internacao
//2-Ambulatorial    

If lGerarLog
   PlsLogFil(Space(03)+"-> "+STR0016+" 2    -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Valorizacao prep. ambiente parte"###"Segundo(s)"
   nHorIni := Seconds()
Endif

If Len(aDadUsr) == 0 //tem casos, como na mud de fase por lote, que o aDadUsr ainda nao esta carregado
   aRetAux := PLSDADUSR(cMatricComp,"1",.F.,dDatPro,BD6->BD6_CODPAD,BD6->BD6_CODPRO)

   If ! aRetAux[1]
      Return({.F.,aRetAux[2]})
   Else
      aDadUsr := PLSGETUSR()   
   Endif    
   If Len(aDadUsr) > 12
   	cVerPla := aDadUsr[12]
   Endif
   If lGerarLog
      PlsLogFil(Space(03)+"-> "+STR0016+" 3    -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Valorizacao prep. ambiente parte"###"Segundo(s)"
      nHorIni := Seconds()
   Endif
Endif               

If BD6->(IndexOrd()) <> 1
	BD6->(DbSetOrder(1))
EndIf
If If(!lBD6Pos,BD6->(MsSeek(cFilBD6+cChaveGui)),.T.)

	If lBD6Pos
		BD6->(DbGoTo(nRegBD6Pos))
	Endif
    //// ESSE ITEM (Iif(!Empty(cSequen),BD6_SEQUEN,'')) FOI ADICIONADO PARA MELHORAR A PERFORMANCE NOS CASOS DE ANALISE GLOSA ONDE TEM MAIS DE 1500 PROCEDIMENTOS NUMA GUIA
	While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+Iif(!Empty(cSequen),BD6_SEQUEN,'')) == cFilBD6+cChaveGui

			aComEve  := PLSCOMEVE(BD6->BD6_CODTAB,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODOPE,BD6->BD6_DATPRO,BD6->BD6_TIPGUI,nil,nil,BD6->BD6_CODRDA,BD6->BD6_CODESP,BD6->BD6_SUBESP,BD6->BD6_CODLOC,'1')

			aComTmp := aClone(aComEve)
		BR8->(MsSeek(cFilBR8+BD6->BD6_CODPAD+BD6->BD6_CODPRO))	

		If GetNewPar("MV_PLPGPAN",.F.) .And. !lMVPLPGPAN

			cQry := "SELECT BD7_CODUNM FROM " + RetSqlName("BD7") + " WHERE BD7_FILIAL = '" + xFilial("BD7") + "'
			cQry += "AND BD7_CODOPE = '" + Subs(cChaveGui,1,4) + "'"
			cQry += "AND BD7_CODLDP = '" + Subs(cChaveGui,5,4) + "'"
			cQry += "AND BD7_CODPEG = '" + Subs(cChaveGui,9,8) + "'"
			cQry += "AND BD7_NUMERO = '" + Subs(cChaveGui,17,8) + "'"
			cQry += "AND BD7_ORIMOV = '" + Subs(cChaveGui,25,1) + "'"
			cQry += "AND D_E_L_E_T_ = ' '"
			dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQry),"TRBY7",.F.,.T.)
	
			lUnm := .F.
			While !TRBY7->(Eof())
				If aScan(aComEve,{|x| x[1] == GetNewPar("MV_PLUNMAN","PAP")}) > 0
					lUnm := .T.
				EndIf
				TRBY7->(dbSkip())
			EndDo	
			TRBY7->(dbCloseArea())
	
			If !lUnm
				aUnmAUA := PLSUNMAUA(BD6->BD6_CODOPE,BD6->BD6_CODTAB,GetNewPar("MV_PLUNMAN","PAP"),GetNewPar("MV_PLSQPOR","3"),BD6->BD6_DATPRO,Len(aComEve[1]))
				If Len(aUnmAUA) > 0
					aAdd(aComEve,aUnmAUA)
				EndIf
			EndIf
			lMVPLPGPAN := .T.

		EndIf

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁTratamento para os casos em que hА dois ou mais procedimentos            Ё
		//Ёcirurgicos na mesma Guia Devemos pegar o procedimento de maior           Ё
		//Ёvalor e verificar a quanti	dade de AUX  e aplicar aos outros procedimentosЁ
		//Ёque tenham menos AUX, para atender as normas da CBHPM.(CAPESSESP)        Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If GetNewPar("MV_PLCAAUX","1") == "3" .And. !BD6->(Eof()) .and. BR8->BR8_TIPEVE == "2" // item (BR8->BR8_TIPEVE == "2")adicionado para que que ele vao vА ao while de bd6 e perca performane 

			aCompTmp2 := {}
			aCompTmp2 := PLSDISTAUX(BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV),nil)
			If Len(aCompTmp2) > 0
				PLEQUAAUX(aCompTmp2[1],aCompTmp2[2],aCompTmp2[3],aComEve,cCodPad,cCodPro)
			EndIf

		Endif

		aCobertPro := {}
		If lBD6Pos .And. BD6->(Recno()) <> nRegBD6Pos
			BD6->(DbSkip())
			Loop
		Else
			nOldPF     := BD6->BD6_VLRPF
			nOldBPF    := BD6->BD6_VLRBPF
			nOldTAD    := BD6->BD6_VLRTAD
			nOldTPF    := BD6->BD6_VLRTPF
		Endif

		nQtdApr		:= IF(lBD6_QTDAPR,BD6->BD6_QTDAPR,0)
		cCodPad		:= BD6->BD6_CODPAD
		cCodPro		:= BD6->BD6_CODPRO
		nQtd		:= BD6->BD6_QTDPRO
		aRdas		:= {}
		nValCop		:= 0
		nVlrPagLiq	:= 0
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Criada essa variavel pois Vale dos Sinos solicitou o horario do evento  Ё
		//Ё com 6 caracteres para o PE PLSRETCP e a funcao que trabalha com esse    Ё
		//Ё PE nao tem tratativa de Alias, somente variaveis                        Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cHorPro6C   := BD6->BD6_HORPRO
		//em alguns clientes o horpro tem mais de 4 posicoes... mas todos os cadastro de horario especial so tem 4 ou seja eu forco ele ter 4...
		cHorPro		:= substr(strtran(BD6->BD6_HORPRO,':',''),1,4)

		aQtdPer		:= {}
		lCirurgico	:= .F.
		nPerVia		:= 100

		//se for doppler excluir bd7, recriar para recalcular novamente...
		lDoppler := ProcDop(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB)

		If lDoppler .And. ( ! lValorPagto .Or. ! lValorCobr )
			BD6->(DbSkip())
			Loop
		Endif

		If lDoppler

			If BD7->(IndexOrd()) <> 1
				BD7->(DbSetOrder(1))
			EndIf

			If BD7->(MsSeek(cFilBD6+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))

				While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == cFilBD6+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

					BD7->(RecLock("BD7",.F.))
					BD7->(DbDelete())
					BD7->(MsUnLock())
					BD7->(DbSkip())

				Enddo

			Endif

			PLS720IBD7(&(cAlias+"->"+cAlias+"_PACOTE"),BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
				BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",BD6->BD6_SEQUEN,;
				BCL->BCL_CDORIT,BCL->BCL_TIPGUI,BD6->BD6_DATPRO,,,,,,,,aMatCom,aPartic)

		Endif

		If BD6->BD6_PROCCI == "1"
			lCirurgico	:= .T.
			If lBD7_PERVIA .and. lBD3_CONSVA
				nPerVia	:= BD6->BD6_PERVIA
			EndIf
		Endif

		IF lBD6_REGPAG
			cRegPag := BD6->BD6_REGPAG
		Endif

		IF lBD6_REGCOB
			cRegCob := BD6->BD6_REGCOB
		Endif

		If cTipoGuia $ "03,05" //internacao
			cPadInt := BE4->BE4_PADINT
			cPadCon := BE4->BE4_PADCON
			cRegInt := BE4->BE4_REGINT
			cRegAte := "1" //regime internacao
			dDatCir := BD6->BD6_DATPRO
			cHorCir := substr(strtran(BD6->BD6_HORPRO,':',""),1,4)
		Else
			dDatCir := BD6->BD6_DATPRO
			cHorCir := substr(strtran(BD6->BD6_HORPRO,':',""),1,4)
			If cRegAte == '1' //eu so trato tipo de acomodacao quando o cara ta internado
				If lBD5_PADINT
					cPadInt := BD5->BD5_PADINT
				Endif
				If lBD5_PADCON
					cPadCon := BD5->BD5_PADCON
				Endif
			Endif
		Endif

		If lGerarLog
			PlsLogFil(Space(03)+"-> "+STR0018+" ["+Subs(BD6->BD6_CODPRO,1,8)+"] "+STR0019+" 1 -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017+"["+cFilBD6+cChaveGui+"]",cArqLog) //"Valorizando evento"###"Parte"###"Segundo(s)"
			nHorIni := Seconds()
		Endif

		//monta BD6_QTDX (1,2,3,4,5,6) se necessario
		aQtdPer := PlMonQtPer(BD6->BD6_SEQUEN,BD6->BD6_CODPAD,BD6->BD6_CODPRO,If(BD6->BD6_QTDAPR>0 .and. BD6->BD6_QTDAPR<BD6->BD6_QTDPRO,BD6->BD6_QTDAPR,BD6->BD6_QTDPRO),.F.,cFilBD6+cChaveGui,BD6->BD6_DATPRO,nil,nil,nil,nil,BD6->BD6_CODRDA,BD6->BD6_CODLOC)

		If lGerarLog
			PlsLogFil(Space(03)+"-> "+STR0018+" ["+Subs(BD6->BD6_CODPRO,1,8)+"] "+STR0019+" 2 -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Valorizando evento"###"Parte"###"Segundo(s)"
			nHorIni := Seconds()
		Endif

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё BOPS 98669 - Inicio                                                 Ё
		//Ё O objetivo desta alteracao eh permitir que o valor pago pela opera- Ё
		//Ё dora pelo material/procedimento de alto custo (existe uma NF de En- Ё
		//Ё trada) nao seja pago a Rede de Atendimento e seja devidamente co-   Ё
		//Ё brado do cliente (se for o caso).                                   Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		lDesblBD7  := .F.
		If cTipoGuia $ "03|05" .And. ; // Guia de Internacao
			lBR8_ALTCUS .And. ; // Novo Campo da Tabela BR8
			PLSPOSGLO(PLSINTPAD(),__aCdCri109[1],__aCdCri109[2],cLocalExec,"1") .And. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri109[1]} ) .And. ; // Critica "066" Ativa
			PLSPOSGLO(PLSINTPAD(),__aCdCri110[1],__aCdCri110[2],cLocalExec,"1") .And. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri110[1]} ) .And. ; // Critica "067" Ativa
			PLSPOSGLO(PLSINTPAD(),__aCdCri111[1],__aCdCri111[2],cLocalExec,"1") .And. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri111[1]} )         // Critica "068" Ativa

		   	If (lValorCobr .And. lValorPagto) .And. (BR8->BR8_ALTCUS == "1") // Mudanca de Fase e eh Material/Procedimento de Alto Custo
			
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Se eh PRE-PAGAMENTO com CO-PARTICIPACAO ou se nao eh PRE-PAGAMENTO, de- Ё
				//Ё ve cobrar o material/procedimento de alto custo.                        Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				lTemCobr := (AllTrim(BA3->BA3_MODPAG) <> "1") .Or. ; // Nao eh Pre-Pagamento ou
					(AllTrim(BA3->BA3_MODPAG) == "1" .And. ; // Pre-Pagamento e
					((BA3->BA3_TIPOUS == "1" .And. lBI3_CPFM .And. BI3->BI3_CPFM == "1") .Or. ; // Co-participacao PF ou
					(BA3->BA3_TIPOUS == "2" .And. lBT6_CPFM .And. BT6->BT6_CPFM == "1"))) // Co-participacao PJ

				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Pesquisa tabela de relacionamento entre NF Entrada x Guias Internacao Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				B19->(dbSetOrder(2))
				lTemNFE := B19->(MsSeek(xFilial("B19")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Se encontrou o relacionamento, busca a NF Entrada para obter o valor a cobrar/pagar Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If lTemNFE
					SD1->(dbSetOrder(1)) // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
					lTemNFE := SD1->(MsSeek(xFilial("SD1")+B19->(B19_DOC+B19_SERIE+B19_FORNEC+B19_LOJA+B19_COD+B19_ITEM)))
				EndIf
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Se encontrou NF de Entrada:                                             Ё
				//Ё O valor a pagar/cobrar sera o valor da NF de Entrada e deve bloquear o  Ё
				//Ё pagamento deste material/procedimento de alto custo.                    Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If lTemNFE
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Se nao ha valor a pagar apresentado ou se deve cobrar do cliente (pre-  Ё
					//Ё pagamento com co-participacao ou outras formas de cobranca) e nao ha    Ё
					//Ё valor a cobrar apresentado, atualiza valor a pagar/cobrar apresentado   Ё
					//Ё com o valor encontrado na nota fiscal de entrada e envia a guia para    Ё
					//Ё conferencia para que o cliente confira/altere o valor a pagar/cobrar    Ё
					//Ё do material/procedimento de alto custo.                                 Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If (BD6->BD6_VLRAPR == 0) .Or. (lTemCobr .And. BD6->BD6_VLRACB == 0) 

						PLSPOSGLO(PLSINTPAD(),__aCdCri109[1],__aCdCri109[2],cLocalExec,"1")
						nQtdPro := 1 / SD1->D1_QUANT			// para nao calcular `n` vezes na valorizacao da guia

						BD6->(RecLock("BD6", .F.))
						BD6->BD6_VLRAPR := IIf(GetNewPar('MV_PLAPCUS','0')=='0', SD1->D1_TOTAL*nQtdPro, SD1->D1_CUSTO*nQtdPro)
						If lTemCobr
							BD6->BD6_VLRACB := BD6->BD6_VLRAPR
						EndIf
						BD6->BD6_BLOPAG := "1"
						BD6->BD6_ENVCON := "1"
						BD6->BD6_MOTBPG := __aCdCri109[1]
						BD6->BD6_DESBPG := PLSBCTDESC()     
						If lBD6_NFE
					    	BD6->BD6_NFE := SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM)
						Endif	
						BD6->(MsUnlock())
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Se ha valor a cobrar apresentado, ou valor a pagar apresentado, signi-  Ё
						//Ё fica que a guia ja esteve em conferencia (em funcao do "IF" acima) e o  Ё
						//Ё sistema esta mudando novamente a fase da guia. Neste caso bloqueia pa-  Ё
						//Ё gamento do material/procedimento de alto custo e nao envia novamente    Ё
						//Ё para a conferencia.                                                     Ё
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					Else
						PLSPOSGLO(PLSINTPAD(),__aCdCri111[1],__aCdCri111[2],cLocalExec,"1")
						BD6->(RecLock("BD6", .F.))
						BD6->BD6_BLOPAG := "1"
						BD6->BD6_ENVCON := "0"
						BD6->BD6_MOTBPG := __aCdCri111[1]
						BD6->BD6_DESBPG := PLSBCTDESC()
						BD6->(MsUnlock())
					EndIf
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Se nao encontrou NF Entrada:                                            Ё
					//Ё O valor a pagar/cobrar devera ser informado (digitado pelo usuario).    Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				Else         
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Se nao ha valor a pagar apresentado ou se deve cobrar do cliente (pre-  Ё
					//Ё pagamento com co-participacao ou outras formas de cobranca) e nao ha    Ё
					//Ё valor a cobrar apresentado, envia a guia para conferencia para forcar   Ё
					//Ё a digitacao do valor a pagar/cobrar do material/procedimento de alto    Ё
					//Ё custo.                                                                  Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If (BD6->BD6_VLRAPR == 0) .Or. (lTemCobr .And. BD6->BD6_VLRACB == 0)
						PLSPOSGLO(PLSINTPAD(),__aCdCri110[1],__aCdCri110[2],cLocalExec,"1")
						BD6->(RecLock("BD6", .F.))
						BD6->BD6_BLOPAG := "1"
						BD6->BD6_ENVCON := "1"
						BD6->BD6_MOTBPG := __aCdCri110[1]
						BD6->BD6_DESBPG := PLSBCTDESC()
						BD6->(MsUnlock())
					Else
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Se ha valor a cobrar apresentado, ou valor a pagar apresentado, signi-  Ё
						//Ё fica que a guia ja esteve em conferencia (em funcao do "IF" acima) e o  Ё
						//Ё sistema esta mudando novamente a fase da guia. Neste caso conclui a mu- Ё
						//Ё danca de fase sem criticas/bloqueio de pagamento.                       Ё
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						BD6->(RecLock("BD6", .F.))
						BD6->BD6_BLOPAG := "0"
						BD6->BD6_ENVCON := Iif(Empty(BD6->BD6_ENVCON),"0","1")
						BD6->BD6_MOTBPG := ""
						BD6->BD6_DESBPG := ""
						BD6->(MsUnlock()) 
						lDesblBD7 := .T.
					Endif

				EndIf

			EndIf

		EndIf
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё BOPS 98669 - Fim                                                    Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aUnidsBlo := {}          
		aUnidsRPB := {}
		nTotBD7	:= 0      
		aRdaAux   := {}                       
		If BD7->(IndexOrd()) <> 1
			BD7->(DbSetOrder(1))
		EndIf
		aUnds := {}
		If BD7->(MsSeek(cFilBD6+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))

			While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == cFilBD6+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё BOPS 98669                                                          Ё
				//Ё Caso o pagamento tenha sido bloqueado para forcar a guia ir para a  Ё
				//Ё conferencia, quando desbloqueia a guia (BD6_BLOPAG := "0"), o sis-  Ё
				//Ё tema nao esta regravando o campo "BD7_BLOPAG".                      Ё
				//Ё Por isso, faz o desbloqueio neste momento.                          Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If lDesblBD7
					BD7->(RecLock("BD7", .F.))
					BD7->BD7_BLOPAG := "0"
					BD7->(MsUnlock())
				EndIf
				If BD6->BD6_MOTBPG$"066/067/068"                  
					BD7->(RecLock("BD7", .F.))
					BD7->BD7_BLOPAG := "1"
					BD7->(MsUnlock())                  
               	Endif
				If lBD6_NFE .AND. lBD7_NFE .And. !Empty(BD6->BD6_NFE)
					BD7->(RecLock("BD7", .F.))
					BD7->BD7_NFE := BD6->BD6_NFE
					BD7->(MsUnlock())
				Endif

				If Len(aComEve) > 0
					nPosUnd := Ascan(aComEve,{|x| x[1] == BD7->BD7_CODUNM})
					If nPosUnd > 0
						lBloqUnd :=  iif(aComEve[nPosUnd,13] == '1',.T.,.F.)
					Else
						lBloqUnd := .F.				   	
					EndIf
				Else
					lBloqUnd := .F.
				EndIf

				If ( BD7->BD7_BLOPAG == "1" ) .And. (!lRotAudit .OR. (lRotAudit .AND. lBloqUnd)) .And.;
					( !lBD6_ENVCON .Or. ( lBD6_ENVCON .And. BD6->BD6_ENVCON $ " ,0" ) ) .AND. ;
					!BD6->BD6_MOTBPG$"066/067/068"
					aadd(aUnidsBlo,{BD7->BD7_CODUNM,BD7->BD7_NLANC})
				Else
					aadd(aUnidsRPB,{BD7->BD7_CODUNM,BD7->BD7_NLANC})
				Endif

				nTotBD7 += 1
				If BAU->BAU_CODIGO <> BD7->BD7_CODRDA
					BAU->(DbSetOrder(1))
					BAU->(MsSeek(cFilBAU+BD7->BD7_CODRDA))
					cCodRDA:=BD7->BD7_CODRDA
				EndIf

				If BD7->BD7_CODRDA == BD6->BD6_CODRDA .Or. Empty(BD6->BD6_CDPFRE)

					aadd(aRdas,{BD7->BD7_CODUNM,;
						BD7->BD7_CODRDA,;
						If(!Empty(BD7->BD7_CODLOC) .and. (BD7->BD7_CODRDA <> BD6->BD6_CODRDA) ,BD7->BD7_CODLOC,BD6->BD6_CODLOC),;
						BD7->BD7_CODESP,;
						0,;
						BAU->BAU_TIPPRE,;
						BD7->BD7_VLRAPR,;
						If(lBD7_PERVIA .and. lCirurgico,BD7->BD7_PERVIA,0),;
						BD7->BD7_NLANC,;
						If( lBD7_CONSFT,BD7->BD7_CONSFT,"1")})

				Else

					BC1->(DbSetOrder(1))
					If BC1->(MsSeek(cFilBC1+BD6->(BD6_CODRDA+BD6_CODLOC+BD6_CODESP+BD6_CDPFRE)))

						aadd(aRdas,{BD7->BD7_CODUNM,;
							BD7->BD7_CODRDA,;
							BC1->BC1_CODLOC,;
							BC1->BC1_CODESP,;
							0,;
							BAU->BAU_TIPPRE,;
							BD7->BD7_VLRAPR,;
							If(lBD7_PERVIA .and. lCirurgico,BD7->BD7_PERVIA,0),;
							BD7->BD7_NLANC,;
							If(lBD7_CONSFT,BD7->BD7_CONSFT,"1")})

					Else

						aadd(aRdas,{BD7->BD7_CODUNM,;
							BD7->BD7_CODRDA,;
							If(lBD7_CODLOC,BD7->BD7_CODLOC,BD6->BD6_CODLOC),;
							If(lBD7_CODESP,BD7->BD7_CODESP,BD6->BD6_CODESP),;
							0,;
							BAU->BAU_TIPPRE,;
							BD7->BD7_VLRAPR,;
							If(lBD7_PERVIA .and. lCirurgico,BD7->BD7_PERVIA,0),;
							BD7->BD7_NLANC,;
							If(lBD7_CONSFT,BD7->BD7_CONSFT,"1")})

					Endif

				Endif                                                                                                  

				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁFNC 00000016642/2014                                                                                                   Ё
				//Ё                                                                                                                       Ё
				//Ёpara cada unidade vou verificar se aquela unidade ja foi paga OU esta pronta para ser paga em alguma guia algum dia...	Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If GetNewPar('MV_PLSMDIT', .F.) == .F.
					If PLSPOSGLO(BD6->BD6_CODOPE,__aCdCri099[1],__aCdCri099[2],cLOCALExec)    
					
						nRecno := BD7->(Recno())
						nRecBD6:= BD6->(Recno())
						aUndBd7:= {}
	                
		                cSql := "select BD7.R_E_C_N_O_ RECBD7, BD6.R_E_C_N_O_ RECBD6 from "+RetSqlName("BD7")+" BD7 ,"+RetSqlName("BD6")+" BD6 "
						cSql += "where BD7_FILIAL = '"+xFilial("BD7")+"' AND "
						cSql += " 	   BD7_OPEUSR = '"+BD7->BD7_OPEUSR+"' AND "
						cSql += " 	   BD7_CODEMP = '"+BD7->BD7_CODEMP+"' AND "
						cSql += " 	   BD7_MATRIC = '"+BD7->BD7_MATRIC+"' AND "
	  					cSql += " 	   BD7_TIPREG = '"+BD7->BD7_TIPREG+"' AND "
						cSql += " 	   BD7_CODPAD = '"+BD7->BD7_CODPAD+"' AND "
						cSql += " 	   BD7_CODPRO = '"+BD7->BD7_CODPRO+"' AND "
						cSql += " 	   BD7_CODUNM = '"+BD7->BD7_CODUNM+"' AND "
						
						If GetNewPar("MV_PLSCAUX","AUX") $ Alltrim(BD7->BD7_CODUNM)
							cSql += " 	   BD7_NLANC = '"+BD7->BD7_NLANC+"' AND "
						Endif	
						cSql += " 	   BD7_BLOPAG <> '1' AND "
												
						//senhores, esta alteracao aqui embaixo simplesmenteocasionou lentidao no processamento 
						//em todo contas medicas. Devemos ter muito cuidado antes de efetuar qualquer alteracao aqui/
						//para se ter uma ideia o sistema estava dando table scan em qualquer guia que entrasse nesse if
							    				
	    				cSql += " 	   BD6_FILIAL = BD7_FILIAL AND "
						cSql += " 	   BD6_CODOPE = BD7_CODOPE AND "
						cSql += " 	   BD6_CODLDP = BD7_CODLDP AND "
						cSql += " 	   BD6_CODPEG = BD7_CODPEG AND "
						cSql += " 	   BD6_NUMERO = BD7_NUMERO AND "
						cSql += " 	   BD6_ORIMOV = BD7_ORIMOV AND "
						cSql += " 	   BD6_SEQUEN = BD7_SEQUEN AND "
						cSql += " 	   BD6_CODPAD = BD7_CODPAD AND " 
						cSql += " 	   BD6_CODPRO = BD7_CODPRO AND "  
						cSql += " 	   BD6_DATPRO = '"+DTOS(BD6->BD6_DATPRO)+"' AND "   
																
						cSql += " 	   BD6.R_E_C_N_O_ <> "+alltrim(str(nRecBD6))+"   AND "
						cSql += " 	   BD7.R_E_C_N_O_ <> "+alltrim(str(nRecno))+"   AND "

						cSql += " 	   BD6_SITUAC <> '2' AND "
						cSql += " 	   BD6_FASE IN ('1','2','3') AND "
						If cTipoGuia $ "05/06"
							cSql += " BD6_TIPGUI <> '03' AND "
						Endif
						cSql += " 	   BD7.D_E_L_E_T_ = ' '  AND "			
						cSql += " 	   BD6.D_E_L_E_T_ = ' '  "
						
						PLSQuery(cSql,"PGetBd7")
						If !PGetBd7->(Eof())  
  							  If Empty(BD7->BD7_MOTBLO) // foi feito esse tratamento para que esse bloquio nЦo sobreponha outro assim jogo o proximo probleio para o array
								  BD6->(DbGoTo(PGetBd7->RECBD6))
								  aadd(aUnds,BD7->BD7_CODUNM)
								  BD7->(RecLock("BD7",.F.))
				                  BD7->BD7_BLOPAG := "1"
				                  BD7->BD7_MOTBLO := '063'
				                  BD7->BD7_DESBLO := 'Bloqueio administrativo. Composicao ja foi informada no protocolo: '+bd6->bd6_codpeg+' na guia: '+bd6->bd6_numero
				                  BD7->(MsUnLock())             
				                  BD6->(DbGoTo(nRecBD6))
				              Else 
				            	 //cria o bdx sem que a guia vА para anlaise de glosas
						      	 aBDXSeAnGl[1] := .F.
			      				 aadd(aBDXSeAnGl[2],{__aCdCri099[1],PLSBCTDESC()			,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
				              Endif            
						Endif                 
						PGetBd7->(DbCloseArea())
						aadd(aUndBd7,BD7->BD7_CODUNM)
	                Endif
	            Endif
				BD7->(DbSkip())

			Enddo
			If Len(aUnds) > 0
				BD6->( Reclock("BD6",.F.) )
				BD6->BD6_ENVCON := "1"
				BD6->BD6_BLOPAG := "1"
				BD6->BD6_MOTBPG := '063'
				BD6->BD6_DESBPG := 'Bloqueio administrativo. Composicoes ja pagas em outras guias'
		  		BD6->( MsUnLock() )        
			Endif												            

		Endif//If BD7->(MsSeek(cFilBD6+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
		
		
		cMod   	:= Modulo11(BD6->BD6_CODOPE+BD6->BD6_CODEMP+"99999999")    
		cMatrAntGen:=BD6->BD6_CODOPE+BD6->BD6_CODEMP+"99999999"+cMod 

		If alltrim(BD6->BD6_MATANT) == alltrim(cMatrAntGen) //E usuario generico, vou glosar manualmente p ir para conferencia...
			 PLSPOSGLO(PLSINTPAD(),__aCdCri091[1],__aCdCri091[2],cLocalExec,'1')
	         BD6->(RecLock("BD6",.F.))
	         BD6->BD6_BLOPAG := "1"
	         BD6->BD6_MOTBPG := __aCdCri091[1]
	         BD6->BD6_DESBPG := PLSBCTDESC()
	         BD6->BD6_ENVCON := "1"
	         BD6->(MsUnLock())
	         If BD7->(DbSeek(xFilial('BD6')+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
	   	   		While !BD7->(Eof()) .and. xFilial('BD6')+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN) == ;
										BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)

					 BD7->(RecLock("BD7",.F.))
		        	 BD7->BD7_BLOPAG := BD6->BD6_BLOPAG
		        	 BD7->BD7_MOTBLO := BD6->BD6_MOTBPG
		        	 BD7->BD7_DESBLO := BD6->BD6_DESBPG
		         	 BD7->(MsUnLock())
					BD7->(DbSkip())
				Enddo
			Endif
			
		Endif
			
		


		//se for uma guia de SADT ou GHI e tem AUXILIAR ou AUXILIAR DO ANESTESISTA e nao tem HONORARIO OU HONORARIO DO ANESTESITA
		//eu tenho que buscar aonde estao estes HONORARIOS para descobrir se eu paguei o honorario para uma RDA diferente
		If BD6->BD6_TIPGUI $ '02,06' .and. ;
			((aScan(aRdas,{|x| x[1] $ "AUX,AUR" }) > 0 .and. aScan(aRdas,{|x| x[1] $ GetNewPar("MV_PLSCHMP","HM,PPM,HMR") }) == 0) .or.;
			(aScan(aRdas,{|x| x[1] $ "AUA"     }) > 0 .and. aScan(aRdas,{|x| x[1] $ GetNewPar("MV_PLSCHMA","PA,PAP,PAR") }) == 0))

			aRdaAux := pBusAuGui(cAlias,lCirurgico,BD6->BD6_TIPGUI)

		Endif

		Eval(bRest)

		If lGerarLog
			PlsLogFil(Space(03)+"-> "+STR0018+" ["+Subs(BD6->BD6_CODPRO,1,8)+"] "+STR0019+" 3 -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Valorizando evento"###"Parte"###"Segundo(s)"
			nHorIni := Seconds()
		Endif
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Busco o valor do pacote                                             Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If PLSALIASEXI("B43")
	
			aPacote := {0,0,{},""}//[1] valor real,[2] valor cg,[3] composicao aberta
			B43->(DbSetOrder(1))
			
			If B43->(MsSeek(xFilial("B43")+cChaveGui+BD6->BD6_SEQUEN))

				While !B43->(Eof()) .and. B43->(B43_FILIAL+B43_CODOPE+B43_CODLDP+B43_CODPEG+B43_NUMERO+B43_ORIMOV+B43_SEQUEN) == xFilial("B43")+cChaveGui+BD6->BD6_SEQUEN

					aadd(aPacote[3],{B43->B43_CODPAD,B43->B43_CODPRO,B43->B43_VALFIX,B43->B43_VALCH,B43->B43_PRINCI,B43->B43_TIPO})
					aPacote[1] += B43->B43_VALFIX
					aPacote[2] += B43->B43_VALCH
					aPacote[4] := B43->B43_NIVPAC
					B43->(DbSkip())

				Enddo

			Endif

		Endif                    
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se calcula Taxa de Administracao PTU                       Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		lCalcTX := .T.
		If !Empty(BD6->BD6_SEQIMP) .And. lBRJ_TPCOB
			BRJ->(DbSetOrder(1))//BRJ_FILIAL+BRJ_CODIGO
			If BRJ->(DbSeek(xFilial("BRJ")+BD6->BD6_SEQIMP)) .And. BRJ->BRJ_TPCOB == '1'
				lCalcTX := .F.
			EndIf
		EndIf

		If Len(aUnidsBlo) > 0 .And. lValorPagto

			aVlBloq := PLSCALCEVE(cCodPad,cCodPro,cMesPag,cAnoPag,;
									cCodInt,cCodRDA,cEspec,cSubEsp,;
									cCodLoc,nQtd,BD6->BD6_DATPRO,aDadUsr[48],cPadInt,cRegAte,BD6->BD6_VLRAPR,aDadUsr,cPadCon,;
									aQtdPer,nil,nil,nil,nil,cHorPro,aRdas,nil,BD6->BD6_PROREL,BD6->BD6_PRPRRL,;
									aValAcu,lReembolso,dDatCir,cHorCir,aUnidsRPB,cTipoGuia,.F.,BD6->BD6_VLRAPR,nil,nil,;
									lCirurgico,nPerVia,cRegPag,cRegCob,BD6->BD6_QTDPRO,nQtdApr,aPacote,cChaveGui,BD6->BD6_SEQUEN,;
									,,cRegInt,cFinAte,cChaveLib,nil,nil,lCalcTX,aRdaAux,cTipAdm,aComEve)
			nVlrTBlo := aVlBloq[2]                        

		Else
			aVlBloq := {}
			nVlrTBlo := 0
		Endif
		//VALORIZACAO PAGTO!!!
		If lValorPagto

			aValor := PLSCALCEVE(cCodPad,cCodPro,cMesPag,cAnoPag,;
									cCodInt,cCodRDA,cEspec,cSubEsp,;
									cCodLoc,nQtd,BD6->BD6_DATPRO,aDadUsr[48],cPadInt,cRegAte,BD6->BD6_VLRAPR,aDadUsr,cPadCon,;
									aQtdPer,nil,nil,nil,nil,cHorPro,aRdas,nil,BD6->BD6_PROREL,BD6->BD6_PRPRRL,;
									aValAcu,lReembolso,dDatCir,cHorCir,aUnidsBlo,cTipoGuia,.F.,BD6->BD6_VLRAPR,aVlBloq,nil,;
									lCirurgico,nPerVia,cRegPag,cRegCob,BD6->BD6_QTDPRO,nQtdApr,aPacote,cChaveGui,BD6->BD6_SEQUEN,;
									nil,nil,cRegInt,cFinAte,cChaveLib,nil,nil,lCalcTX,aRdaAux,cTipAdm,aComEve)

			//Verifica se teve critica de tabela para pagamento de pacote nao encontrada
			For nTbPg := 1 To Len(aValor[1])

				If Len(aValor[1][nTbPg]) >= 1 .and. ValType(aValor[1][nTbPg]) == "A" .And. ValType(aValor[1][nTbPg,1]) == "A" .And.;
					Len(aValor[1][nTbPg,1]) >= 3 .and. ValType(aValor[1][nTbPg,1,3]) == "L" .And. !aValor[1][nTbPg,1,3]
					
					lRet := .F.
					aAdd(aRetCom,{{aValor[1][nTbPg,1,6],aValor[1][nTbPg,1,4],BD6->(BD6_CODPAD+"-"+BD6_CODPRO),"2","1",BD6->BD6_CODPAD,BD6->BD6_CODPRO}})
					Exit
				EndIf

			Next 

			If !Empty(cTbCompara) .and. aValor[3] $ cTbCompara .and. !Empty(BD6->BD6_PROREL)  .or. (GetNewPar("MV_PLCAAUX","1") = "3" .and. BR8->BR8_TIPEVE == "2") // item (BR8->BR8_TIPEVE == "2")adicionado para que que ele vao vА ao while de bd6 e perca performane 

				PLS720IBD7(&(cAlias+"->"+cAlias+"_PACOTE"),BD6->BD6_VLPGMA,BD6->BD6_CDPDRC,BD6->BD6_PROREL,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
					BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",BD6->BD6_SEQUEN,;
					BCL->BCL_CDORIT,BCL->BCL_TIPGUI,BD6->BD6_DATPRO,nil, , nil, nil, .T., cUnCompara,,aMatCom,aPartic,,,,aComEve)

				aValor := PLSCALCEVE(cCodPad,cCodPro,cMesPag,cAnoPag,;
										cCodInt,cCodRDA,cEspec,cSubEsp,;
										cCodLoc,nQtd,BD6->BD6_DATPRO,aDadUsr[48],cPadInt,cRegAte,BD6->BD6_VLRAPR,aDadUsr,cPadCon,;
										aQtdPer,nil,nil,nil,nil,cHorPro,aRdas,nil,BD6->BD6_PROREL,BD6->BD6_PRPRRL,;
										aValAcu,lReembolso,dDatCir,cHorCir,aUnidsBlo,cTipoGuia,.F.,BD6->BD6_VLRAPR,aVlBloq,nil,;
										lCirurgico,nPerVia,cRegPag,cRegCob,BD6->BD6_QTDPRO,nQtdApr,aPacote,cChaveGui,BD6->BD6_SEQUEN,;
										.T.,cUnCompara,cRegInt,cFinAte,cChaveLib,nil,nil,lCalcTX,aRdaAux,cTipAdm,aComEve)

			EndIf

		Else
			aValor := {}
		Endif                        

		//se tem algo bloqueado, tenho que recalcular esses dados de novo
		//motivo -> o AUX esta bloqueado, e ele preciso do HM que vai ser pago, se eu rodar na primeira vez do o AUX ele vao ficar zerado
		If Len(aUnidsBlo) > 0 .And. lValorPagto

			aVlBloq := PLSCALCEVE(cCodPad,cCodPro,cMesPag,cAnoPag,;
									cCodInt,cCodRDA,cEspec,cSubEsp,;
									cCodLoc,nQtd,BD6->BD6_DATPRO,aDadUsr[48],cPadInt,cRegAte,BD6->BD6_VLRAPR,aDadUsr,cPadCon,;
									aQtdPer,nil,nil,nil,nil,cHorPro,aRdas,nil,BD6->BD6_PROREL,BD6->BD6_PRPRRL,;
									aValAcu,lReembolso,dDatCir,cHorCir,aUnidsRPB,cTipoGuia,.F.,BD6->BD6_VLRAPR,aValor,nil,;
									lCirurgico,nPerVia,cRegPag,cRegCob,BD6->BD6_QTDPRO,nQtdApr,aPacote,cChaveGui,BD6->BD6_SEQUEN,;
									nil,nil,cRegInt,cFinAte,cChaveLib,nil,nil,nil,aRdaAux,cTipAdm,aComEve)

			nVlrTBlo := aVlBloq[2]                        

		Else
			aVlBloq := {}
		Endif

		aadd(aValAcu,{BD6->BD6_CODPAD,BD6->BD6_CODPRO,aValor,BD6->BD6_DATPRO,cHorPro})

		If lGerarLog
			PlsLogFil(Space(03)+"-> "+STR0018+" ["+Subs(BD6->BD6_CODPRO,1,8)+"] "+STR0019+" 4 -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Valorizando evento"###"Parte"###"Segundo(s)"
			nHorIni := Seconds()
		Endif

		If lValorPagto

			For nInd := 1 To Len(aValor[1])
				If ! Empty(aValor[1][nInd][4])
					aadd(aCri,{aValor[1][nInd][6],aValor[1][nInd][4],"","","",cCodPad,cCodPro,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
				Endif   
			Next nInd

			nVlrTot   := aValor[2]  
			cCodTab   := aValor[3]
			cAliasTab := aValor[4]
			nPercHEsp := aValor[5]
			If Len(aValor) >=6 
				nPrTxPag := aValor[6]     
			Endif
		Else
			nVlrTot   := 0
			cCodTab   := ""
			cAliasTab := ""
			nPercHEsp := 0
			nPrTxPag  := 0
		Endif   

		nTotGuia += nVlrTot

		If nVlrTot > 0 .And. lValorPagto
			aAux  := aClone(aValor[1])
		Endif

		If lValorPagto

			If nVlrTot > 0

				BD6->(RecLock("BD6",.F.))
				BD6->BD6_CODTAB := cCodTab
				BD6->BD6_ALIATB := cAliasTab
				BD6->BD6_PERHES := nPercHEsp
				BD6->(MsUnLock())

				aRetFun := PLSA720BD7(aAux,nVlrTot,cLocalExec,nPercHEsp,aVlBloq,nPrTxPag,aRetFun,nVlrTBlo,nDifUs,nVlrDifUs,aBDXSeAnGl,lRecGlo)      

				If Len(aRetFun) >= 3
					nVlrPagLiq := aRetFun[3]
					If Len(aRetFun) >= 4
						nVlrTxPg := aRetFun[4]
					Endif   
				Endif

				If nPrTxPag > 0
					PlTrtTxPa(nPrTxPag,nVlrPagLiq,aDadUsr,nVlrTxPg,aRetFun,cLocalExec)
				Endif

				If lRet .And. ! aRetFun[1]
					lRet := .F.
				Endif   

			Else

				aRetFun := PLSA720BD7({},nVlrTot,cLocalExec,nPercHEsp,aVlBloq,nPrTxPag,aRetFun,nVlrTBlo,nDifUs,nVlrDifUs,aBDXSeAnGl,lRecGlo)

				If Len(aRetFun) >= 3
					nVlrPagLiq := aRetFun[3]
				Endif

				If lRet .And. ! aRetFun[1]
					lRet := .F.
				Endif

			Endif                   

			AnalisaBlo("1")//Percorre o BD7 para preencher BD7_BLOPAG

			If lGerarLog
				PlsLogFil(Space(03)+"-> "+STR0018+" ["+Subs(BD6->BD6_CODPRO,1,8)+"] "+STR0019+" 7 -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Valorizando evento"###"Parte"###"Segundo(s)"
				nHorIni := Seconds()
			Endif

		Else //vou montar o nVlrPagLiq porque e necessario para valorizar a cobranca...

			nVlrPagLiq := 0
			cQrVlLq := "SELECT SUM(BD7_VLRPAG) BD7_VLRPAG FROM " + RetSqlName("BD7") + " WHERE BD7_FILIAL = '" + xFilial("BD7") + "' "
			cQrVlLq += "AND BD7_CODOPE = '" + BD6->BD6_CODOPE + "' AND BD7_CODLDP = '" + BD6->BD6_CODLDP + "' "
			cQrVlLq += "AND BD7_CODPEG = '" + BD6->BD6_CODPEG + "' AND BD7_NUMERO = '" + BD6->BD6_NUMERO + "' "
			cQrVlLq += "AND BD7_ORIMOV = '" + BD6->BD6_ORIMOV + "' AND BD7_SEQUEN = '" + BD6->BD6_SEQUEN + "' "
			cQrVlLq += "AND BD7_BLOPAG <> '1' AND D_E_L_E_T_ = ' '"//Se nao foi bloqueado
			cQrVlLq := ChangeQuery(cQrVlLq)
			dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQrVlLq),"VLRLIQ",.F.,.T.)
			If !VLRLIQ->(Eof())
				nVlrPagLiq := VLRLIQ->BD7_VLRPAG
			EndIf
			VLRLIQ->(dbCloseArea())

		Endif

		If lGerarLog
			PlsLogFil(Space(03)+"-> "+STR0018+" ["+Subs(BD6->BD6_CODPRO,1,8)+"] "+STR0019+" 5 -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Valorizando evento"###"Parte"###"Segundo(s)"
			nHorIni := Seconds()
		Endif

		//Se houve uma valorizacao ou revalozizacao de pagamento e o processo e uma revalorizacao e nao uma mudanca de fase
		//deve ser analisado o BDX...
		If lValorPagto .And. lProcRev 
			P720NewBDX(aRetFun,cAlias)
		Endif

		//VALORIZACAO COBRANCA!!!
		If cTipoGuia $ "02,03,05" // SADT,InternaГЦo,Resumo  
			If cTipoGuia $ "02"
				dbSelectArea("BD5")
				dbSetOrder(1) //BD5_FILIAL, BD5_CODOPE, BD5_CODLDP, BD5_CODPEG, BD5_NUMERO, BD5_SITUAC, BD5_FASE, BD5_DATPRO, BD5_OPERDA, BD5_CODRDA
				BD5->(MsSeek(xFilial("BD5")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
				dData   := BD5->BD5_DATPRO  
				cChvBA3 := BD5->(BD5_CODOPE+BD5_CODEMP+BD5_MATRIC+BD5_CONEMP+BD5_VERCON+BD5_SUBCON+BD5_VERSUB) 
				cChvBQC := BD5->(BD5_CODOPE+BD5_CODEMP+BD5_CONEMP+BD5_VERCON+BD5_SUBCON+BD5_VERSUB) 
				cCodOpe := BD5->BD5_CODOPE
				cCodLdp := BD5->BD5_CODLDP
				cCodPeg := BD5->BD5_CODPEG
				cNumero := BD5->BD5_NUMERO
				cOriMov := BD5->BD5_ORIMOV
				cMatric := BD5->BD5_MATRIC
				cCodEmp := BD5->BD5_CODEMP
				cTipReg := BD5->BD5_TIPREG  
				
				If cTipoGuia == "02"
					aSadt := PLSPACINT(cMatricUsr,dData,,.T.)
				EndIf	 	
			ElseIf cTipoGuia $ "03,05"
				dbSelectArea("BD7")
				dbSetOrder(1) //BD7_FILIAL, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, BD7_SEQUEN, BD7_CODUNM, BD7_NLANC
				BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)))
				dData :=  BD7->BD7_DATPRO  
				cChvBA3 := BD7->(BD7_CODOPE+BD7_CODEMP+BD7_MATRIC+BD7_CONEMP+BD7_VERCON+BD7_SUBCON+BD7_VERSUB) 
				cChvBQC := BD7->(BD7_CODOPE+BD7_CODEMP+BD7_CONEMP+BD7_VERCON+BD7_SUBCON+BD7_VERSUB) 
				cCodOpe := BD7->BD7_CODOPE
				cCodLdp := BD7->BD7_CODLDP
				cCodPeg := BD7->BD7_CODPEG
				cNumero := BD7->BD7_NUMERO
				cOriMov := BD7->BD7_ORIMOV
				cMatric := BD7->BD7_MATRIC
				cCodEmp := BD7->BD7_CODEMP
				cTipReg := BD7->BD7_TIPREG   
			EndIf

			If lValorCobr

				lCopyVCob	:= lValorCobr
				cCodInt		:= BD6->BD6_OPEUSR
				cCodPla		:= BD6->BD6_CODPLA

				If !Empty(cCodInt) .And. !Empty(cCodPla)
					dbSelectArea("BA3")
					dbSetOrder(1) //BA3_FILIAL, BA3_CODINT, BA3_CODEMP, BA3_MATRIC, BA3_CONEMP, BA3_VERCON, BA3_SUBCON, BA3_VERSUB
					If BA3->(MsSeek(xFilial("BA3")+cChvBA3))
						cCodInt := BA3->BA3_CODINT
						cCodPla := BA3->BA3_CODPLA
						cVerPla := BA3->BA3_VERSAO
					EndIf
				EndIf

				dbSelectArea("BQC")
				BQC->(dbSetOrder(1))//BQC_FILIAL, BQC_CODIGO, BQC_NUMCON, BQC_VERCON, BQC_SUBCON, BQC_VERSUB
				If BQC->(MsSeek(xFilial("BQC")+cChvBQC+cCodPla))
					If lBQC_TABCOP .And. !Empty(BQC->BQC_TABCOP)
						lValorCobr := .F. 
						If cTipoGuia == "02" 
							If Len(aSadt) > 0	
								CalcCoPInt(cCodOpe, cCodLdp, cCodPeg, cNumero, cMatric, "",BQC->BQC_TABCOP,nVlrPagLiq,cTipoGuia,cCodEmp,cTipReg,dData,aSadt,BD6->BD6_CODPAD,BD6->BD6_CODPRO,@nValCopF,cOriMov,lAnaGloCP)
								lNovaCoP := .T.
							Else
								lValorCobr := lCopyVCob	
							EndIf
						Else
							CalcCoPInt(BE4->BE4_CODOPE, BE4->BE4_CODLDP, BE4->BE4_CODPEG, BE4->BE4_NUMERO, BE4->BE4_MATRIC, BE4->BE4_GUIINT,BQC->BQC_TABCOP,nVlrPagLiq,cTipoGuia,cCodEmp,cTipReg,dData,,BD6->BD6_CODPAD,BD6->BD6_CODPRO,@nValCopF,cOriMov,lAnaGloCP)
							lNovaCoP := .T.
						EndIf
					EndIf
				EndIf

			EndIf
			RestArea(aAreaBQC)
		  	
			If lValorCobr

				dbSelectArea("BI3")
				BI3->(dbSetOrder(1))//BI3_FILIAL, BI3_CODINT, BI3_CODIGO, BI3_VERSAO
				If BI3->(MsSeek(xFilial("BI3")+cCodInt+cCodPla+cVerPla))
					If lBI3_TABCOP .And. !Empty(BI3->BI3_TABCOP)
						lValorCobr := .F.							
						If cTipoGuia == "02"
							If Len(aSadt) > 0
								CalcCoPInt(cCodOpe, cCodLdp, cCodPeg, cNumero, cMatric, "",BI3->BI3_TABCOP,nVlrPagLiq,cTipoGuia,cCodEmp,cTipReg,dData,aSadt,BD6->BD6_CODPAD,BD6->BD6_CODPRO,@nValCopF,cOriMov,lAnaGloCP)
								lNovaCoP := .T.
							Else
								lValorCobr := lCopyVCob		
							EndIf	
						Else
							CalcCoPInt(BE4->BE4_CODOPE, BE4->BE4_CODLDP, BE4->BE4_CODPEG, BE4->BE4_NUMERO, BE4->BE4_MATRIC, BE4->BE4_GUIINT,BI3->BI3_TABCOP,nVlrPagLiq,cTipoGuia,cCodEmp,cTipReg,dData,,BD6->BD6_CODPAD,BD6->BD6_CODPRO,@nValCopF,cOriMov,lAnaGloCP)
							lNovaCoP := .T.
						EndIf
					EndIf
				EndIf
				RestArea(aAreaBI3)

			EndIf

			RestArea(aAreaBA3)

		EndIf

		If lValorCobr

			If IsInCallStack('PLSA500RCP')// atualizo a variavel nVlrPagLiq quando revalorizar cobranГa apos analise de glosas

				nVlrPagLiq	:= 0
				cQrVlLq := "SELECT SUM(BD7_VLRPAG) BD7_VLRPAG FROM " + RetSqlName("BD7") + " WHERE BD7_FILIAL = '" + xFilial("BD7") + "' "
				cQrVlLq += "AND BD7_CODOPE = '" + BD6->BD6_CODOPE + "' AND BD7_CODLDP = '" + BD6->BD6_CODLDP + "' "
				cQrVlLq += "AND BD7_CODPEG = '" + BD6->BD6_CODPEG + "' AND BD7_NUMERO = '" + BD6->BD6_NUMERO + "' "
				cQrVlLq += "AND BD7_ORIMOV = '" + BD6->BD6_ORIMOV + "' AND BD7_SEQUEN = '" + BD6->BD6_SEQUEN + "' "
				cQrVlLq += "AND BD7_BLOPAG <> '1' AND D_E_L_E_T_ = ' '"//Se nao foi bloqueado
				cQrVlLq := ChangeQuery(cQrVlLq)
				dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQrVlLq),"VLRLIQ",.F.,.T.)
				If !VLRLIQ->(Eof())
					nVlrPagLiq := VLRLIQ->BD7_VLRPAG
				EndIf
				VLRLIQ->(dbCloseArea())

			Endif

			aCompoPF	:= {}
			lNaoCobra	:= .F.

			If aDadUsr[1]

				cAutNiv := BD6->BD6_NIVAUT
				If lPos4
					cChvNiv := BD6->BD6_CHVNIV
				Else
					cChvNiv := ""
				Endif
				If BD6->BD6_GUIACO <> "1"
					aUndBloCob := aClone(aUnidsBlo)//unidades que eu nao vou cobrar
				Else
					aUndBloCob := {}
				Endif
				If lBD6_VLRACB
					nVlrAprCob := 0
				Else      
					nVlrAprCob := BD6->BD6_VLRACB
					If Len(aUndBloCob) == nTotBD7
						nVlrAprCob := 0 //se eu nao vou pagar nenhuma unidade tambem nao vou cobrar nada          
						lNaoCobra  := .T.
					Endif   
				Endif
				If GetNewPar("MV_PLSCPFB","0") == "1"
					aUndBloCob := {} // valorizar independente de ter bloqueado o pagamento...
				Endif                  
				lCompra := .F.
				If BD6->BD6_GUIACO == "1" .And. BD6->BD6_PAGATO <> "1"
					//E uma guia comprada (BEA_GUIACO = '1') so que sabemos que pode ser tanto uma compra
					//normal ou uma co-participacao que deve ser paga no ato
					//por isso que somente deve ser considerado como compra se BEA_GUIACO e '1' E nao foi paga no ato
					lCompra := .T.
				Endif
				// Se vier da auditoria, refaz a chamada de autorizacao para obter o nivel de autorizacao para poder revalorizar corretamente.
				If Empty(cAutNiv) .or. lAuditoria

					aCobertPro := PLSAUTPDIR(cCodInt,SubStr(cMatricComp,5,12),cCodPad,cCodPro,aDadUsr,dDatPro,cHorPro,nil,nil,.F.,nil,nQtd,nil,nil,nil,;
						cGuiaOpe,cGuiaEmp,aDadUsr[11],aDadUsr[12],.T.,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,;
						{.F.,.F.,.F.,.F.,.T.,.T.,.T.,.F.,.F.,.F.,.F.})//rodo para pegar o nivel de cobertura, vou precisar para calcular a co participacao

					If aCobertPro[1]
						cAutNiv := aCobertPro[3]
						cChvNiv := aCobertPro[4]
					EndIf

				EndIf   

				aValor := PLSCALCCOP(cCodPad,cCodPro,cMesPag,cAnoPag,;
										cCodRDA,cEspec,cSubEsp,cCodLoc,nQtd,BD6->BD6_DATPRO,.F.,;
										"2",nVlrTot,cGrpInt,aDadUsr,cPadInt,cPadCon,aQtdPer,;
										cRegAte,nVlrAprCob,.T.,lCompra,cHorPro,aRdas,;
										cOpeRDA,cTipPreFor,BD6->BD6_PROREL,BD6->BD6_PRPRRL,aValAcu2,;
										cAutNiv,cChvNiv,dDatCir,cHorCir,;
										BD6->BD6_CID,aUndBloCob,cTipoGuia,aCobAcu,BD6->BD6_VLRAPR,aVlBloq,BD6->BD6_MODCOB,;
										nVlrPagLiq,BD6->(Recno()),lCirurgico,nPerVia,cRegPag,cRegCob,BD6->BD6_QTDPRO,nQtdApr,;
										aPacote,cChaveGui,BD6->BD6_SEQUEN,aRetCom,cRegInt,cFinAte,aValor,cChaveLib,lAuditoria,Iif (lBD6_DENREG,BD6->BD6_DENREG,""),;
										Iif (lBD6_FADENT,BD6->BD6_FADENT,""),lMudarFase,cHorPro6C)

				If aValor[1] .and. IIf(Len(aValor)>=27,!aValor[27],.T.) .and. !lNaoCobra

					nVlrBPF   := aValor[11]
					nVlrPF    := aValor[13]
					nPerTAD   := aValor[7]
					nVlrTAD   := aValor[14] 
					nVlrTPF   := aValor[12]
					cAliasEn  := aValor[15]
					nPerCop   := aValor[5]
					cPgNoAto  := aValor[16]
					aCompoPF  := aValor[17]                                    

					If Len(aValor) >= 26
						nPrCbHEsp := If(Len(aValor) >= 26,aValor[26],0)
					Endif   

					nValCop   := aValor[9]
					cPdDrRDA  := If(Len(aValor) >= 18,aValor[18],"0")
					nLimFra   := If(Len(aValor) >= 19,aValor[19],0)
					nSlvBase  := If(Len(aValor) >= 20,aValor[20],0)
					nSlvPerc  := If(Len(aValor) >= 21,aValor[21],0)
					nSlvTx    := If(Len(aValor) >= 22,aValor[22],0)
					nSlvTotal := If(Len(aValor) >= 23,aValor[23],0)
					nPerda    := If(Len(aValor) >= 24,aValor[24],0)
					cFranquia := If(Len(aValor) >= 25,aValor[25],"0")
					nPrCbHEsp := If(Len(aValor) >= 26,aValor[26],0)
					lCopPag	 := If(Len(aValor) >= 28,aValor[28],.F.)
					nPerMaj	 := If(Len(aValor) >= 29,aValor[29],0)

					aadd(aValAcu2,{BD6->BD6_CODPAD,BD6->BD6_CODPRO,aValor[17],BD6->BD6_DATPRO,BD6->BD6_HORPRO})

					BD6->(RecLock("BD6",.F.))
					BD6->BD6_VLRPF  := nVlrPF
					BD6->BD6_VLRBPF := nVlrBPF
					BD6->BD6_PERTAD := nPerTAD
					BD6->BD6_VLRTAD := nVlrTAD
					BD6->BD6_VLRTPF := nVlrTPF
					BD6->BD6_ALIAPF := cAliasEn
					If lBD6_CNTCOP .and. BD6->BD6_CNTCOP <> "1"
						BD6->BD6_PERCOP := nPerCop 
					Else
						BD6->BD6_PERCOP := nPerCop			
					Endif	
					BD6->BD6_PAGATO := cPgNoAto
					BD6->BD6_TPPF   := If( (nPerCop==100) .Or. (nPerCop=0 .And. BD6->BD6_MODCOB =="2"),"2","1")
					If lBD6_MAJORA
						BD6->BD6_MAJORA := nPerMaj
					EndIf
					If lBD6_CDTBRC .And. Len(aValor[17]) > 0
						BD6->BD6_CDTBRC := aValor[17,3]
					Endif   
					// Atualiza os campos que indicam o nivel da critica ou da autorizaГЦo.
					// Isso deve existir porque se for liberado pela autidoria, os campos devem conter o conteudo real sobre esses niveis.
					If ValType(aCobertPro) == "A" .and.  Len(aCobertPro) > 0 .And. aCobertPro[1]
						BD6->BD6_NIVAUT := aCobertPro[3]
						BD6->BD6_CHVNIV := aCobertPro[4]  
					EndIf
					If cFranquia == "1" .And. lBD6_CONSFR
						If lBD6_F_VLPF .and. BD6->BD6_PERCOP > 0
							BD6->BD6_F_VLPF := round((nSlvTotal / BD6->BD6_PERCOP) * 100,2)
						Endif
						BD6->BD6_CONSFR := cFranquia
						BD6->BD6_F_VLOR := nSlvBase
						BD6->BD6_F_VFRA := nLimFra
						BD6->BD6_F_PPER := (100-nPerda)
						BD6->BD6_F_TXOR := nSlvTx
						BD6->BD6_F_TOOR := nSlvTotal               
						BD6->BD6_F_POTX := nSlvPerc
					Endif   
					If cPdDrRDA == "1"
						BD6->BD6_BLOCPA := "1" //Bloqueio da cobranca da PF, porque o pagamento sera feito diretamente a RDA
						If lBD6_PAGRDA .And. lBD6_VRPRDA
							BD6->BD6_PAGRDA := "1"
							BD6->BD6_VRPRDA := nVlrPF
						Endif   
					Endif   
					If lBD6_CNTCOP
						BD6->BD6_CNTCOP := "1"
					Endif

					BD6->(MsUnLock())                      

					If cPdDrRDA == "1" .And. lValorCobr .And. lValorPagto
						PlPagNaRDA()
					Endif

				Else
					//Se nao houve co-participacao devo zerar dados de co-participacao do BD6XBD7
					//Este caso serve para situacoes onde existia co-participacao lancada e na revalorizacao
					//ela foi retirada. neste caso e executada a funcao generica para limpar dados do bd6 atual...
					If BD6->BD6_VLRTPF > 0
						PLS720ZCB("1",cChaveGui,cAlias,.T.,.T.)
					Else
						BD6->(RecLock("BD6",.F.))
						If lBD6_CNTCOP
							BD6->BD6_CNTCOP := "1"
						Endif 
						BD6->(MsUnLock())                      
					Endif  
					nPrCbHEsp := 0
					aadd(aValAcu2,{BD6->BD6_CODPAD,BD6->BD6_CODPRO,{},BD6->BD6_DATPRO,cHorPro})
				Endif   

				aadd(aCobAcu,{BD6->BD6_CODPAD,BD6->BD6_CODPRO,aValor})

			Endif   

			If lGerarLog
				PlsLogFil(Space(03)+"-> "+STR0018+" ["+Subs(BD6->BD6_CODPRO,1,8)+"] "+STR0019+" 6 -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Valorizando evento"###"Parte"###"Segundo(s)"
				nHorIni := Seconds()
			Endif

		Endif   

		If lValorCobr .And. lPos5 .And. Len(aCompoPF) > 0 //teve PF
			If BD6->BD6_QTDAPR > 0 .And. BD6->BD6_QTDAPR < BD6->BD6_QTDPRO
				nQtdPto := BD6->BD6_QTDAPR
			Else
				nQtdPto := BD6->BD6_QTDPRO
			Endif

			aRetFun := PLSA720GCP(aCompoPF[1],round(nValCop*nQtdPto,2),nPrCbHEsp,aRetFun,cLocalExec,nVlrPagLiq,nVlrAprCob,cTipPreFor,aDadUsr,lCopPag)   

			If lRet .And. ! aRetFun[1]
				lRet := .F.
			Endif   

			If lGerarLog
				PlsLogFil(Space(03)+"-> "+STR0018+" ["+Subs(BD6->BD6_CODPRO,1,8)+"] "+STR0019+" 8 -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Valorizando evento"###"Parte"###"Segundo(s)"
				nHorIni := Seconds()
			Endif

		Endif   

     	lValorCobr := lCopyVCob
     
		_nVlrPF += BD6->BD6_VLRPF//nVlrPF
		_nVlrTPF+= BD6->BD6_VLRTPF//nVlrTPF
		_nVlrBPF+= BD6->BD6_VLRBPF//nVlrBPF
		_nVlrTAD+= BD6->BD6_VLRTAD//nVlrTAD   
        

		If lNovaCoP
			aadd(aDadBD6,{BD6->BD6_CODOPE,;
						BD6->BD6_CODLDP,;
						BD6->BD6_CODPEG,;
						BD6->BD6_NUMERO,;
						BD6->BD6_ORIMOV,;
						BD6->BD6_SEQUEN,;
						BD6->BD6_VLRPF}) 		
		EndIf		

		BD6->(DbSkip())

		If lBD6Pos
			Exit
		Endif   
	Enddo
Endif  

If nValCopF > 0   
	_nVlrPF  := nValCopF//nVlrPF
	_nVlrTPF := nValCopF//nVlrTPF                         
EndIf

If ExistBlock("PLS720EV")
   aRetPto := ExecBlock("PLS720EV",.F.,.F.,{cTipoGuia,cLocalExec,lValorCobr,lValorPagto,cAlias,cChaveGui,lRet,aRetFun})
   If ValType(aRetPto) == "A"
      lRet    := aRetPto[1]
      aRetFun := aRetPto[2]
   Endif
Endif
       
If lValorCobr
   DbSelectArea(cAlias)                                             
   RecLock(cAlias,.F.)

   If ! lBD6Pos
      &(cAlias+"->"+cAlias+"_VLRPF")  := _nVlrPF
      &(cAlias+"->"+cAlias+"_VLRBPF") := _nVlrBPF
      &(cAlias+"->"+cAlias+"_VLRTAD") := _nVlrTAD
      &(cAlias+"->"+cAlias+"_VLRTPF") := _nVlrTPF
      &(cAlias+"->"+cAlias+"_PAGATO") := cPgNoAto
   Else
      BD6->(DbGoTo(nRegBD6Pos))
      &(cAlias+"->"+cAlias+"_VLRPF")  -= nOldPF
      &(cAlias+"->"+cAlias+"_VLRBPF") -= nOldBPF
      &(cAlias+"->"+cAlias+"_VLRTAD") -= nOldTAD
      &(cAlias+"->"+cAlias+"_VLRTPF") -= nOldTPF

      &(cAlias+"->"+cAlias+"_VLRPF")  += BD6->BD6_VLRPF
      &(cAlias+"->"+cAlias+"_VLRBPF") += BD6->BD6_VLRBPF
      &(cAlias+"->"+cAlias+"_VLRTAD") += BD6->BD6_VLRTAD
      &(cAlias+"->"+cAlias+"_VLRTPF") += BD6->BD6_VLRTPF
      &(cAlias+"->"+cAlias+"_PAGATO") := cPgNoAto
   Endif   

   MsUnLock()
Endif   
       
If Len(aDadBD6) > 0
	nValRed := NOROUND(nValCopF,0) / Len(aDadBD6)  //valor redondo sem decimais
	nValTot := NOROUND(nValCopF,2) //valor total com decimais
	nValDec := NOROUND(nValCopF,2) - NOROUND(nValCopF,0) //valor das decimais
	nValFin := nValRed + nValDec //calculo do valor com decimais

	BD7->(DbSetOrder(1)) //BD7_FILIAL, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, BD7_SEQUEN, BD7_CODUNM, BD7_NLANC
	For nX := 1 To Len(aDadBD6)
		If Len(aDadBD6) > 0 .And. nX == Len(aDadBD6)
			nValCopF := nValFin
		Else
			nValCopF := nValRed
		EndIf 
		If BD7->(MsSeek(xFilial("BD7")+aDadBD6[nX][1]+aDadBD6[nX][2]+aDadBD6[nX][3]+aDadBD6[nX][4]+aDadBD6[nX][5]+aDadBD6[nX][6]))
			While !BD7->(EOF()) .And. xFilial("BD7")+BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
				xFilial("BD7")+aDadBD6[nX][1]+aDadBD6[nX][2]+aDadBD6[nX][3]+aDadBD6[nX][4]+aDadBD6[nX][5]+aDadBD6[nX][6]  
				BD7->(RecLock("BD7",.F.))
				BD7->BD7_VLRTPF := ((nValCopF * BD7->BD7_PERCEN) / 100)
				BD7->BD7_VLRBPF := BD7->BD7_VLRTPF
				BD7->(MsUnLock())
				nSoma += BD7->BD7_VLRBPF  
				nRecBd7 := BD7->(RECNO())
				BD7->(dbSkip())
			EndDo	
			If nSoma <> nValCopF
				nDif := nValCopF - nSoma     
				BD7->(dbGoTo(nRecBD7))
				BD7->(RecLock("BD7",.F.))
				BD7->BD7_VLRBPF := BD7->BD7_VLRTPF + nDif
				BD7->(MsUnLock())  
			EndIf
			nSoma := 0	
		Endif
	Next nX	   
Endif   
If lValorPagto
	
	PLSTOTGUI(cChaveGui,nil,lRotAudit)
	
	If lProcRev
		BD6->(DbGoTo(nRegBD6Pos))
		BDX->(dbSetOrder(1))
		If BDX->(dbSeek(xFilial("BDX")+cChaveGui+BD6->(BD6_CODPAD+BD6_CODPRO+BD6_SEQUEN)))
			BDX->(RecLock("BDX",.F.))
			BDX->BDX_VLRGLO := BD6->BD6_VLRGLO
			BDX->BDX_VLRMAN := BD6->BD6_VLRMAN
			BDX->BDX_VLRBPR := BD6->BD6_VLRBPR
			BDX->BDX_VLRPAG := BD6->BD6_VLRPAG
			BDX->BDX_VLRGTX := BD6->BD6_VLTXPG
			BDX->(msUnLock())
		EndIf
	EndIf
	
Endif

If lGerarLog
   PlsLogFil(Space(03)+"-> "+STR0020+"        -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Atualizando totais valorizacao"###"Segundo(s)"
   nHorIni := Seconds()
Endif

If ! lRet             
   aCri := aClone(aRetFun[2])
   If lHelp            
      PLSXCRIGUI(aCri,"1","",BCL->BCL_ALIAS)
   Endif   
Endif   

BCL->(DbGoTo(nRecBCL))
BCL->(DbSetOrder(nOrdBCL))

Return({lRet,aCri,aBDXSeAnGl})
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA720MF Ё Autor Ё Tulio Cesar           Ё Data Ё 13.06.00 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Muda a fase...                                             Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720MF(aPar) 
//os parametros 13 e 14 estao liberados p/ uso
LOCAL aArea     	:= GetArea()
LOCAL aAreaBD6  	:= {}
LOCAL aAreaBD7  	:= {}
LOCAL nI			:= 0
LOCAL nJ        	:= 0              
LOCAL nPos			:= 0
LOCAL lRet			:= .F.
LOCAL cChaveBD6 	:= ""
LOCAL nRecVBD7  	:= 0
LOCAL nVlrTxPg  	:= 0
LOCAL nPercGlo  	:= 0   
LOCAL nPerGloTx 	:= 0
LOCAL nOldVlrPag	:= 0
LOCAL lValido		:= .F.
LOCAL nOrdBCL   	:= BCL->(IndexOrd())
LOCAL nRecBCL   	:= BCL->(Recno())
LOCAL cAlias    	:= aPar[1]
LOCAL cTipo     	:= aPar[2]
LOCAL cCodOpe   	:= aPar[3]
LOCAL cTipoGuia 	:= aPar[4]
LOCAL cCpoFase  	:= aPar[5]
LOCAL cCodLDP   	:= aPar[6]
LOCAL cCodPEG   	:= aPar[7]
LOCAL cGuiRel   	:= aPar[8]
LOCAL lAutori  	:= aPar[09]
LOCAL dDatPro   	:= aPar[10]
LOCAL lHelp     	:= aPar[11]
LOCAL cAliasPri 	:= aPar[16]
LOCAL aItensGlo 	:= aPar[17]
LOCAL cChaveLib 	:= Iif( Len(aPar)>=31,aPar[31],"") 
LOCAL lNegProPac	:= Iif( Len(aPar)>=32,aPar[32],.F.) 
LOCAL lGetCri   	:= Iif( Len(aPar)>=33,aPar[33],.F.) 
LOCAL aFiltro		:= {}                                      
LOCAL aDadRda   	:= PLSGETRDA()
LOCAL aDadUsr   	:= PLSGETUSR()
LOCAL cLocalExec	:= If(lAutori,"1","2")
LOCAL cNextFase	:= ""
LOCAL aRetAux   	:= aRetAux := {.F.,"",{}}
LOCAL cTipPre   	:= ""
LOCAL nOpca     	:= 0 
LOCAL cNivel    	:= ""
LOCAL nMovMud   	:= 0           
LOCAL nMovCri   	:= 0                                                         
LOCAL nMovErro  	:= 0
LOCAL cSQL      	:= ""              
LOCAL aCritPEG  	:= {}       
LOCAL aRet      	:= {}
LOCAL cChaveGui	:= ""
LOCAL cMatricUsr	:= &(cAlias+"->("+cAlias+"_OPEUSR+"+cAlias+"_CODEMP+"+cAlias+"_MATRIC+"+cAlias+"_TIPREG)")
LOCAL cPacote   	:= ""  
LOCAL lReanaliza	:= .T.
LOCAL nVlrPagLiq	:= 0
LOCAL aRetCobLiq	:= {}
LOCAL lVlrACB   	:= BD6->(FieldPos("BD6_VLRACB")) > 0 .And. BD6->BD6_VLRACB > 0
LOCAL nOrdBAU		:= 0
LOCAL nRecBAU   	:= 0
LOCAL nRecBD7   	:= 0
LOCAL nSomGloBD7	:= 0      
LOCAL nVlrMan		:= 0
LOCAL _nVlrBD6  	:= 0
LOCAL _nDifBD6  	:= 0
LOCAL lDoppler  	:= .F.
LOCAL cCodTabSlv	:= ""
LOCAL cChvGOri		:= ""
LOCAL cNumLib		:= ""
LOCAL nSaGuor		:= 0
LOCAL nMaiorSld	:= 0
LOCAL cRetTx    	:= "0" 
LOCAL oBrwIte		:= NIL
LOCAL lProcRev 	:= .F. 
LOCAL nIndRecBD6	:= 0 
LOCAL nQtdPto   	:= 0
LOCAL lCopPag   	:= Len(aDadUsr) >= 72 .and. aDadUsr[72] == "1" // indica que deve calcular a co-participacao com base no valor pago ao prestador
LOCAL nTotEventos	:= 0
LOCAL aThreads		:= {}
LOCAL nCont			:= 0
LOCAL nAuxTot		:= 0
LOCAL nAuxTot2		:= 0
LOCAL cNameBAU  	:= BAU->(RetSQLName("BAU"))
LOCAL cFilBAU   	:= BAU->(xFilial("BAU"))
LOCAL cNameUser 	:= ""
LOCAL lSolicit  	:= .F.         
LOCAL aPLS475   	:= If(Len(aPar)>=29,aPar[29],{.F.,"",""}) 
LOCAL lPagAto   	:= If(Len(aPar)>=30,aPar[30],.F.) 
LOCAL lProtoc		:= If(Len(aPar)>=34,aPar[34],.F.) 
LOCAL lRecGlo		:= If(Len(aPar)>=35,aPar[35],.F.)
LOCAL nIndMudFas    := 0
LOCAL nRecMudFas    := 0                                 
/*VARIAVEIS DE FIELDPOS*/
LOCAL lBD5_PARCOP := BD5->(Fieldpos("BD5_PARCOP")) > 0 
LOCAL lBD5_NPARCE := BD5->(Fieldpos("BD5_NPARCE")) > 0
LOCAL lBD6_DTANAL := BD6->(FieldPos("BD6_DTANAL")) > 0 //BD6
LOCAL lBD6_MAJORA := BD6->(FieldPos("BD6_MAJORA")) > 0
LOCAL lBD6_PERDES := BD6->(FieldPos("BD6_PERDES")) > 0  
LOCAL lBD6_CHVNIV := BD6->(FieldPos("BD6_CHVNIV")) > 0 
LOCAL lBD6_NIVAUT := BD6->(FieldPos("BD6_NIVAUT")) > 0
LOCAL lBD6_CDTBRC := BD6->(FieldPos("BD6_CDTBRC")) > 0
LOCAL lBD6_PAGRDA := BD6->(FieldPos("BD6_PAGRDA")) > 0
LOCAL lBD6_VRPRDA := BD6->(FieldPos("BD6_VRPRDA")) > 0
LOCAL lBD6_VLTXPG := BD6->(FieldPos("BD6_VLTXPG")) > 0 
LOCAL lBD6_BLOCPA := BD6->(FieldPos("BD6_BLOCPA")) > 0
LOCAL lBD6_DESBPF := BD6->(FieldPos("BD6_DESBPF")) > 0
LOCAL lBD6_CONSFR := BD6->(FieldPos("BD6_CONSFR")) > 0
LOCAL lBD6_F_VLPF := BD6->(FieldPos("BD6_F_VLPF")) > 0
LOCAL lBD6_CNTCOP := BD6->(FieldPos("BD6_CNTCOP")) > 0
LOCAL lBD7_VTXPAP := BD7->(FieldPos("BD7_VTXPAP")) > 0 //BD7
LOCAL lBD7_VLTXPG := BD7->(FieldPos("BD7_VLTXPG")) > 0
LOCAL lBD7_DTANAL := BD7->(FieldPos("BD7_DTANAL")) > 0
LOCAL lBD7_PRCHES := BD7->(FieldPos("BD7_PRCHES")) > 0
LOCAL lBD7_VLRTAD := BD7->(FieldPos("BD7_VLRTAD")) > 0
LOCAL lBD7_CODUNC := BD7->(FieldPos("BD7_CODUNC")) > 0
LOCAL lBD7_RFTDEC := BD7->(FieldPos("BD7_RFTDEC")) > 0
LOCAL lBD7_VLRBPF := BD7->(FieldPos("BD7_VLRBPF")) > 0
LOCAL lBD7_VTXPCT := BD7->(FieldPos("BD7_VTXPCT")) > 0
LOCAL lBD7_PRTXPG := BD7->(FieldPos("BD7_PRTXPG")) > 0
LOCAL lBD7_REDCUS := BD7->(FieldPos("BD7_REDCUS")) > 0
LOCAL lBD7_MAJORA := BD7->(FieldPos("BD7_MAJORA")) > 0
LOCAL lBD7_SAGUOR := BD7->(FieldPos("BD7_SAGUOR")) > 0
LOCAL lBD7_GUIORI := BD7->(FieldPos("BD7_GUIORI")) > 0 
LOCAL lBD7_SALDO  := BD7->(FieldPos("BD7_SALDO")) > 0
Local lGlosado := GetNewPar("MV_PLGLOSA",.F.)
Local lLmpCpo     := GetNewPar("MV_PLLCRFA",.T.) 

If Len(aPar) >= 19
   lReanaliza := aPar[19]
	If Len(aPar) >= 21
		oBrwIte := aPar[21]
		If Len(aPar) >= 22
			lProcRev := aPar[22]
			If Len(aPar) >= 23
				nIndRecBD6 := aPar[23]
				If Len(aPar) >= 28
					lSolicit := aPar[28]
				Endif
			Endif
		Endif
	Endif	
Endif

If BCL->BCL_TIPGUI <> cTipoGuia
	BCL->(DbSetOrder(1))
	BCL->(MsSeek(xfilial("BCL")+PLSINTPAD()+cTipoGuia))
EndIf
                                                                    
If cTipo == "3"
   cNextFase := aPar[12]
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Guia de reembolso jah entra faturada									 				Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cTipoGuia == '04'
	lReanaliza := .F.                                                                 
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento para Movimentacao...                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cTipo == "1"
       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
       //Ё Guarda indice selecionado pelo usuario para restaurar no final           Ё
       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       nIndMudFas := &(cAlias+"->(IndexOrd()) ")
       nRecMudFas := &(cAlias+"->(Recno()) ")
          
       cChaveGui := &(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMERO+"+cAlias+"_ORIMOV)")
       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
       //Ё Executa funcao generica para validar a guia...                           Ё
       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       If lReanaliza
          aRet    	:= PLSA720VMF(lAutori,dDatPro,cAlias,cChaveGui,cAliasPri,cLocalExec,cTipoGuia,cGuiRel,.F.,lSolicit,cChaveLib,lNegProPac,lGetCri,cTipoGuia,lRecGlo)
          aRetAux 	:= aRet[1]
          cNivel  	:= aRet[2]
          //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
          //Ё Caso haja critica verifica se vai para conferencia ou continuar como dig.Ё
          //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
          If !lSolicit .And. ! aRetAux[1] 
             cNextFase := "2"
	         //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	         //Ёanalisar se houve erro controlado, se for o caso a proxima fase nao sera atribuido e sim continuara em digitacao
	         //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
             If Len(aRetAux) >= 2 .And. Ascan(aRetAux[2],{ |x| x[1] == __aCdCri032[1]}) > 0
                cNextFase := "1"                                          
		        //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		        //ЁGravar as criticas 
		        //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
                If lHelp .And. ! lAutori
                   PLSXCRIGUI(aRetAux[2],"1",cNivel,BCL->BCL_ALIAS,STR0021) //"CRITICAS DE INTEGRIDADE!!! A MUDANCA DE FASE NAO PODE SER FEITA"
                EndIf   
             EndIf   
          Else 
	         //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	         //Ёnao houve critica passar para pronta
	         //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
             cNextFase := "3"
          EndIf
       Else                  
          If cTipoGuia == '04' .AND. !lProtoc//reembolso          	 
          	 cNextFase  := '4'
          Else
          	 cNextFase := "3"
          EndIf
       EndIf   
       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
       //Ё Verifica se tem critica que faz a glosa automatica					
       //Ё e coloca como pronta 													
       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд      
       If !lSolicit .and. BD6->( FieldPos("BD6_ENVCON") ) > 0 .And. BD6->BD6_ENVCON <> '1' .And. Len( aRetAux ) >= 2 .And. Len( aRetAux[2] ) > 0
       
           For nI := 1 To Len( aRetAux[2] )
               If !Empty(aRetAux[2,nI,1])
               
			       If __aCdCri097[1] == aRetAux[2,nI,1]
			          lValido   := .T.
			       Else
			          lValido   := .F.
					  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					  //| For para acerto														  					|
					  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды                    
					  If ValType(aVolBD7) == 'A'
				          For nJ := 1 To Len(aVolBD7)
							  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							  //| Alimenta variaveis													  					|
							  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды                    
	  			              cChaveBD6 := aVolBD7[nJ,1]
	  			              nRecVBD7  := aVolBD7[nJ,2]
	  			              nVlrTxPg  := aVolBD7[nJ,3]
							  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							  //| Posiciona																  					|
							  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды                    
	  			              BD7->( DbGoTo(nRecVBD7) )
							  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							  //| Ajusta valores														  					|
							  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды                    
							  BD7->( RecLock("BD7",.F.) )
								  BD7->BD7_VLTXPG := nVlrTxPg
				        		  BD7->BD7_VLRPAG := BD7->BD7_VLRPAG + nVlrTxPg
				   				  BD7->BD7_VLRGLO := BD7->BD7_VLRGLO - nVlrTxPg
		   				      BD7->( MsUnLock() )
	                      Next
						  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						  //| Ajusta o valor do BD6													  				|
						  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды                    
						  If Len(aVolBD7) > 0
		  			          PLSTOTGUI(cChaveBD6)
		  			      EndIf    
	  			      EndIf    
			          Exit
			       EndIf
			   EndIf    
	       Next
	   EndIf                     
       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
       //Ё Coloca como pronta																		  Ё
       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   If lValido
          cNextFase := "3"
	   EndIf
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Parcelamento de Co-Participacao ...                          						  			Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
	   If &(cAlias)->(FieldPos(cAlias+"_PARCOP")) > 0 .and. &(cAlias)->(FieldPos(cAlias+"_NPARCE")) > 0 .and. &(cAlias+"->"+cAlias+"_PARCOP") == "1" .and. &(cAlias+"->"+cAlias+"_NPARCE") > 0
    		PLSPARCOP(cTipo,cNextFase,cChaveGui,cMatricUsr)
       Endif
       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
       //Ё Inicia transacao se mudanca de fase foi aceita...                        Ё
       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       If &(cAlias+"->"+cAlias+"_FASE") <> cNextFase .Or. lValido
          PLSA720GMF(cNextFase,cCpoFase,If(!aRetAux[1],aRetAux[2],{}),lAutori,cAlias,cChaveGui,lValido,lPagAto)
       Endif             
       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
       //Ё Restaura indice e posicao selecionada pelo usuario                       Ё
       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       &(cAlias+"->(DbSetOrder("+Str(nIndMudFas)+")) ")
       &(cAlias+"->(DbGoTo("+Str(nRecMudFas)+")) ")  
       
//Ё Tratamento para PEGS                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
ElseIf cTipo == "2"               

       aFiltro     	:= aPar[18]
       cNameUser	:= If(Len(aPar)>=27,aPar[27],"")
       nTotEventos	:= If(Len(aPar)>=24,aPar[24],0)
       aThreads    	:= If(Len(aPar)>=25,aPar[25],{})
       nCont       	:= If(Len(aPar)>=26,aPar[26],0)
       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
       //Ё Navega por todo os lancamentos do PEG...                                 Ё
       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       cSQL := "SELECT "+RetSQLName(cAliasPri)+".R_E_C_N_O_ AS REG FROM "+RetSQLName(cAliasPri)+","+cNameBAU+" WHERE "
       cSQL += cAliasPri+"_FILIAL = '"+xFilial(cAliasPri)+"' AND "
       cSQL += cAliasPri+"_CODOPE = '"+BCI->BCI_CODOPE+"' AND "
       cSQL += cAliasPri+"_CODLDP = '"+BCI->BCI_CODLDP+"' AND "
       cSQL += cAliasPri+"_CODPEG = '"+BCI->BCI_CODPEG+"' AND "
       cSQL += "( "+cAliasPri+"_FASE = '1' ) AND "
       cSQL += "( "+cAliasPri+"_SITUAC = '1' ) AND "
       If Len(aFiltro) >=2
          cSQL += "( "+cAliasPri+"_CODOPE >= '"+aFiltro[1]+"' AND "+cAliasPri+"_CODOPE <= '"+aFiltro[2]+"' ) AND "
       Endif   

       If Len(aFiltro) >=4
          cSQL += "( "+cAliasPri+"_CODEMP >= '"+aFiltro[3]+"' AND "+cAliasPri+"_CODEMP <= '"+aFiltro[4]+"' ) AND "
       Endif   

       If Len(aFiltro) >=6
          cSQL += "( "+cAliasPri+"_CONEMP >= '"+aFiltro[5]+"' AND "+cAliasPri+"_CONEMP <= '"+aFiltro[6]+"' ) AND "
       Endif   

       If Len(aFiltro) >=8
          cSQL += "( "+cAliasPri+"_SUBCON >= '"+aFiltro[7]+"' AND "+cAliasPri+"_SUBCON <= '"+aFiltro[8]+"' ) AND "
       Endif   

       If Len(aFiltro) >=14
          cSQL += "( "+cAliasPri+"_LOCAL >= '"+aFiltro[13]+"' AND "+cAliasPri+"_LOCAL <= '"+aFiltro[14]+"' ) AND "
       Endif   
       If &(cAliasPri)->(FieldPos(cAliasPri+"_DTALTA")) > 0 
          cSQL += cAliasPri+"_DTALTA <> '"+Space(8)+"' AND "  
       Endif                                                                                     

       If &(cAliasPri)->(FieldPos(cAliasPri+"_STAFAT")) > 0
          cSQL += cAliasPri+"_STAFAT <> '0' AND "  
       Endif           
       If Len(aFiltro) >= 15 .And. ! Empty(Alltrim(aFiltro[15]))
          cSQL += PLSQINSQL(cAliasPri,Alltrim(aFiltro[15]))
       Endif   
       cSQL += RetSQLName(cAliasPri)+".D_E_L_E_T_ = ' ' AND "
       
       cSQL += "BAU_FILIAL = '"+cFilBAU+"' AND "
       cSQL += "BAU_CODIGO = "+cAliasPri+"_CODRDA AND "
       If Len(aFiltro) >=17 .And. BAU->(FieldPos("BAU_GRPPAG")) > 0
          cSQL += "( BAU_GRPPAG >= '"+aFiltro[17]+"' AND BAU_GRPPAG <= '"+aFiltro[18]+"' ) AND "       
       Endif     
       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
       //Ё Verifica data de/ate do evento caso a rotina seja chamada pelo PLSA475   Ё
       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
       If ValType(aPLS475) == "A" .and. aPLS475[1]
          cSQL += cAliasPri+"_DATPRO >= '"+DtoS(aPLS475[2])+"' AND " + cAliasPri+"_DATPRO <= '"+DtoS(aPLS475[3])+"' AND "
       EndIf
       
       cSQL += cNameBAU+".D_E_L_E_T_ = ' '"

       cSQL += "ORDER BY "+cAliasPri+"_FILIAL, "+cAliasPri+"_CODOPE, "+cAliasPri+"_CODLDP, "+cAliasPri+"_CODPEG, "+cAliasPri+"_FASE, "+cAliasPri+"_NUMERO, "+cAliasPri+"_DATPRO"
       PLSQuery(cSQL,"TrbFase")
       
       While ! TrbFase->(Eof())
             //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
             //Ё Posicione no registro...                                                 Ё
             //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
             DbSelectArea(cAliasPri)
             DbGoTo(TrbFase->REG)

             cChaveGui  := &(cAliasPri+"->("+cAliasPri+"_CODOPE+"+cAliasPri+"_CODLDP+"+cAliasPri+"_CODPEG+"+cAliasPri+"_NUMERO+"+cAliasPri+"_ORIMOV)")
             //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
             //Ё Ponto de entrada p bypassar uma nota com base em regra especifica        Ё
             //Ё no processo de mudar a peg de uma PEG/Lote de Pegs                       Ё
             //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
             If ExistBlock("PLS720VF")
                If ! ExecBlock("PLS720VF",.F.,.F.,{cAliasPri,cNameUser})
                   If Len(aThreads) > 0 .And. nCont > 0 .And. nTotEventos > 0
                      PLSATUVGL(aThreads,nCont,nTotEventos,"2",&(cAliasPri+"->"+cAliasPri+"_QTDEVE"),"PLS720VF",cAliasPri,cChaveGui)
                   Endif   
                   TrbFase->(DbSkip())
                   Loop
                Endif
             Endif   

             If &(cAliasPri)->(FieldPos(cAliasPri+"_DTALTA")) > 0 .And. Empty(&(cAliasPri+"->"+cAliasPri+"_DTALTA"))
                If Len(aThreads) > 0 .And. nCont > 0 .And. nTotEventos > 0
                   PLSATUVGL(aThreads,nCont,nTotEventos,"2",&(cAliasPri+"->"+cAliasPri+"_QTDEVE"),"DTALTA",cAliasPri,cChaveGui)
                Endif   
                TrbFase->(DbSkip())
                Loop
             Endif      
             //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
             //Ё Executa funcao generica para validar a guia...                           Ё
             //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
             aRet    := PLSA720VMF(lAutori,&(cAliasPri+"->"+cAliasPri+"_DATPRO"),cAlias,cChaveGui,cAliasPri,cLocalExec,cTipoGuia,cGuiRel,.T.,lSolicit,cChaveLib)

             aRetAux := aRet[1]
             cNivel  := aRet[2]

             If  ! aRetAux[1] .And. Len(aRetAux) >= 2 .And. aRetAux[2,1,1] == "540"
                 If Len(aThreads) > 0 .And. nCont > 0 .And. nTotEventos > 0
                    PLSATUVGL(aThreads,nCont,nTotEventos,"2",&(cAliasPri+"->"+cAliasPri+"_QTDEVE"),"PLSA720VMF "+IF(Len(aRetAux)>=3,aRetAux[3,1,2],""),cAliasPri,cChaveGui)
                 Endif   
             Else
                 If Len(aThreads) > 0 .And. nCont > 0 .And. nTotEventos > 0
                    PLSATUVGL(aThreads,nCont,nTotEventos,"1",&(cAliasPri+"->"+cAliasPri+"_QTDEVE"),"PLSA720MF",cAliasPri,cChaveGui)
                 Endif
             Endif       

             If ! aRetAux[1]
                aRetAux := {.F.,"",aRetAux[2]}
             Else
                aRetAux := {.T.,cNextFase,{}}
             Endif      
             //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
             //Ё Caso haja critica verifica se vai para conferencia ou continuar como dig.Ё
             //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
             If ! aRetAux[1]
                aadd(aCritPEG,{cChaveGui,aRetAux})
                
                If Len(aRetAux) >= 3 .And. Ascan(aRetAux[3],{ |x| x[1] == __aCdCri032[1]}) > 0
                   cNextFase := "1"                                          
                Else
                   cNextFase := "2"
                Endif   
             Else
                cNextFase := "3"
             Endif      
       	   	 //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   	 //Ё Parcelamento de Co-Participacao ...                          						    Ё
		   	 //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
             If !(cTipoGuia $ "03|05|06") .And. lBD5_PARCOP .And. lBD5_NPARCE .And. BD5->BD5_PARCOP == "1" .And. BD5->BD5_NPARCE > 0 
    			PLSPARCOP(cTipo,cNextFase,cChaveGui,cMatricUsr)
      		 Endif
      
             If     cNextFase $ "2"
                    nMovCri ++ 	
             ElseIf cNextFase == "3"   
                    nMovMud ++
             ElseIf cNextFase == "1"
                    nMovErro ++
             Endif       
             //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
             //Ё Inicia transacao se mudanca de fase foi aceita...                        Ё
             //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
             If &(cAliasPri+"->"+cAliasPri+"_FASE") <> cNextFase
                PLSA720GMF(cNextFase,cCpoFase,aRetAux[3],lAutori,cAliasPri,cChaveGui)
             Endif
               
       TrbFase->(DbSkip())
       EndDo
       
       TrbFase->(DbCloseArea())
       RestArea(aArea)                                        
       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
       //Ё Trata o PEG...                                                           Ё
       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       If nMovCri > 0 .Or. nMovMud > 0 .Or. nMovErro > 0
       
          If lHelp
             If nMovCri == 0 .And. nMovErro == 0
                MsgInfo(STR0022) //"Mudanca de Fase do PEG concluida com sucesso"
             Else
                MsgInfo(STR0023+Chr(13)+Chr(13)+; //"Mudanca de Fase do PEG nao concluida completamente"
                        STR0024+Str(nMovMud)+Chr(13)+Chr(13)+; //"Movimentos com fase pronto "
                        STR0025+Str(nMovCri)+Chr(13)+Chr(13)+; //"Movimentos com fase conferencia "
                        STR0026+Str(nMovErro)) //"Movimentos com erro controlado de integridade "
                                    
             Endif   
          Endif   
       ElseIf lHelp
          Help("",1,"PLSA720MF")
       Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento para somente mudar a fase...                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
ElseIf cTipo == "3"               
       cChaveGui  := &(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMERO+"+cAlias+"_ORIMOV)")       
       DbSelectArea(cAlias)
       If !lProcRev
	       RecLock(cAlias,.F.)
	       &(cAlias+"->"+cAlias+"_FASE") := cNextFase
	       If cNextFase == "3" //Pronta
	       	  	If &(cAlias+"->(FieldPos('"+cAlias+"_DTANAL'"+"))") > 0
              		&(cAlias+"->"+cAlias+"_DTANAL") := dDataBase		//Data da mudanca de fase da guia                        	       
	       		Endif
	       		If BDX->BDX_VLRGLO == 0 .AND. &(cAlias+"->"+cAlias+"_VLRGLO") > 0
	       			&(cAlias+"->"+cAlias+"_VLRGLO") := 0
	       		Endif
	       EndIf
	       If  cNextFase == "1" // DIGITACAO
				If BCI->(FieldPos('BCI_CODGLO')) > 0
		       	BCI->(RecLock("BCI",.F.))
		          		BCI->BCI_CODGLO := ""
		          		BCI->BCI_VLRGLO := 0		
		          	BCI->(MsUnLock())
				EndIf
			  	If &(cAlias+"->(FieldPos('"+cAlias+"_CODGLO'"+"))") > 0
			  		&(cAlias+"->"+cAlias+"_CODGLO") := ""                        	       
              Endif
				  If &(cAlias+"->(FieldPos('"+cAlias+"_DTANAL'"+"))") > 0
				  		&(cAlias+"->"+cAlias+"_DTANAL") := StoD("")		//Data da mudanca de fase da guia                        	       
	              Endif
	              &(cAlias+"->"+cAlias+"_VLRPAG") := 0
	              &(cAlias+"->"+cAlias+"_VLRGLO") := 0
	              &(cAlias+"->"+cAlias+"_VLRBPR") := 0
	              &(cAlias+"->"+cAlias+"_VLRMAN") := 0
	              &(cAlias+"->"+cAlias+"_VLRPF")  := 0
	              &(cAlias+"->"+cAlias+"_VLRBPF") := 0
	              &(cAlias+"->"+cAlias+"_VLRTPF") := 0
	              &(cAlias+"->"+cAlias+"_VLRTAD") := 0
	              	                                   
	              If &(cAlias+"->(FieldPos('"+cAlias+"_REGFOR'))") > 0
		              If Empty(&(cAlias+"->"+cAlias+"_REGFOR"))
			              If  &(cAlias+"->(FieldPos('"+cAlias+"_REGATE'))") > 0 .And. &(cAlias+"->(FieldPos('"+cAlias+"_GUIINT'))") > 0 .and.  &(cAlias+"->"+cAlias+"_TIPGUI") <> '06'
								&(cAlias+"->"+cAlias+"_REGATE") := ''
								&(cAlias+"->"+cAlias+"_GUIINT") := ''
						  Endif
					  Endif  	
	              Endif
	       Endif   
	       MsUnLock()
	   Endif    
       lDoppler := .F.
                  
       BD6->(DbSetOrder(1))
       If BD6->(MsSeek(xFilial("BD6")+cChaveGui))
          While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == xFilial("BD6")+cChaveGui
                
                If nIndRecBD6 <> 0 .and. nIndRecBD6 <> BD6->(Recno())
                	BD6->(DbSkip())
                	loop
                Endif                                                 
                
                nVlrPagLiq := 0          
                cCodTabSlv := BD6->BD6_CODTAB
                
                If      cNextFase == "3" .And. !lProcRev//pronto
                        BD6->(RecLock("BD6",.F.))
                        BD6->BD6_FASE   := cNextFase
						If lBD6_DTANAL
							BD6->BD6_DTANAL := dDataBase	//Data da mudanca de fase da guia
                        Endif
                        BD6->(MsUnLock()) //digitacao
                ElseIf  cNextFase == "1"              
                
                        BD6->(RecLock("BD6",.F.))
                        BD6->BD6_FASE   := cNextFase
						If lBD6_DTANAL
							BD6->BD6_DTANAL := StoD("")		//Data da mudanca de fase da guia                        
                        Endif
                        BD6->BD6_VLRPAG := 0
                        BD6->BD6_VLRMAN := 0
                        BD6->BD6_VLRGLO := 0
                        BD6->BD6_VLRBPR := 0
                        BD6->BD6_VLRPF  := 0
                        BD6->BD6_VLRBPF := 0
                        BD6->BD6_PERTAD := 0
                        BD6->BD6_PERHES := 0
                        BD6->BD6_VLRTAD := 0
                        BD6->BD6_VLRTPF := 0
                        BD6->BD6_ALIAPF := ""
                        BD6->BD6_PERCOP := 0
                        BD6->BD6_TPPF   := ""
                        BD6->BD6_CODTAB := ""
                        
                        If lBD6_MAJORA
                           BD6->BD6_MAJORA := 0
                        Endif
                        
                        If lBD6_PERDES
                           BD6->BD6_PERDES := 0
                           BD6->BD6_VLRDES := 0 
                           BD6->BD6_TABDES := ""
                        Endif
                        
                        If lBD6_CHVNIV
                           BD6->BD6_CHVNIV := ""
                        Endif
                        
                        If lBD6_NIVAUT
                           BD6->BD6_NIVAUT := ""
                        Endif   
                        
                        If lBD6_CDTBRC
                           BD6->BD6_CDTBRC := ""
                        Endif   
                        
                        BD6->BD6_ALIATB := ""
                        
                        If lBD6_PAGRDA .And. lBD6_VRPRDA
                           BD6->BD6_PAGRDA := ""
                           BD6->BD6_VRPRDA := 0
                        Endif   

                        If lBD6_VLTXPG
                           BD6->BD6_VLTXPG := 0
                        Endif   

                        If lBD6_BLOCPA .And. lBD6_DESBPF .And. BD6->BD6_BLOCPA == "1" .And. AllTrim(BD6->BD6_DESBPF) == cMsgGloCB
                           BD6->BD6_BLOCPA := ""
                           BD6->BD6_DESBPF := ""
                        Endif

                        If lBD6_CONSFR
                           If  lBD6_F_VLPF
                               BD6->BD6_F_VLPF := 0
                           Endif
                           BD6->BD6_CONSFR := "0"
                           BD6->BD6_F_VLOR := 0
                           BD6->BD6_F_VFRA := 0
                           BD6->BD6_F_PPER := 0
                           BD6->BD6_F_TXOR := 0
                           BD6->BD6_F_TOOR := 0
                           BD6->BD6_F_POTX := 0
                        Endif                  
                        
                        If lBD6_CNTCOP
                            BD6->BD6_CNTCOP := ""
                        Endif
                       	If BD6->BD6_MOTBPG==__aCdCri110[1]
                       		BD6->BD6_BLOPAG := "0"
							BD6->BD6_ENVCON := "0"
							BD6->BD6_MOTBPG := ""
							BD6->BD6_DESBPG := ""    
							
							BD7->(dbSetOrder(1))
							If BD7->(dbSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
							
								While !BD7->(Eof()) .And. BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)==;
								  						   BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)															
																	  						   
							        If BD7->BD7_BLOPAG == '1' .And. Empty(BD7->BD7_MOTBLO)
										BD7->(RecLock("BD7",.F.))								  						   
											BD7->BD7_BLOPAG := "0"	 
						                    BD7->BD7_MOTBLO := ""
						                    BD7->BD7_DESBLO := ""
										BD7->(MsUnlock())							  						   							  						   
									EndIf
																			
									BD7->(dbSkip())								  						   
								EndDo	 
								
							EndIf							
						EndIf                  
                        AnalisaBlo("0")

                        BD6->(MsUnLock()) //digitacao
                       //здддддддддддддддддддддддддддддддддддддддддддддддд©
                       //Ё Ponto de Entrada retorno de fase               Ё
                       //юдддддддддддддддддддддддддддддддддддддддддддддддды  
                       If ExistBlock("PLRFASBD6")
                         ExecBlock("PLRFASBD6",.F.,.F.,{BD6 ->(Recno())})
                       Endif
                Endif                
                
                If cNextFase == "3" .or. lProcRev                   	
                	
                	nPercGlo := 0
					
					//coloquei esse !lprocrev aqui pois na revalorizacao eu nao tenho o dado* no array aItensGlo (*Parametro novo que indica se foi analisado pela crМtica (1-Procedimento 2-CrМtica))
					lRet := !lProcRev .and. (aScan(aItensGlo, {|x| x[1] == BD6->BD6_SEQUEN .And. IIf(Len(x) > 7, x[8] == "2",.F.)}) > 0)

					If !lRet 					
						nPos := Ascan(aItensGlo,{ |x| x[1] == BD6->BD6_SEQUEN })	
						If nPos > 0 
							If !lProcRev
								//Nao colocar round em funcao de em valores grandes com glsoas pequenas
								//exemplo 100.000 glosando 15,00 o percentual de glosa deve ter varias decimais para
								//o correto funcionamento do calculo
								nPercGlo  := (aItensGlo[nPos,3]*100)/BD6->BD6_VLRMAN //Base de Pagamento
							Else
								//Nao colocar round em funcao de em valores grandes com glsoas pequenas
								//exemplo 100.000 glosando 15,00 o percentual de glosa deve ter varias decimais para
								//o correto funcionamento do calculo
								nPercGlo  := (aItensGlo[nPos,3]*100)/aItensGlo[nPos,6] //Base de Pagamento
								nVlrMan   := aItensGlo[nPos,6]
								
								If Len(aItensGlo[nPos])>=8 .and. aItensGlo[nPos][8] == "1"
									nPercGlo := aItensGlo[nPos][7]
								Endif
							Endif
							If Len(aItensGlo[nPos]) >= 5 .And. lBD7_VTXPAP
								nPerGloTx := aItensGlo[nPos,5] //Valor da Diferenca entre TX (BDX_VLRGTX)
							EndIf
							
							If Len(aItensGlo[nPos]) >= 4 .And. lBD7_VLTXPG //BDX_GLTXPG = "1" Glosa Tx Pagamento
								cRetTx := aItensGlo[nPos,4]
		      				EndIf	
	                   	Else
	                      nPercGlo  := 0
	                      nPerGloTx := 0
	                   	Endif   	                   	
					EndIf
                Else
                   nPercGlo  := 0    
                   nPerGloTx := 0
                Endif        
                
                If cNextFase == "3" .And. nPercGlo == 100 .And. GetNewPar("MV_PLSGCGP","0") == "1" 
                   BD6->(RecLock("BD6",.F.))
	                   If lBD6_BLOCPA
	                      BD6->BD6_BLOCPA := "1"
	                   Endif   
	
	                   If lBD6_DESBPF
	                      BD6->BD6_DESBPF := cMsgGloCB
	                   Endif   
                   BD6->(MsUnLock())
                Endif
                
                lDoppler   := ProcDop(BD6->BD6_CODPAD,BD6->BD6_CODPRO,cCodTabSlv)
                
                nSomGloBD7 := 0
                
                BD7->( DbSetOrder(1) )
                If BD7->(MsSeek(xFilial("BD7")+cChaveGui+BD6->BD6_SEQUEN))
                   While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == xFilial("BD7")+cChaveGui+BD6->BD6_SEQUEN
                                      
                         If cNextFase == "1"         
                         	If ! lDoppler
								BD7->(RecLock("BD7",.F.))
                                   BD7->BD7_VLRPAG := 0
                                   BD7->BD7_VLRMAN := 0
                                   BD7->BD7_VLRBPR := 0
                                   BD7->BD7_VLRGLO := 0
                                   BD7->BD7_COEFUT := 0
                                   BD7->BD7_PERCEN := 0
                                   BD7->BD7_ALIAUS := ""                                       
                                   BD7->BD7_VLRTPF := 0
                                   BD7->BD7_COEFPF := 0
                                   BD7->BD7_TPCOPF := ""
                                   BD7->BD7_PERPF  := 0
                                   BD7->BD7_ALIPF  := ""
                                   BD7->BD7_FTMTPF := 0                               
                                   BD7->BD7_FASE   := cNextFase                                
                                   
								   If lBD7_DTANAL
								   		BD7->BD7_DTANAL := StoD("") //Data da mudanca de fase da guia
                                   EndIf
                                   
                                   BD7->BD7_PDCGAU := 0
                                   BD7->BD7_VLCGAN := 0
                                   BD7->BD7_USCGAN := 0
                                   BD7->BD7_PERHES := 0
                                   
                                   If lBD7_PRCHES
	                                   BD7->BD7_PRCHES := 0
	                               EndIf
	                                   
                                   BD7->BD7_DESCRI := ""
                                   BD7->BD7_DESERR := ""
                                
                                   If lBD7_VLRTAD
                                      BD7->BD7_VLRTAD := 0
                                   Endif   

                                   If lBD7_CODUNC
                                      BD7->BD7_CODUNC := ""
                                   Endif   
                                
                                   If lBD7_RFTDEC
                                      BD7->BD7_RFTDEC := 0
                                   Endif   

                                   If lBD7_VLRBPF
                                      BD7->BD7_VLRBPF := 0
                                   Endif   

                                   If lBD7_VLTXPG
                                      BD7->BD7_VLTXPG := 0
                                   Endif             

                                   If lBD7_VTXPCT
                                      BD7->BD7_VTXPCT := 0
                                   Endif             
                               
                                   If lBD7_PRTXPG
                                      BD7->BD7_PRTXPG := 0
                                   Endif             
                                                                
                                   If lBD7_REDCUS .And. BD7->BD7_REDCUS == '1'
                                   		BD7->BD7_REDCUS := '0'
								   EndIf             

								   If lBD7_MAJORA
                                      BD7->BD7_MAJORA := 0
                                   Endif                  
								   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
								   //Ё Quantidade gravada na guia de cobranca referente a guia de autorizacao.
								   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
								   If lBD7_SAGUOR
	             					   nSaGuor 			:= BD7->BD7_SAGUOR
	             					   BD7->BD7_SAGUOR 	:= 0
	                               EndIf

                                BD7->(MsUnLock())                    
								//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
								//Ё Quando for retorno de fase verifica se tem que retornar o saldo para a guia de autorizacao
								//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
								aAreaBD7  := BD7->(GetArea())
								If lLmpCpo	
									BD7->(RecLock("BD7",.F.))
										BD7->BD7_BLOPAG := "0"
										BD7->BD7_MOTBLO := ""
										BD7->BD7_DESBLO := ""
									BD7->(MsUnLock())									  
	
									BD6->(RecLock("BD6",.F.))
										BD6->BD6_BLOPAG := "0"
										BD6->BD6_MOTBPG := ""
										BD6->BD6_DESBPG := ""
										BD6->BD6_ENVCON := ""
									BD6->(MsUnLock())
                                EndIf
                                
								If lBD7_GUIORI .And. lBD7_SALDO
					                If BD7->( MsSeek( xFilial("BD7")+BD7->BD7_GUIORI ) )
					                
						                cChvGOri := BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)
										BD7->BD7_SALDO += nSaGuor
										
								    EndIf
								EndIf            
								//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
								//Ё maior saldo
								//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд 		     
								If lBD7_SALDO
									If BD7->BD7_SALDO > nMaiorSld
										nMaiorSld := BD7->BD7_SALDO
									EndIf
								EndIf	
								
								BD7->( RestArea(aAreaBD7) )
                            Else
                                BD7->(RecLock("BD7",.F.))
                                   BD7->(DbDelete())
                                BD7->(MsUnLock())
                            Endif   
                         ElseIf cNextFase == "3" .Or. lProcRev
								
								If lRet
									nPercGlo := PlRetPerGl(aItensGlo)
								EndIf
								                                             
                                BD7->(RecLock("BD7",.F.))
                                If !lProcRev
                                	BD7->BD7_FASE := cNextFase
									If lBD7_DTANAL
										BD7->BD7_DTANAL := dDataBase	//Data da mudanca de fase da guia                                	
                                	Endif
                                Endif
                                If BD7->BD7_BLOPAG == "1"
                                   	BD7->(MsUnlock())
                                   	BD7->(DbSkip())  
                                    Loop
                                Endif
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Opcao "3-Manter" - Mantem valores ja calculado pelo sistema que              Ё
								//Ё estavam em conferencia                                                       Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
                                //tive que colocar esse .or. ali pois o array tem o dado em posicoes diferentes, dependendo da situacao !!
                                //FAVOR NAO COMENTAR NOVAMENTE A PARTIR DO .OR.
                                If nPos <> 0 .And. ((lProcRev .and. aItensGlo[nPos][8] == '3') .or. (!lProcRev .and. aItensGlo[nPos][7] == '3')) 
                                 	BD7->(MsUnlock())
                                   	BD7->(DbSkip())  
                                    Loop
                                EndIf    
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё So vai entrar aqui para alterar o valor da taxa do pagamento quando existir  Ё
								//Ё diferenca entre taxa.. a empresa quer reconsidera taxa contratada pq a tx    Ё
								//Ё apresentada e menor que a contratada.. OBS. Nao altera o valor de pagamento	 Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
                                lAltTx := .F.
                                If nPos > 0 .And. nPerGloTx > 0 .And. lBD7_VLTXPG                               
                                   BD7->BD7_VLTXPG := BD7->BD7_VLTXPG - nPerGloTx
                                   BD7->BD7_VLRGLO := BD7->BD7_VLRGLO + nPerGloTx           
                                   nSomGloBD7 += BD7->BD7_VLRGLO
                                   lAltTx := .T.
		                        EndIf       
		                        
                                If (nPos > 0 .Or. lRet) .And. nPercGlo > 0 
                                       nOldVlrPag  := BD7->BD7_VLRMAN
									   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									   //Ё cRetTx = "1" Foi glosado todo o valor de taxa contratado 				    Ё
									   //Ё retira do valor de pagamento gera a glosa e zera o valor tx de pagamento		Ё
									   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
                                       If cRetTx == "1"
                                           BD7->BD7_VLRPAG := BD7->BD7_VLRPAG-BD7->BD7_VLTXPG 
       	                                   BD7->BD7_VLRGLO := BD7->BD7_VLTXPG 
       	                                   
       	                                   nSomGloBD7 += BD7->BD7_VLRGLO
    	                                   If lBD7_VLTXPG
	                                          BD7->BD7_VLTXPG := 0
        	                               Endif   
                                       Else    
	                                       BD7->BD7_VLRPAG := Round(nOldVlrPag-(nOldVlrPag*nPercGlo)/100,2)
    	                                   BD7->BD7_VLRGLO := Round((nOldVlrPag*nPercGlo)/100,2) 
    	                                   
    	                                   nSomGloBD7 += BD7->BD7_VLRGLO
										   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
										   //Ё Se o valor for "0" significa que foi utilizada a opcao de reconsiderar a taxaЁ
										   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
                                           If cRetTx == "0"
                                             //o sistema somente vai fazer o calculo proporcional da taxa se ele nao
                                             //informou valor da glosa da taxa, pois se ele informou o desconto ja foi feito la acima
		    	      					       	  If lBD7_VLTXPG .and. !lAltTx
			                                       BD7->BD7_VLTXPG := BD7->BD7_VTXPAP - round((BD7->BD7_VTXPAP*nPercGlo)/100,2)
		        	                           Endif   
		        	   					   		Else 
		        	                           BD7->BD7_VLTXPG := 0
										   		EndIf 
  
    	                               EndIf    
                                ElseIf (nPos > 0 .Or. lRet) .and. nPercGlo == 0 .And. BD7->BD7_VLRAPR > 0 .And. BD7->BD7_VLRAPR > BD7->BD7_VLRPAG
                                        If Empty(BD6->BD6_SEQIMP)				//Verifica se trata de PTU
	                                        BD7->BD7_VLRPAG := BD7->BD7_VLRAPR
	                                        BD7->BD7_VLRGLO := 0 
	                                        If lBD7_VLTXPG
	                                           BD7->BD7_VLTXPG := BD7->BD7_VLTXPG - round((BD7->BD7_VLTXPG*nPercGlo)/100,2)
	                                        Endif   
	                                	Else
										   	BD7->BD7_VLRPAG := BD7->BD7_VLRAPR*BD6->BD6_QTDPRO
	                                        BD7->BD7_VLRGLO := 0 
	                                        If lBD7_VLTXPG	                                	
	                                        	BD7->BD7_VLTXPG := BD7->BD7_VTXPAP
											Endif
										Endif	                                        
                                ElseIf nPos > 0 .and. nPercGlo == 0 .And. BD6->BD6_VLRAPR > 0 .And. BD6->BD6_VLRAPR > BD6->BD6_VLRPAG .and. Iif(ValType(aItensGlo[nPos][7] ) == "N",!aItensGlo[nPos][8] == "3",!aItensGlo[nPos][7] == "3")
		                               If Empty(BD6->BD6_SEQIMP)				//Verifica se trata de PTU
	                                        BD7->BD7_VLRPAG := BD7->BD7_VLRPAG+BD7->BD7_VLRGLO
  	                                        BD7->BD7_VLRGLO := 0                                                
	                                        If lBD7_VLTXPG
	                                           BD7->BD7_VLTXPG := BD7->BD7_VLTXPG - round((BD7->BD7_VLTXPG*nPercGlo)/100,2)
	                                        Endif         
	                                	Else
		                                	BD7->BD7_VLRPAG := BD7->BD7_VLRPAG+BD7->BD7_VLRGLO
  	                                        BD7->BD7_VLRGLO := 0                                                
	                                        If lBD7_VLTXPG
	                                       		BD7->BD7_VLTXPG := BD7->BD7_VTXPAP        
	                                       	Endif
	                                    Endif
                                //ATENCAO, NAO TIRAR ESSE ELSEIF DAQUI - DAHER (03/01/2006)
                                //SE A PESSOA NAO GLOSOU NADA, EU TENHO QUE PAGAR O VALOR BASE  
                                //QUALQUER NOVA REGRA DEVE SER ADICIONADA ACIMA DESTE ELSEIF
								ElseIf nPos > 0 .and. nPercGlo == 0    
             						If Empty(BD6->BD6_SEQIMP)				//Verifica se trata de PTU
             							BD7->BD7_VLRPAG := BD7->BD7_VLRMAN-BD7->BD7_VLRGLO // DEVIDO AO BOTAO MANTER

             							If ValType(aItensGlo[nPos][7] ) == "N"
             								If ValType(aItensGlo[nPos][8] ) == "C" .And. aItensGlo[nPos][8] != '3'
             									BD7->BD7_VLRGLO := 0 // DEVIDO AO BOTAO MANTER  TENHO QUE MATER O VALORES
             								Else
             									If ValType(aItensGlo[nPos][7] ) == "C" .And. aItensGlo[nPos][7] != '3'
             										BD7->BD7_VLRGLO := 0
             									EndIf

             								EndIf
             							EndIf
                    				Else  
                                		BD7->BD7_VLRPAG := BD7->BD7_VLRMAN
                                		BD7->BD7_VLRGLO := 0
                                		If lBD7_VLTXPG
                                			BD7->BD7_VLTXPG := BD7->BD7_VTXPAP
                                		Endif
                                	Endif
                                Endif
                                If BD7->BD7_BLOPAG <> "1" .or. !Empty(BD7->BD7_SEQIMP)
                                   nVlrPagLiq += BD7->BD7_VLRPAG
                                Endif   
                                
                                BD7->(MsUnLock())    
                        EndIf        
 
                   nRecBD7 := BD7->(Recno())
                   BD7->(DbSkip())
                   EndDo         
				   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				   //Ё Esta retornando a fase e tem guia principal informada
				   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				   If !Empty(cChvGOri)
					   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
					   //Ё Salva area BD6
					   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
					   aAreaBD6 := BD6->( GetArea() )
					   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
					   //Ё Atualiza saldo do bd6 e be2
					   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
					   If cAlias == 'BE4'
							PLSATUSS( cChvGOri + BD6->BD6_CODPAD + BD6->BD6_CODPRO ,,,nMaiorSld,"1",.T.,,6)	
					   Else
							PLSATUSS( cChvGOri + BD6->BD6_CODPAD + BD6->BD6_CODPRO ,,,nMaiorSld,"1",.F.,'',6 )	
					   EndIf          
					   nMaiorSld := 0					   
	                   BD6->(RestArea(aAreaBD6))
	               EndIf    
				   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				   //Ё Atualiza BD6
				   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
                   If lRet .And. cNextFase == "3"                     
						BD6->(RecLock("BD6",.F.))
                   			BD6->BD6_VLRGLO	:= nSomGloBD7              
	                  		BD6->BD6_VLRPAG	:= BD6->BD6_VLRMAN-BD6->BD6_VLRGLO 
							nPercGlo 		:= nSomGloBD7*100/BD6->BD6_VLRMAN
						BD6->(MsUnlock())                   
                   EndIf                                         
				   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				   //Ё Ajuste de casas decimais no ultimo BD7 caso o mesmo tenha diferenca de centavos
				   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
                   If nPercGlo > 0 .And. cNextFase == "3" .And. nRecBD7 > 0
                      BD7->(DbGoTo(nRecBD7))                
                      If !lProcRev
                      		_nVlrBD6 := (BD6->BD6_VLRMAN * nPercGlo) / 100
                      Else
                      		_nVlrBD6 := (nVlrMan * nPercGlo) / 100
                      Endif
					  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
					  //Ё se foi glosado 100% ou mantido a glosa (3-manter) nem entro aqui, na revalorizacao... estava gerando valor negativo
					  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
                      If _nVlrBD6 <> nSomGloBD7 .and. !(nPercGlo == 100 .and. lProcRev) .And. (!lProcRev .and. aItensGlo[nPos][7] != '3' )// .or. (lProcRev .and. aItensGlo[nPos][8] != '3'))
                         BD7->(RecLock("BD7",.F.))
                         If _nVlrBD6 > nSomGloBD7
                            _nDifBD6        := ( _nVlrBD6 - nSomGloBD7 )
                            BD7->BD7_VLRGLO := BD7->BD7_VLRGLO + _nDifBD6
                            BD7->BD7_VLRPAG := BD7->BD7_VLRPAG - _nDifBD6
                         Else       
                            _nDifBD6        := ( nSomGloBD7 - _nVlrBD6 )
                            BD7->BD7_VLRGLO := BD7->BD7_VLRGLO - _nDifBD6
                            BD7->BD7_VLRPAG := BD7->BD7_VLRPAG + _nDifBD6
                         Endif   
                         BD7->(MsUnLock())
                      Endif
                   Endif   
                   
             	Endif         

             If cNextFase == "3" .and. !lProcRev
             
                If ExistBlock("PLSCBVPG") .or. lCopPag .Or. lGlosado .And. !IsInCallStack('PLSA500ACT')
                
                   nOrdBD6 := BD6->(IndexOrd())
                   nRecBD6 := BD6->(Recno())
                   cTipPre := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_TIPPRE")
                   
                   If Empty(cTipPre)
                      nRecBAU := BAU->(Recno())
                      nOrdBAU := BAU->(IndexOrd())
   
                      BAU->(DbSetOrder(1))
                      BAU->(MsSeek(xFilial("BAU")+&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CODRDA")))
                      cTipPre := BAU->BAU_TIPPRE 
                
                      BAU->(DbGoTo(nRecBAU))
                      BAU->(DbSetOrder(nOrdBAU))
                   Endif
                   
                   aRetCobLiq := {.F.}
                   If BD6->BD6_QTDAPR > 0 .And. BD6->BD6_QTDAPR < BD6->BD6_QTDPRO
					   nQtdPto := BD6->BD6_QTDAPR
				   Else
				       nQtdPto := BD6->BD6_QTDPRO
				   Endif 
				    
				   If ExistBlock("PLSCBVPG")
	                  aRetCobLiq := ExecBlock("PLSCBVPG",.F.,.F.,{nVlrPagLiq,If(lVlrACB,BD6->BD6_VLRACB,0),BD6->BD6_CODPAD,BD6->BD6_CODPRO,cTipPre,nQtdPto})
	               Endif   
                   
                   If aRetCobLiq[1] .or. lCopPag .Or. lGlosado .And. !IsInCallStack('PLSA500ACT')
                   
                      cSlvChaveGui:=cChaveGui+BD6->BD6_SEQUEN // TRATAMENTO APOS ANLAISE DE GLOSAS PARA CLIENTES QUE TEM MAIS DE 1500 PROCEDIMENTOS SEM ISSO O SISISTEMA GASTA 5 HORAS PARA CONFIRMAR ANALISE DE GLOSA
                   
                      PLS720ZCB("1",cSlvChaveGui,BCL->BCL_ALIAS,.T.,.T.)                                          
                      
                      PLSA720EVE(BCL->BCL_TIPGUI,BCL->BCL_GUIREL,.F.,;
                                 &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_ANOPAG"),&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_MESPAG"),;
                                 BCL->BCL_ALIAS,cSlvChaveGui,{},cLocalExec,{},.T.,.F.,.T.,,,,,,,,{},{},cChaveLib,,.T.,lRecGlo)
                   Endif                                                                                          
                   
                   BD6->(DbSetOrder(nOrdBD6))
                   BD6->(DbGoTo(nRecBD6))
                Endif   
             Endif
             
             If cNextFase == "1" .And. lDoppler
                PLS720IBD7(&(cAlias+"->"+cAlias+"_PACOTE"),BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
                           BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",BD6->BD6_SEQUEN,;
                           BCL->BCL_CDORIT,BCL->BCL_TIPGUI,BD6->BD6_DATPRO,,,,,,,,{},{})
             Endif

          BD6->(DbSkip())
          Enddo
       Endif
                
       If !lProcRev
       		PLSTOTGUI(cChaveGui,.T.)             
                          
	       If ExistBlock("PLS720AG")
	          ExecBlock("PLS720AG",.F.,.F.,{cTipoGuia,cLocalExec,cChaveGui,aItensGlo,oBrwIte})
	       Endif   
	   Endif
	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  //Ё Parcelamento de Co-Participacao ...                          				 			 Ё
	  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
	  If !(cTipoGuia $ "03|05|06") .and.((cNextFase == "3" .And. (nPercGlo <> 100 .Or. (nPercGlo == 100 .And. GetNewPar("MV_PLSGCGP","0")== "0"))) .Or.;
	  	 (cTipo == "3" .and. cNextFase == "1")) .and. lBD5_PARCOP .and. lBD5_NPARCE .and. BD5->BD5_PARCOP == "1" .and. BD5->BD5_NPARCE > 0    
   	   
    		PLSPARCOP(cTipo,cNextFase,cChaveGui,cMatricUsr)
    	
      Endif
      
     If Existblock("PLS720FIM")
		ExecBlock("PLS720FIM",.F.,.F.,{cTipoGuia,cChaveGui})     
     Endif 
Endif  


If Existblock("PL720FIMMF")
	ExecBlock("PL720FIMMF",.F.,.F.,{cTipoGuia,cChaveGui})     
Endif 


BCL->(DbGoTo(nRecBCL))
BCL->(DbSetOrder(nOrdBCL))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retorno da funcao...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(aRetAux)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA720VMFЁ Autor Ё Tulio Cesar           Ё Data Ё 13.06.00 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Muda a fase...                                             Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/                                                                                                    
//lSolicit se eh solicitaГЦo via web nao valoriza a guia
Function PLSA720VMF(lAutori,dDataPro,cAlias,cChaveGui,cAliasPri,cLocalExec,cTipoGuia,cGuiRel,;
					lMsgProc,lSolicit,cChaveLib,lNegProPac,lGetCri,cTipGuia,lRecGlo)
LOCAL aArea		    := {}
LOCAL aAreaBD6 		:= {}
LOCAL aAreaBD7 		:= {}
LOCAL nAux          := 0
LOCAL nInd			:= 0
LOCAL nAaux  		:= 0
LOCAL nFor			:= 0
LOCAL nForL         := 0
LOCAL nValProc 		:= 0
LOCAL nValLim  		:= 0
LOCAL nRecBD6  		:= 0
LOCAL nForI         := 0
LOCAL nRegBD6       := 0
LOCAL nHorIni    	:= 0
LOCAL nHorGer    	:= 0
LOCAL nQtdPro		:= 0
LOCAL nI		 	:= 0
LOCAL nY		 	:= 0
LOCAL cTipGLo	 	:= ""
LOCAL cNivel  		:= ""
LOCAL cChvNiv 		:= ""
LOCAL cCodCri		:= ""
LOCAL cCodVet       := ""
LOCAL cDesVet       := ""
LOCAL cValVet       := ""
LOCAL cNivcRI       := ""
LOCAL cTipo         := ""        
LOCAL cAteRNA   	:= "0"      
LOCAL cPadInt		:= ""
LOCAL cPadCon		:= ""
LOCAL cRegAte		:= ""
LOCAL cRegInt		:= ""
LOCAL cGrpInt   	:= ""
LOCAL cTipAte 		:= ""
LOCAL cFinAte		:= ""
LOCAL cSequen       := ""
LOCAL cOriMov   	:= ""
LOCAL cRdaEDI    	:= ""
LOCAL cCodGlo    	:= ""
LOCAL cFaces	 	:= ""
LOCAL cDente	 	:= ""
LOCAL cCodPad       := ""
LOCAL cCodPro   	:= ""
LOCAL cAliasCab		:= ""
LOCAL cChavLib   	:= ""
LOCAL cEspSol		:= ""
LOCAL cEspExe		:= ""   
LOCAL cTipPe		:= ""
LOCAL dDatImp    	:= ctod('')
LOCAL cArqLog    	:= __PLSFLOGX
LOCAL lValido   	:= .T.   
LOCAL lVldSalvo     := .F.
LOCAL lGerarLog  	:= PLSLGPLS() 
LOCAL lErroCont  	:= .F.
LOCAL aRetAux 		:= {.T.,{},{}}
LOCAL aRetCom 		:= {}
LOCAL aDadLim 		:= {}
LOCAL aAux    		:= {}  
LOCAL aAux2   		:= {}                                                                    
LOCAL aRet			:= {}
LOCAL aMatBD7		:= {}
LOCAL cQuebGlo    	:= {} 
LOCAL aRetGloAu 	:= {}
LOCAL aCodsProc 	:= {}
LOCAL aPartic		:= {}
LOCAL aDadUsr   	:= {}
LOCAL aBD6      	:= {}  
LOCAL aSuperRecno 	:= {}
LOCAL aCriBDX       := {}
LOCAL aDiarGui   	:= {}
LOCAL aDiarPre	 	:= {}
LOCAL aFaces	 	:= {}
LOCAL aMatCri		:= {}
LOCAL aBDXSeAnGl 	:= {.T.,{}}
LOCAL aQtdBrow	 	:= {}
LOCAL aRetFx        := {} 
LOCAL aBd7 			:= {}
LOCAL cGuiJur		:= ""
LOCAL nj
LOCAL njy
LOCAL njx     
LOCAL nPos
LOCAL aItGeralPac :={}          
LOCAL cCTPRDIA    := GetNewPar("MV_CTPRDIA","4")
/*VARIAVEIS DE FIELDPOS*/
LOCAL lBD6_QTDDEN := BD6->(FieldPos("BD6_QTDDEN")) > 0 //BD6
LOCAL lBD6_NRAOPE := BD6->(FieldPos("BD6_NRAOPE")) > 0
LOCAL lBD6_NRAEMP := BD6->(FieldPos("BD6_NRAEMP")) > 0
LOCAL lBD6_PERDES := BD6->(FieldPos("BD6_PERDES")) > 0
LOCAL lBD6_FADENT := BD6->(FieldPos("BD6_FADENT")) > 0
LOCAL lBD6_DENREG := BD6->(FieldPos("BD6_DENREG")) > 0
LOCAL lBD6_RDAEDI := BD6->(FieldPos("BD6_RDAEDI")) > 0
LOCAL lBD7_ESPSOL := BD7->(FieldPos("BD7_ESPSOL")) > 0 //BD7
LOCAL lBD7_ESPEXE := BD7->(FieldPos("BD7_ESPEXE")) > 0
LOCAL lBDX_QTDPRO := BDX->(FieldPos("BDX_QTDPRO")) > 0 //BDX
LOCAL lBDX_DATPRO := BDX->(FieldPos("BDX_DATPRO")) > 0
DEFAULT lMsgProc 	:= .F.                  
DEFAULT lSolicit 	:= .F.
DEFAULT cChaveLib	:= ""
DEFAULT lNegProPac	:=.F.                                  
DEFAULT lGetCri		:= .F.
DEFAULT cTipGuia		:=""
DEFAULT lRecGlo		:= .F.
If lGerarLOG
   nHorGer := Seconds()
   PlsLogFil("",cArqLog)
   PlsLogFil(STR0027+" ["+cChaveGui+"] "+"Alias"+" ["+cAliasPri+"] "+"LocalExec"+" ["+cLocalExec+"]",cArqLog) //"Log Mudanca de Fase - Chave da Nota"
   PlsLogFil("",cArqLog)
Endif   

If lGerarLOG
   nHorIni := Seconds()
Endif

If cTipoGuia $ "03,05,06" .And. &(BCL->BCL_ALIAS+"->(FieldPos('"+BCL->BCL_ALIAS+"_GRPINT'))") > 0 .and. &(BCL->BCL_ALIAS+"->(FieldPos('"+BCL->BCL_ALIAS+"_TIPINT'))") > 0
   cGrpInt := &(cAlias+"->"+cAlias+"_GRPINT")+  &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_TIPINT")
Endif                         

If lGerarLog
   PlsLogFil(Space(03)+"-> "+STR0028+" 0,2           -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"analise erro controlado"###"Segundo(s)"
   nHorIni := Seconds()
Endif
             
cOriMov := &(cAlias+"->"+cAlias+"_ORIMOV")

// Guia Juridica.
If &(cAlias+"->(FieldPos('"+cAlias+"_GUIJUR'))") > 0
	cGuiJur := &(cAlias+"->"+cAlias+"_GUIJUR")      
	If cGuiJur == "1"
		// Se a critica estiver desabilitada, despresa o conteudo da guia juridica e realiza as criticas.
		If !PLSPOSGLO(PLSINTPAD(),__aCdCri09Z[1],__aCdCri09Z[2],"1")
			cGuiJur := ""
		Endif
	Endif			
Endif                                               
                      
If &(BCL->BCL_ALIAS+"->(FieldPos('"+BCL->BCL_ALIAS+"_SEQIMP'))") > 0
	BRJ->(DbSetOrder(1))
	If BRJ->(MsSeek(xFilial("BRJ")+&(cAlias+"->"+cAlias+"_SEQIMP")))
		dDatImp := BRJ->BRJ_DATA
	Endif
Endif

If lGerarLog
   PlsLogFil(Space(03)+"-> "+STR0028+" 0,6           -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"analise erro controlado"###"Segundo(s)"
   nHorIni := Seconds()
Endif

aSuperRecno := {cAlias,&(cAlias)->(Recno()),{},{}}

If lGerarLog
   PlsLogFil(Space(03)+"-> "+STR0028+" 0,8           -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"analise erro controlado"###"Segundo(s)"
   nHorIni := Seconds()
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posicione no primeiro item                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lGerarLog
   PlsLogFil(Space(03)+"-> "+STR0028+" 1             -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"analise erro controlado"###"Segundo(s)"
   nHorIni := Seconds()
Endif

If BD6->(IndexOrd()) <> 1
	BD6->(DbSetOrder(1))
EndIf
If BD6->(MsSeek(xFilial("BD6")+cChaveGui))
	nRegBD6 := BD6->(Recno())
Else
	nRegBD6 := 1
	BD6->(DbGoTo(nRegBD6))
EndIf

If lGerarLog
   PlsLogFil(Space(03)+"-> "+STR0028+" 2             -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"analise erro controlado"###"Segundo(s)"
   nHorIni := Seconds()
Endif  

If 	BR8->(IndexOrd()) <> 1
	BR8->(DbSetOrder(1))
EndIf  
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Estou na guia de internacao												 Ё      
//| Busco as diarias pre-autorizadas										 |
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cTipoGuia $ "03#05" 

	//posiciono na guia de solicitacao
	If &(cAlias+"->(FieldPos('"+cAlias+"_GUIINT'))") > 0 .and. !Empty(&(cAlias+"->"+cAlias+"_GUIINT"))
		nRecBE4 := &(cAlias+"->(Recno())")
		nOrdBE4 := &(cAlias+"->(IndexOrd())")     
		cGuiSol := &(cAlias+"->"+cAlias+"_GUIINT")  
		&(cAlias+"->(DbSetOrder("+alltrim(str(1))+"))")
		&(cAlias+"->(MsSeek('"+xFilial(cAlias)+cGuiSol+"'))")		
		cChavInt := &(cAlias+"->"+cAlias+"_CODOPE")+&(cAlias+"->"+cAlias+"_ANOINT")+&(cAlias+"->"+cAlias+"_MESINT")+&(cAlias+"->"+cAlias+"_NUMINT")                                           
		&(cAlias+"->(DbGoto("+alltrim(str(nRecBE4))+"))")
		&(cAlias+"->(DbSetOrder("+alltrim(str(nOrdBE4))+"))")
	Else
		cChavInt := &(cAlias+"->"+cAlias+"_CODOPE")+&(cAlias+"->"+cAlias+"_ANOINT")+&(cAlias+"->"+cAlias+"_MESINT")+&(cAlias+"->"+cAlias+"_NUMINT")
	Endif
	BEJ->(DbSetOrder(1))
	If BEJ->(MsSeek(xFilial("BEJ")+cChavInt))

		While !BEJ->( Eof() ) .And. BEJ->(BEJ_FILIAL+BEJ_CODOPE+BEJ_ANOINT+BEJ_MESINT+BEJ_NUMINT) == xFilial("BEJ")+cChavInt
		      
	      BR8->(MsSeek(xFilial("BR8")+BEJ->BEJ_CODPAD + BEJ->BEJ_CODPRO))
	      If BR8->BR8_TPPROC $ cCTPRDIA
			    If ( nI := aScan(aDiarPre,{|x| x[1] + x[2] == BEJ->BEJ_CODPAD + BEJ->BEJ_CODPRO}) ) == 0
			      		aadd(aDiarPre,{ BEJ->BEJ_CODPAD , BEJ->BEJ_CODPRO , BEJ->BEJ_QTDPRO ,  { BEJ->(Recno()) } , BEJ->BEJ_SEQUEN } )
			    Else
			      		aDiarPre[nI][3] += BEJ->BEJ_QTDPRO
			      		aadd(aDiarPre[nI][4],BEJ->(Recno()))
			    Endif
		  Endif
		  BEJ->(DbSkip())
		EndDo
	EndIf 
	BQV->(DbSetOrder(1))
	If BQV->(MsSeek(xFilial("BQV")+cChavInt))
		
		While !BQV->(Eof()) .and. BQV->(BQV_FILIAL+BQV_CODOPE+BQV_ANOINT+BQV_MESINT+BQV_NUMINT) == xFilial("BQV")+cChavInt

	      BR8->(MsSeek(xFilial("BR8")+BQV->BQV_CODPAD + BQV->BQV_CODPRO))
	      If BR8->BR8_TPPROC $ cCTPRDIA
			    If ( nI := aScan(aDiarPre,{|x| x[1] + x[2] == BQV->BQV_CODPAD + BQV->BQV_CODPRO}) ) == 0
			      		aadd(aDiarPre,{ BQV->BQV_CODPAD , BQV->BQV_CODPRO , BQV->BQV_QTDPRO ,  { BQV->(Recno()) } , BQV->BQV_SEQUEN } )
			    Else
			      		aDiarPre[nI][3] += BQV->BQV_QTDPRO
			      		aadd(aDiarPre[nI][4],BQV->(Recno()))
			    Endif
		  Endif	
		  BQV->(DbSkip())
		Enddo
	Endif 
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//| Abatendo as diarias que ja estao em guias de resumo                      |
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	
	cAliasTrb	:= GetNextAlias()
	
   	BeginSql Alias cAliasTrb    
		SELECT BD6.R_E_C_N_O_ FROM %table:BE4% BE4, %table:BD6% BD6
		WHERE BE4_FILIAL = %exp:xFilial("BE4")% 
		AND BE4_GUIINT 	= %exp:BE4->BE4_GUIINT%
		AND BD6_FILIAL 	= %exp:xFilial("BD6")%
		AND BE4_CODOPE 	= BD6_CODOPE
		AND BE4_CODLDP 	= BD6_CODLDP
		AND BE4_CODPEG 	= BD6_CODPEG
		AND BE4_NUMERO 	= BD6_NUMERO
		AND BE4_CODRDA 	= BD6_CODRDA
		AND BD6_FASE 	= %exp:"3"%
		AND BE4.%NotDel%
		AND BD6.%NotDel%
	Endsql	
	
	While !(cAliasTrb)->(Eof())
	   	BD6->(DbGoto((cAliasTrb)->R_E_C_N_O_))
		For ni:=1 to Len(aDiarPre)
			BR8->(MsSeek(xFilial("BR8")+aDiarPre[ni,1]+aDiarPre[ni,2]))
			If BR8->BR8_TPPROC $ cCTPRDIA
				If ( nx := aScan(aDiarPre,{|x| x[1] + x[2] == BD6->BD6_CODPAD + BD6->BD6_CODPRO}) ) > 0
   		 			aDiarPre[nI][3] -= BD6->BD6_QTDPRO
   		 		Endif
			Endif       
		Next ni	
		(cAliasTrb)->(DbSkip())
	Enddo	
	(cAliasTrb)->(DbCloseArea())
	BD6->(DbGoTo(nRegBD6))
	
Endif

If BD7->(IndexOrd()) <> 1
	BD7->(DbSetOrder(1))
EndIf

While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == xFilial("BD6")+cChaveGui

	AaDd(aBD6,{BD6->(Recno()),BD6->BD6_SEQUEN,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_QTDPRO,BD6->BD6_HORPRO,Iif (lBD6_FADENT,BD6->BD6_FADENT,""),Iif(lBD6_DENREG,BD6->BD6_DENREG,""),{}})
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Estou na guia de internacao, Busco as diarias que estЦo na guia		     |
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If cTipoGuia $ "03#05"

		BR8->(MsSeek(xFilial("BR8")+BD6->BD6_CODPAD+BD6->BD6_CODPRO))
		If BR8->BR8_TPPROC $ cCTPRDIA
			If ( nI := aScan(aDiarGui,{|x| x[1] + x[2] == BD6->BD6_CODPAD + BD6->BD6_CODPRO}) ) == 0
				aadd(aDiarGui,{ BD6->BD6_CODPAD , BD6->BD6_CODPRO , BD6->BD6_QTDPRO ,{ BD6->(Recno()) } , BD6->BD6_SEQUEN  } )
			Else
				aDiarGui[nI][3] += BD6->BD6_QTDPRO
				aadd(aDiarGui[nI][4],BD6->(Recno()))
			Endif
		Endif
	Endif
	AaDd(aSuperRecno[3],BD6->(Recno()))

	If BD7->(DbSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))

		aBD7 := {}
		While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

			AaDd(aSuperRecno[4],BD7->(Recno()))
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			//Ё Monta participacao para controle do saldo
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			AaDd(aPartic, {	BD7->BD7_CODTPA, BD7->BD7_SEQUEN, BD7->(BD7_CODPAD+BD7_CODPRO), BD6->BD6_VLRAPR,"","","",BD7->(Recno()) } ) 
			
			If Empty(cTipPe)
	  			nRecBAU := BAU->(Recno())
	  			nOrdBAU := BAU->(IndexOrd())
	   
	   			BAU->(DbSetOrder(1))
	   			BAU->(MsSeek(xFilial("BAU")+BD7->BD7_CODRDA))
	   			cTipPe := BAU->BAU_TIPPE 
	                
	   			BAU->(DbGoTo(nRecBAU))
	        	BAU->(DbSetOrder(nOrdBAU))
    		Endif
                   
			If lBD7_ESPEXE
																				
				aadd(aBd7,{	BD7->BD7_CODUNM})									//eu pego a especialidade do BD7_CODESP pois nem sempre no xml vem a especialidade do executante dai la no xaut ele so tava tratando o contratado		   	   															//[1] - UNIDADE         
				aadd(aBd7[Len(aBd7)],{BD7->BD7_CODRDA,Iif(Empty(BD7->BD7_CODESP),BD6->BD6_CODESP,BD7->BD7_CODESP),Iif(Empty(BD7->BD7_CODLOC),BD6->BD6_CODLOC,BD7->BD7_CODLOC)  ,cTipPe  ,	'C'}) 	   //[4] - CONTRATADO e ESPECIALIDADE e LOCAL e TIPO F/J
				aadd(aBd7[Len(aBd7)],{BD7->BD7_CDPFPR,Iif(Empty(BD7->BD7_ESPEXE),BD7->BD7_CODESP,BD7->BD7_ESPEXE),''			   											  ,'F'	   ,	'E'})	//[2] - EXECUTANTE e ESPECIALIDADE E LOCAL (ainda nao existe local do executante, na tiss 3.0 vai ter) e TIPO F/J
				aadd(aBd7[Len(aBd7)],{BD6->BD6_CDPFSO,Iif(Empty(BD7->BD7_ESPSOL),BD7->BD7_CODESP,BD7->BD7_ESPSOL),''			   											  ,'F'	   ,	'S'})	//[3] - SOLICITANTE e ESPECIALIDADE E LOCAL (ainda nao existe local do solicitante, na tiss 3.0 vai ter) e TIPO F/J
			Endif
			BD7->(DbSkip())
		EndDo                            
		aBD6[Len(aBD6),9] := aClone(aBD7)
	EndIf
	BD6->(DbSkip())

Enddo

If lGerarLog
   PlsLogFil(Space(03)+"-> "+STR0028+" 3             -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"analise erro controlado"###"Segundo(s)"
   nHorIni := Seconds()
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Executa rotina de analise geral das guias...                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If FindFunction("PLSAnaCM") .and. GetNewPar("MV_PLSINTE","0") == "1"

   If Len(aSuperRecno[3]) == 0
      PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec)
      aadd(aRetCom,{{__aCdCri032[1],STR0029,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,"","","",""}}) //"Nao existem eventos (BD6) para esta guia"
      lValido := .F.
   Endif

   If Len(aSuperRecno[4]) == 0
      PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec)
      aadd(aRetCom,{{__aCdCri032[1],STR0030,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,"","","",""}}) //"Nao existem subitens (BD7) para esta guia"
      lValido := .F.
   Endif

   PLSAnaCM(aSuperRecno,.F.,.F.,Subs(cChaveGui,1,Len(cChaveGui)-1),cOriMov,aRetCom)
   
   If Len(aRetCom) > 0
      lErroCont := .T.    
      lValido   := .F.
   Endif   
Endif   

If &(BCL->BCL_ALIAS+"->(FieldPos('"+BCL->BCL_ALIAS+"_ATERNA'))") > 0
   cAteRNA := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_ATERNA")
Endif

BD6->(DbGoTo(nRegBD6))
BD6->(DbSetOrder(1))

If Len(aDadUsr) == 0 .Or. ( Len(aDadUsr) >= 0 .And. aDadUsr[2] <> &(BCL->BCL_ALIAS+"->("+BCL->BCL_ALIAS+"_OPEUSR+"+BCL->BCL_ALIAS+"_CODEMP+"+BCL->BCL_ALIAS+"_MATRIC+"+BCL->BCL_ALIAS+"_TIPREG"+BCL->BCL_ALIAS+"_DIGITO)") )

   aRetAux := PLSDADUSR(&(BCL->BCL_ALIAS+"->("+BCL->BCL_ALIAS+"_OPEUSR+"+BCL->BCL_ALIAS+"_CODEMP+"+BCL->BCL_ALIAS+"_MATRIC+"+BCL->BCL_ALIAS+"_TIPREG"+BCL->BCL_ALIAS+"_DIGITO)"),"1",.F.,&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO"),BD6->BD6_CODPAD,BD6->BD6_CODPRO,nil,aBD6)
      
   If lValido
      lValido := aRetAux[1]
   Endif   
   
   If ! aRetAux[1]
      aadd(aRetCom,aRetAux[2])
      cNivel := "USR"
   Endif
   
   aDadUsr := PLSGETUSR()                   

Endif   
   
If lGerarLog
   PlsLogFil(Space(03)+"-> "+STR0031+"            -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Validacao dados do usuario"###"Segundo(s)"
   nHorIni := Seconds()
Endif

If ! lAutori
   If lValido
      aRetAux := PLSVLDFIN(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),dDataPro,BD6->BD6_CODPAD,BD6->BD6_CODPRO,cLocalExec,aDadUsr,aBD6)

      lValido := aRetAux[1]

      If ! aRetAux[1]
         cNivel := "USR"
         aadd(aRetCom,aRetAux[2])
      Endif
   Endif   

   If lGerarLog
      PlsLogFil(Space(03)+"-> "+STR0032+"            -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Validacao parte financeira"###"Segundo(s)"
      nHorIni := Seconds()
   Endif

   If lValido                                     
      aRetAux := PLSVLDCON(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),dDataPro,;
      					   BD6->BD6_CODPAD,BD6->BD6_CODPRO,cLocalExec,BD6->BD6_DTDIGI,aBD6,;
      					   BD6->BD6_CODRDA,dDatImp)
      					   
      lValido := aRetAux[1]      					   

      If ! aRetAux[1]
         cNivel := "USR"
         aadd(aRetCom,aRetAux[2])
      Endif

      If lGerarLog
         PlsLogFil(Space(03)+"-> "+STR0033+"            -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Validacao parte contratual"###"Segundo(s)"
         nHorIni := Seconds()
      Endif

   Endif    
Endif   

lVldSalvo := lValido
BD6->(DbGoTo(nRegBD6))
If BD6->(IndexOrd()) <> 1
	BD6->(DbSetOrder(1))
EndIf
aRetAux := PLSDADRDA(BD6->BD6_OPEUSR,&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CODRDA"),"1",;
                     &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO"),&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CODLOC"),;
                     &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CODESP"),BD6->BD6_CODPAD,BD6->BD6_CODPRO,aBD6)

If lGerarLog
   PlsLogFil(Space(03)+"-> "+STR0034+"        -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Validacao RDA parte contratual"###"Segundo(s)"
   nHorIni := Seconds()
Endif

lValido := aRetAux[1]

If ! lValido
   cNivel := "RDA"
   aadd(aRetCom,aRetAux[2])
   aDadRda := {}
Else
   aDadRda := PLSGETRDA()   
   lValido := lVldSalvo
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Valida a parte contratual...                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lValido .And. ! lAutori .And. cNivel <> "USR"
   BD6->(DbGoTo(nRegBD6))
   If BD6->(IndexOrd()) <> 1
	   BD6->(DbSetOrder(1))
   EndIF
   aRetAux := PLSVLDCON(aDadUsr[2],&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO"),BD6->BD6_CODPAD,BD6->BD6_CODPRO,"2",BD6->BD6_DTDIGI,aBD6,BD6->BD6_CODRDA,dDatImp)

   If ! aRetAux[1]
      aadd(aRetCom,aRetAux[2])
      cNivel := "CON"
   Endif

   If lGerarLog
      PlsLogFil(Space(03)+"-> "+STR0033+"            -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Validacao parte contratual"###"Segundo(s)"
      nHorIni := Seconds()
   Endif
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Valida a parte de cobertura e carencia...                                
//Ё Nao estava checando a regra de cadastro de procedimentos ao mesmo tempo na mud de fase
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If ! lErroCont .And. ! lAutori .And. Len(aDadUsr) > 0 .And. Len(aDadRDA) > 0 .Or. lGetCri

	If !lAutori
	
		If !(cTipoGuia $ "03|05|06")
			
			If &(BCL->BCL_ALIAS+"->(FieldPos('"+BCL->BCL_ALIAS+"_REGATE'))") > 0 .and. ;
				&(BCL->BCL_ALIAS+"->(FieldPos('"+BCL->BCL_ALIAS+"_GUIINT'))") > 0 .and. ;
				&(BCL->BCL_ALIAS+"->(FieldPos('"+BCL->BCL_ALIAS+"_REGFOR'))") > 0
				
				_uVar := PLSUSRINTE(aDadUsr[2],&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO"),&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_HORPRO"),.T.,.F.,BCL->BCL_ALIAS)
				
				aArea := GetArea()
				DbSelectArea(BCL->BCL_ALIAS)
				RecLock(BCL->BCL_ALIAS,.F.)
				
				If ValType(_uVar) == "A"
					If Len(_uVar) > 0
						&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_REGATE") := iif(_uVar[1],"1","2")
						If &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_REGATE") == "1"
							If Empty(&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_GUIINT")) .or. &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_TIPGUI") <> '06'
								&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_GUIINT") := _uVar[2]+_uVar[3]+_uVar[4]+_uVar[5]
							Endif
						Endif
					Else
						&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_REGATE") := "2"
					Endif
					// ele so vai entrar neste else quando o cliente tiver o pto de entrada "PLSUSRIN"
				Else
					&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_REGATE") := iif(_uVar,"1","2")
					If &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_REGATE") == "1"
						If Empty(&(cAlias+"->"+cAlias+"_GUIINT")) 
							&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_GUIINT") := "N/A"
						Endif
					Endif
				Endif
				
				MsUnlock()
				RestArea(aArea)
			Endif
			
			
			cRegAte := If(PLSUSRINTE(aDadUsr[2],&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO"),&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_HORPRO"),.F.,.T.,BCL->BCL_ALIAS),"1","2")
			
		Else
			cRegAte := "1" //Estou em regime de internacao
		Endif
			
		If cTipoGuia $ "03|05|06"
			cPadInt := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_PADINT")
			cPadCon := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_PADCON")
			cRegInt := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_REGINT")
		Else
			cRegInt := ""
			
			If &(BCL->BCL_ALIAS+"->(FieldPos('"+BCL->BCL_ALIAS+"_PADINT'))") > 0
             	cPadInt := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_PADINT")
             Endif
             If &(BCL->BCL_ALIAS+"->(FieldPos('"+BCL->BCL_ALIAS+"_PADCON'))") > 0
             	cPadCon := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_PADCON")
             Endif
             
		Endif
		
		If BCL->( FieldPos( BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_TIPATE" ) ) > 0
			cTipAte := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_TIPATE")
		EndIf
		
		If BCL->( FieldPos( BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_TIPPAC" ) ) > 0
			cFinAte := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_TIPPAC")
		EndIf
		
		If lGerarLog
			PlsLogFil(Space(03)+"-> "+STR0035+"  -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Busca reg. de acomod. e padrao conf."###"Segundo(s)"
			nHorIni := Seconds()
		Endif
		
		For nFor := 1 To Len(aBD6)
			
			aadd(aQtdBrow,{	aBD6[nFor][3],;
							aBD6[nFor][4],;
							aBD6[nFor][5],;
							dDataPro,;
							aBD6[nFor][6],;
							aBD6[nFor][8],;
							aBD6[nFor][7],;
							aBD6[nFor][2]})

		Next       
		
		lFldBLCLib := &(BCL->BCL_ALIAS+"->(FieldPos('"+BCL->BCL_ALIAS+"_LIBERA'))") > 0
		For nFor := 1 To Len(aBD6)
			
			BD6->(DbGoTo(aBD6[nFor,1]))
			If BD6->BD6_GUIACO == "1" .And. BD6->BD6_PAGATO <> "1"
				//
			Else
		
			//BR8->(DbSetOrder(1))
			//BR8->(MsSeek(xFilial("BR8")+BD6->BD6_CODPAD+BD6->BD6_CODPRO))
			
			If lBD6_RDAEDI
				cRdaEDI := BD6->BD6_RDAEDI
			Else
				cRdaEDI := ""
			Endif
			
			If lFldBLCLib .and. &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_LIBERA") == '1'
				cChavLib := BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
			Endif
			
			If lBD6_FADENT .and. lBD6_DENREG
				cFaces	:= BD6->BD6_FADENT
				cDente	:= BD6->BD6_DENREG
			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			//Ё retorna as criticas da guia no momento da autorizacao
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			cAliasCab := iIf(cTipoGuia $ '01|02','BEA', "")
			
			if !empty(cAliasCab)
				if BD6->BD6_QTDAPR>0
					nQtdPro := Iif(BD6->BD6_QTDPRO>BD6->BD6_QTDAPR,BD6->BD6_QTDAPR,BD6->BD6_QTDPRO)
				else
					nQtdPro := BD6->BD6_QTDPRO
				endIf      
				aMatCri := PLSGETCRI(cAliasCab,BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO),BD6->BD6_SEQUEN,BD6->BD6_CODPAD,BD6->BD6_CODPRO,nQtdPro)
			endIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			//Ё validacao
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			If !lAutori				

				aItensPac := PlRetPac(PLSINTPAD(), BD6->BD6_CODRDA,BD6->BD6_CODPAD,BD6->BD6_CODPRO ,nil,	If(!Empty(BD6->BD6_DATPRO),BD6->BD6_DATPRO,&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO")))
				nPos:=0
				If Len(aItensPac) > 0// х UM PACOTE ADICIONO NO ARRAY PARA FUTURAS CONSULTAS SE HA PROCEDIMENTOS NO PACOTE
					For njx:=1  to Len(aItensPac)
				 		Aadd(aItGeralPac,aItensPac[njx,2])	
				 		nPos:=Ascan(aQtdBrow,{|x| x[2] == aItensPac[njx,2]})
						If nPos > 0 .and.  aQtdBrow[nPos,8] < BD6->BD6_SEQUEN
							lNegProPac:=.T.      
						Endif 
					Next
				Else // ele e um procedimento e preciso ver se ele ta dentro do pacote
					If Ascan( aItGeralPac ,BD6->BD6_CODPRO) > 0 
						lNegProPac:=.T.
					Endif
				Endif                                                   
				                                                 
				//daher - neste array devem estar todos os bd7 de um procedimento 
				//isso porque lА no plsxaut eu vou tratar a regra de Executante e do Solicitante com base nestes caras - se eles forem uma rda
				//pois la no padrao tiss esta definido que a unica especialidade enviada eh do profissional executante e do profissional solicitante				
				If lBD7_ESPSOL .and. lBD7_ESPEXE
					aBD7 := aBD6[nFor,9]
				Endif
				//se a na guia esta informada que eu nao devo considera-la para regra de quantidade/periodicidade eu nao vou fazer a checagem
				//quando eu estiver nela, pois se eu considera-la o sistema vai fazer x+1 dai vai dar a critica 
				If BD6->BD6_CONMUS == '0'
					aVldGen:= {.F.,.F.,.T.,.T.,.T.,.T.,.T.,.T.,.T.,.T.,.T.}
				Else
					aVldGen:= {.T.,.T.,.T.,.T.,.T.,.T.,.T.,.T.,.T.,.T.,.T.}
				Endif
				
				aRetAux := PLSAUTP(	If(!Empty(BD6->BD6_DATPRO),BD6->BD6_DATPRO,&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO")),;
									If(!Empty(BD6->BD6_HORPRO),BD6->BD6_HORPRO,&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_HORPRO")),;
									BD6->BD6_CODPAD,;
									BD6->BD6_CODPRO,;
									Iif(lBD6_QTDDEN .and. BD6->BD6_QTDDEN>0,BD6->BD6_QTDPRO/BD6->BD6_QTDDEN,BD6->BD6_QTDPRO),;
									aDadUsr,;
									BD6->(Recno()),;
									aDadRDA,;
									"1",;
									.T.,;
									&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CID"),;
									.T.,;
									"2",;
									.T.,;
									&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_OPESOL"),;
									&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CDPFSO"),;
									BD6->BD6_ANOPAG,;
									BD6->BD6_MESPAG,;
									cPadInt,;
									cPadCon,;
									cRegAte,;
									nil,;
									BD6->BD6_CDPFRE,;
									BD6->BD6_PROREL,;
									BD6->BD6_PRPRRL,;
									BD6->BD6_OPEEXE,;
									nil,;
									cAteRNA,;
									If(lBD6_NRAOPE,BD6->BD6_NRAOPE,""),;
									If(lBD6_NRAEMP,BD6->BD6_NRAEMP,""),;
									BD6->BD6_SEQUEN,;
									BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN),;
									nil,;
									"1",;
									cFaces,;
									.T.,;
									&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_SENHA"),;
									nil,;
									cGrpInt,;
									nil,;
									cRdaEDI,;
									cChavLib,;
									NIL,;
									aDiarGui,;
									aDiarPre,;
									cDente,;
									NIL,;
									NIL,;
									NIL,;
									NIL,;
									Iif(!lAutori,'E','S'),;//cTipoProc
									NIL,;
									aQtdBrow,;
									aVldGen,;
									NIL,;
									BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN),;
									nil,;
									nil,;
									nil,;
									nil,;
									cRegInt,;
									cTipAte,;
									lNegProPac,;
									nil,;
									cFinAte,;
									NIL,;
									NIL,;
									cGuiJur,;
									aBd7,;
									cEspSol,;
									cEspExe,;
									&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO"),;
									NIL,;
									cTipGuia)                       

			Else
				aRetAux := {.T.,"",cAliasCab,BD6->(BD6_CODPAD+BD6_CODPRO)}
			EndIf
			
			If lValido
				lValido := aRetAux[1]
			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			//Ё Inclui criticas do momento da autorizacao que nao foram retornadas nesta validacao
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			If Len(aMatCri) > 0
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				//Ё Se autorizado mais tem critica do atendimento nega para ir para conferencia
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				If Valtype(aRetAux[2])!='A'
					lValido		:= .F.
					aRetAux[1] 	:= lValido
					aRetAux[2] 	:= aClone(aMatCri)
				Else
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
					//Ё Retorno do plsautp
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
					For nI:=1 To Len(aMatCri)
						cCodCri := aMatCri[nI,1]
						If Empty(cCodCri)
							Loop
						EndIf
						
						nPos := Ascan(aRetAux[2], {|x| x[1] = cCodCri})
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
						//Ё Criticas da autorizacao
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
						If nPos == 0
							For nY:=nI To Len(aMatCri)
								If !Empty(aMatCri[nY,1]) .And. aMatCri[nY,1] <> cCodCri
									Exit
								EndIf
								AaDd(aRetAux[2],aClone(aMatCri[nY]))
							Next
						EndIf
					Next
				EndIf
				aMatCri := {}
			EndIf
			
			If Len(aRetAux) >= 3 .And. ValType(aRetAux[3]) == "C"
				cNivel  := aRetAux[3]
			Else
				cNivel  := ""
			EndIf
			
			If Len(aRetAux) >= 4
				
				BD6->(RecLock("BD6",.F.))
				
				If aRetAux[1]
					BD6->BD6_NIVAUT := cNivel
					BD6->BD6_NIVCRI := ""
				Else
					BD6->BD6_NIVAUT := ""
					BD6->BD6_NIVCRI := cNivel
				EndIf
				BD6->BD6_CHVNIV := IF(Len(aRetAux)>=4 .And. ValType(aRetAux[4]) == "C",aRetAux[4],"")
				
				BD6->(MsUnLock())
			EndIf
			
			If ! aRetAux[1]
				If Len(aRetAux[2])>0 .and. Valtype(aRetAux[2])=='A'
					aadd(aRetCom,aRetAux[2])
				EndIf
			EndIf
			
			If lGerarLog
				PlsLogFil(Space(03)+"-> "+STR0036+" ["+Subs(BD6->BD6_CODPRO,1,8)+"]  -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Validando cobert. proced."###"Segundo(s)"
				nHorIni := Seconds()
			EndIf
		EndIf		
		Next
	EndIf
EndIf	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Valida a valorizacao caso o parametro do tipo de guia esteja setado...   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ! lErroCont .And. Len(aDadRda) > 0 .And. Len(aDadUsr) > 0 .and. (!lSolicit .or. GetNewPar("MV_PLVALSO","1")=="1")//usuario e rda valido eu valorizo...
   BD6->(DbGoTo(nRegBD6)) 
   If BD6->(IndexOrd()) <> 1
	   BD6->(DbSetOrder(1))
	EndIf
   
   aRetAux := PLSA720EVE(cTipoGuia,cGuiRel,.F.,&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_ANOPAG"),;
                         &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_MESPAG"),BCL->BCL_ALIAS,cChaveGui,;
                         aDadUsr,cLocalExec,aDadRda,nil,nil,nil,lMsgProc,nil,nil,nil,aRetCom,,,,,cChaveLib,,.T.,lRecGlo)
   If lValido
      lValido := aRetAux[1]
   Endif
   
   If !aRetAux[1]
         aadd(aRetCom,aRetAux[2])
         cNivel := "VEV"        
   Endif     
                      
   If Len(aRetAux) >= 3 .and. !aRetAux[3][1]
   		aBDXSeAnGl[1] := aRetAux[3][1]
   		aBDXSeAnGl[2] := aClone(aRetAux[3][2])
   EndIf
   
EndIf   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Valida a rede de atendimento...                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды                                                   
If ! lAutori 
   BD6->(DbGoTo(nRegBD6))
   BD6->(DbSetOrder(1))
   aRetAux := PLSVLDRDA(cLocalExec,"","",aBD6)
   
   If lValido
   		lValido := aRetAux[1]
   EndIf
   
   If ! aRetAux[1]
      aadd(aRetCom,aRetAux[2])
      cNivel := "RD2"
   EndIf

   If lGerarLog
      PlsLogFil(Space(03)+"-> "+STR0037+"                         -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Validacao RDA"###"Segundo(s)"
      nHorIni := Seconds()
   EndIf
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Desconto
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If lBD6_PERDES

    nRecBD6 := BD6->( Recno() )

	For nFor := 1 To Len(aBD6)
	
		BD6->(DbGoTo(aBD6[nFor,1]))
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Desconto do procedimento
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд                                                   
		aRetFx	:= RetFxDes(BD6->BD6_OPERDA, BD6->BD6_CODRDA, Nil, BD6->BD6_CODPLA,;
							BD6->BD6_CODPAD, BD6->BD6_CODPRO, BD6->BD6_VLRPAG, Nil,;
							BD6->BD6_CODLOC, DtoS(BD6->BD6_DATPRO))
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Grava o desconto
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд                                                   
		BD6->(RecLock("BD6",.F.))
			BD6->BD6_PERDES := aRetFx[3]
			BD6->BD6_VLRDES := aRetFx[1]
			BD6->BD6_TABDES := aRetFx[2]
		BD6->(MsUnLock())
	Next		
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Volta o Recno
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд                                                   
	BD6->(nRecBD6)
	
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Valida obrigatoriedade de campos da gih...                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды                                                   
If !lAutori .And. cTipoGuia $ "03|05"

   If Empty(BE4->BE4_DATPRO) .Or. Empty(BE4->BE4_HORPRO) .Or. Empty(BE4->BE4_DTALTA) .Or. Empty(BE4->BE4_HRALTA) .Or. Empty(BE4->BE4_TIPALT)
      cNivel := "BE4"
      PLSPOSGLO(PLSINTPAD(),__aCdCri070[1],__aCdCri070[2],cLocalExec)
      AaDd(aRetCom,{{__aCdCri070[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN}})
      lValido := .F.
   EndIf   

   If lGerarLog
      PlsLogFil(Space(03)+"-> "+STR0039+"      -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Validacao campos obrigatorio GIH"###"Segundo(s)"
      nHorIni := Seconds()
   EndIf
   
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Executa ponto de entrada para customizacoes em campo...                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ExistBlock("PLSMUDFS")
   ExecBlock("PLSMUDFS",.F.,.F.,{cTipoGuia,cLocalExec})
Endif

If BR8->(FieldPos("BR8_LIMODO")) > 0 .and. PlsAliasExi("BYT") .and. PlsAliasExi("BYO") .and. lValido

	DbSelectArea("BYO")
	BYO->(DbSetOrder(1))

    If FindFunction("PlsLimOdo")
		aDadLim := PlsLimOdo("2",nil,nil,aBD6,cChaveGui)
	Endif
	
	If Len(aDadLim) > 0
		For nFor := 1 to Len(aDadLim)
			
			For nForL := 1 TO Len(aDadLim[nFor,3])
			
				nValProc += aDadLim[nFor,3,nForL,2]
			
				If BYO->(MsSeek(xFilial("BYO")+aDadLim[nFor,2]))
					nValLim := BYO->BYO_VLRLIM
				Else
					nValLim := 0
				EndIf				
					
				If nValLim > 0 .AND. nValProc > nValLim				   
			   					
					nPosPro := Ascan(aBD6, {|x| x[3]+x[4] = aDadLim[nFor,3,nForL,1]})
				    
				    If PLSPOSGLO(PLSINTPAD(),__aCdCri051[1],__aCdCri051[2],cLocalExec) .And. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri051[1]} )
						aadd(aRetCom,{{__aCdCri051[1],__aCdCri051[2]+"("+STR0110+aDadLim[nFor,2]+")","",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,"",""}}) //"Grupo de Limite de Vlr "
						cNivel := "BYO"
						
						// Alias e caminho da critica.
						PLSCOMPCRI(aRetCom,cNivel)
						
						lValido := .F.
					Endif					
											
				EndIf
			Next
		Next
	EndIf

	nValProc := 0		
EndIf	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ValidaГЦo Parcelamento de Co-Participacao ...                          				   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
If  &(cAlias+"->(FieldPos('"+cAlias+"_PARCOP'))") > 0 .and. ;
	&(cAlias+"->(FieldPos('"+cAlias+"_NPARCE'))") > 0 .and. ;
	&(cAlias+"->"+cAlias+"_PARCOP") == '1' .and. ;
	&(cAlias+"->"+cAlias+"_NPARCE") > 0 
	
	aRetCom := PLSVALPARC(aRetCom,@lValido,cLocalExec)
	
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Glosa manual
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд 
If PLSALIASEXI("B11")                                                      
	B11->( DbSetOrder(1) )
	cChaveBD6 := BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
	If B11->(MsSeek(xFilial("B11")+cChaveBD6))
		While !B11->( Eof() ) .And. B11->(B11_FILIAL+B11_CODOPE+B11_CODLDP+B11_CODPEG+B11_NUMERO) == xFilial("B11")+cChaveBD6	
		
		  	PLSPOSGLO(PLSINTPAD(),AllTrim(B11->B11_CODGLO),AllTrim(B11->B11_DESGLO),cLocalExec)
   			aAdd(aRetCom,{{AllTrim(B11->B11_CODGLO),AllTrim(B11->B11_DESGLO),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,B11->B11_SEQUEN,AllTrim(B11->B11_CODTPA),B11->B11_QTDGLO,B11->B11_VLRGLO,"2"}})
   			
	   	B11->( DbSkip() )
	   	EndDo
	lValido := .F.                    
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta o acriticas de acordo com a estrutura pre-definida...              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ! lValido .And. Len(aRetCom) > 0
	aAux := {}
	For nInd := 1 To Len(aRetCom)
		aAux2 := aClone(aRetCom[nInd])
		
		__cCodPro := aAux2[1][6]+aAux2[1][7]
		For nAux := 1 To Len(aAux2)
			cCodVet := aAux2[nAux,1]
			cDesVet := aAux2[nAux,2]
			cValVet := aAux2[nAux,3]
			If ! Empty(cCodVet)
				cNivcRI := aAux2[nAux,4]
				cTipo   := aAux2[nAux,5]
			Else
				cTipo   := ""
				cNivcRI := ""
			Endif
			
			If Len(aAux2[nAux]) >= 8 //cSequen novo item criado nas criticas padroes
				cSequen := aAux2[nAux,8]
			Else
				cSequen := ""
			Endif
			
			If Len(aAux2[nAux]) >= 9//CСdigo PF. Novo item.
				cGrauPa := aAux2[nAux,9]
			Else
				cGrauPa := ""
			EndIf
			
			If Len(aAux2[nAux]) >= 10//Quantidade apresentada para glosa.
				nQtdApr := aAux2[nAux,10]
			Else
				nQtdApr := 0
			EndIf
			
			If Len(aAux2[nAux]) >= 11//Valor Apresentado para glosa.
				nVlrApr := aAux2[nAux,11]
			Else
				nVlrApr := 0
			EndIf
			
			If Len(aAux2[nAux]) >= 12//Tipo da Glosa 1-Eletronica 2-Manual
				cTipGlo := aAux2[nAux,12]
			EndIf
			                         
			If Len(aAux2[nAux]) >= 6
				If Ascan(aCodsProc,{|x| x = aAux2[nAux,6]+aAux2[nAux,7]}) == 0
					aadd(aCodsProc,aAux2[nAux,6]+aAux2[nAux,7])
				Endif
				aadd(aAux,{cCodVet,cDesVet,cValVet,cNivcRI,cTipo,aAux2[nAux,6],aAux2[nAux,7],cSequen,cGrauPa,nQtdApr,nVlrApr,cTipGlo})
			Else
				aadd(aAux,{cCodVet,cDesVet,cValVet,cNivcRI,cTipo,'','',cSequen,cGrauPa,nQtdApr,nVlrApr,cTipGlo})
			Endif
		Next
	Next
	aRetAux := {.F.,aClone(aAux)}
	
Else
	If Len(aRetAux) > 0
		aRetAux[1] := lValido
	Else
		aRetAux := {.T.,{}}
		lValido := .T.
	Endif
Endif
             
BDX->(DbSetOrder(3))
If BDX->(DbSeek(xFilial("BDX")+cChaveGui))
   While ! BDX->(Eof()) .And. BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV)==xFilial("BDX")+cChaveGui 
         BDX->(RecLock("BDX",.F.))
         BDX->(DbDelete())
         BDX->(MsUnLock())
   BDX->(DbSkip())
   EndDo
Endif     



If !aBDXSeAnGl[1] // conforme anotaГУes acima caso ele entre aqui И gerado um bdx sem que va para a analise de glosa somente REGISTRA A glosa
   nRecBD6 := BD6->(Recno())
   nOrdBD6 := BD6->(IndexOrd())
   For nInd := 1 To Len(aBDXSeAnGl[2])       
	   
       If !Empty(aBDXSeAnGl[2][nInd][1]) .And. aBDXSeAnGl[2][nInd][1] <> cCodGlo
       		cCodGlo := aBDXSeAnGl[2][nInd][1]
       Endif
       cCodPad := aBDXSeAnGl[2][nInd][6]
       cCodPro := aBDXSeAnGl[2][nInd][7]             
             
       If Len(aBDXSeAnGl[2][nInd]) >= 8
          cSequen := aBDXSeAnGl[2][nInd][8]             
       Else
          cSequen := ""
       Endif              
       
       If Len(aBDXSeAnGl[2][nInd]) >= 9
          cDesPro := aBDXSeAnGl[2][nInd][9]             
       Else
          cDesPro := BR8->(Posicione("BR8",1,xFilial("BR8")+cCodPad+cCodPro,"BR8_DESCRI"))
       Endif   

       BDX->(RecLock("BDX",.T.))
       BDX->BDX_FILIAL := xFilial("BDX")
       BDX->BDX_IMGSTA := "BR_VERMELHO"
       BDX->BDX_CODOPE := &(cAlias+"->"+cAlias+"_CODOPE")
       BDX->BDX_CODLDP := &(cAlias+"->"+cAlias+"_CODLDP")
       BDX->BDX_CODPEG := &(cAlias+"->"+cAlias+"_CODPEG")
       BDX->BDX_NUMERO := &(cAlias+"->"+cAlias+"_NUMERO")
       BDX->BDX_NIVEL  := If(!Empty(aBDXSeAnGl[2][nInd][1]),'1','')
       BDX->BDX_CODPAD := iF(Empty(cCodPad),BD6->BD6_CODPAD,cCodPad)
       BDX->BDX_CODPRO := If(Empty(cCodPro),BD6->BD6_CODPRO,cCodPro)
       BDX->BDX_DESPRO := If(Empty(cDesPro),BD6->BD6_DESPRO,cDesPro)
       BDX->BDX_SEQUEN := If(empty(cSequen),BD6->BD6_SEQUEN,cSequen)
       BDX->BDX_CODGLO := cCodGlo
       BDX->BDX_GLOSIS := cCodGlo
       BDX->BDX_DESGLO := aBDXSeAnGl[2][nInd][2]
       BDX->BDX_INFGLO := aBDXSeAnGl[2][nInd][3]
       BDX->BDX_TIPGLO := '2'
       
       BDX->BDX_TIPREG := '3' // ESSE TIPO 3 TEM QUE SER ASSIM POIS SE TRATA DE CRITICA AUTOMATICA OU SEJA NAO PRECISA PASSAR PELO ANALISTA DE CONTAS DE CASO ALTERAR PARA 1 OU 2 ESSAS CRITICAS IRA APARECER PARA O ANALISTA 
       
       BDX->BDX_ACAO   := ''
       BDX->BDX_ORIMOV := cOriMov
       BD6->(DbSetOrder(1))
       If BD6->(MsSeek(xFilial('BD6')+cChaveGui+cSequen))       
	       BDX->BDX_PERGLO := Round((BD6->BD6_VLRPAG*100)/BD6->BD6_VLRMAN,2)
	       BDX->BDX_VLRGLO := BD6->BD6_VLRGLO 
	       BDX->BDX_RESPAL := ""
	       BDX->BDX_VLRPAG := BD6->BD6_VLRPAG
	       BDX->BDX_VLRMAN := BD6->BD6_VLRMAN
	       BDX->BDX_VLRBPR := BD6->BD6_VLRBPR
		   If lBDX_QTDPRO
				BDX->BDX_QTDPRO := BD6->BD6_QTDPRO
		   EndIf
		   If lBDX_DATPRO
				BDX->BDX_DATPRO := BD6->BD6_DATPRO
		   EndIf
		   		
		   nVlrApr := BD6->BD6_VLRAPR         
	       If nVlrApr == 0
				nVlrApr :=  PlsVlTxAP(1)
	       EndIf	 
	       BDX->BDX_VLRAPR := nVlrApr
       Endif

		If GetNewPar("MV_PLSREGL",.F.)      
	       If !EMPTY(BDX->BDX_NIVEL)
	       	BDX->BDX_VLRAP2 := BDX->BDX_VLRGLO
	       	BDX->BDX_PERGL2 := BDX->BDX_VLRGLO
	       	BDX->BDX_VLRGL2 := BDX->BDX_VLRGLO
	       EndIf
       EndIf
       BDX->(MsUnLock())
    Next
Endif                           
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё erro de critica integridade atualiza campo de erro integridade e gravar bdx p relatorio consistencia...
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд 
     
If ! aRetAux[1] .And. Len(aRetAux) >= 2 .And. Ascan(aRetAux[2],{ |x| x[1] == __aCdCri032[1]}) > 0 .And. &(cAlias+"->(FieldPos('"+cAlias+"_ERRO'"+"))") > 0

   &(cAlias)->(RecLock(cAlias,.F.))
   &(cAlias+"->"+cAlias+"_ERRO") := "1"
   &(cAlias)->(MsUnLock())          

   aCriBDX := aClone(aRetAux[2])
   For nInd := 1 To Len(aCriBDX)
       cCodGlo := aCriBDX[nInd,1]
       cCodPad := aCriBDX[nInd,6]
       cCodPro := aCriBDX[nInd,7]             
             
       If Len(aCriBDX[nInd]) >= 8
          cSequen := aCriBDX[nInd,8]             
       Else
          cSequen := ""
       Endif   
       
       If Len(aCriBDX[nInd]) >= 9
          cDesPro := aCriBDX[nInd,9]              
       Else
          cDesPro := BR8->(Posicione("BR8",1,xFilial("BR8")+cCodPad+cCodPro,"BR8_DESCRI"))
       Endif   

       BDX->(RecLock("BDX",.T.))
       BDX->BDX_FILIAL := xFilial("BDX")
       BDX->BDX_IMGSTA := "BR_VERMELHO"
       BDX->BDX_CODOPE := &(cAlias+"->"+cAlias+"_CODOPE")
       BDX->BDX_CODLDP := &(cAlias+"->"+cAlias+"_CODLDP")
       BDX->BDX_CODPEG := &(cAlias+"->"+cAlias+"_CODPEG")
       BDX->BDX_NUMERO := &(cAlias+"->"+cAlias+"_NUMERO")
       BDX->BDX_NIVEL  := "1"
       BDX->BDX_CODPAD := cCodPad
       BDX->BDX_CODPRO := cCodPro
       BDX->BDX_DESPRO := cDesPro
       BDX->BDX_SEQUEN := cSequen
       BDX->BDX_CODGLO := cCodGlo
       BDX->BDX_GLOSIS := cCodGlo
       BDX->BDX_DESGLO := aCriBDX[nInd,2]
       BDX->BDX_INFGLO := aCriBDX[nInd,3]
       BDX->BDX_TIPGLO := "1"           
       BDX->BDX_ORIMOV := cOriMov
       BDX->(MsUnLock())
    Next
Else                    
   If &(cAlias+"->(FieldPos('"+cAlias+"_ERRO'"+"))") > 0
      &(cAlias)->(RecLock(cAlias,.F.))
      &(cAlias+"->"+cAlias+"_ERRO") := "0"
      &(cAlias)->(MsUnLock())          
   Endif       
Endif

If lGerarLog            
   PlsLogFil("",cArqLog)
   PlsLogFil(STR0111+Str(Seconds()-nHorGer,10,3),cArqLog) //"Tempo total "
   PlsLogFil("",cArqLog)
Endif   

Return({aRetAux,cNivel})
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA720GMFЁ Autor Ё Tulio Cesar           Ё Data Ё 13.06.00 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Grava a mudanca de fase                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720GMF(cNextFase,cCpoFase,aCriticas,lAutori,cAlias,cNumGuia,lValido,lPagAto)
LOCAL nFor           
LOCAL nFor2
LOCAL nAux        
LOCAL cCodGlo                                                                                            
LOCAL cCodPad
LOCAL cCodPro                    
LOCAL bCond
LOCAL cSequen    
LOCAL nBDX_PAG := 0
LOCAL nBDX_MAN := 0
LOCAL nBDX_BPR := 0
LOCAL nBDX_APR := 0            
LOCAL nBDX_GLO := 0
LOCAL nBDX_PER := 0
LOCAL nQTD_BDX := 0
/*VARIAVEIS DE FIELDPOS*/
LOCAL lBD6_DTANAL := BD6->(FieldPos("BD6_DTANAL")) > 0
LOCAL lBD7_DTANAL := BD7->(FieldPos("BD7_DTANAL")) > 0
DEFAULT lValido:= .F. 
DEFAULT lPagAto:= .F.                                                            

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicia transacao...                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Begin Transaction   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza a guia...                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea(cAlias)
RecLock(cAlias,.F.)
 
If !lPagAto .and. &(cAlias+"->"+cAlias+"_TIPGUI") == "04" // Reembolso 
	&(cAlias+"->"+cAlias+"_FASE")   := "3" // Pronta
Else
	&(cAlias+"->"+cAlias+"_FASE")   := cNextFase
Endif
If cNextFase = "3"	//Pronta     
	If &(cAlias+"->(FieldPos('"+cAlias+"_DTANAL'"+"))") > 0
		&(cAlias+"->"+cAlias+"_DTANAL") := dDataBase	//Data da mudanca de fase da guia
	Endif
EndIf 

MsUnLock()

BD6->(DbSetOrder(1))
If BD6->(MsSeek(xFilial("BD6")+cNumGuia))
	While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == xFilial("BD6")+cNumGuia
		
		BD6->(RecLock("BD6",.F.))
			BD6->BD6_FASE   := cNextFase
			If cNextFase = "3"	//Pronta
				If lBD6_DTANAL
					BD6->BD6_DTANAL := dDataBase	//Data da mudanca de fase da guia
				Endif
			EndIf
		
			BD7->(DbSetOrder(1))
			If BD7->(MsSeek(xFilial("BD7")+cNumGuia+BD6->BD6_SEQUEN))
				While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
					xFilial("BD7")+cNumGuia+BD6->BD6_SEQUEN
				
					BD7->(RecLock("BD7",.F.))
					BD7->BD7_FASE   := cNextFase
					If cNextFase = "3"	//Pronta
						If lBD7_DTANAL
							BD7->BD7_DTANAL := dDataBase	//Data da mudanca de fase da guia
						Endif
					EndIf
					BD7->(MsUnLock())
					
					BD7->(DbSkip())
				Enddo
			Endif
		    
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica quantas criticas existem para fazer o rateio do valor da glosa  Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды		                           
			nQTD_BDX := 0
			For nFor := 1 To Len(aCriticas)
				If !Empty(aCriticas[nFor,1]) .and.;
									 aCriticas[nFor,6] == BD6->BD6_CODPAD .and.;
									 aCriticas[nFor,7] == BD6->BD6_CODPRO
					nQTD_BDX ++
				Endif
			Next
		
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Se houve critica automatica, glosa o evento automaticamente				 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды		                           		
			If nQTD_BDX > 0

				If BD6->BD6_VLRMAN > BD6->BD6_VLRPAG   
					BD6->BD6_VLRGLO := BD6->BD6_VLRMAN-BD6->BD6_VLRPAG
				Else
					BD6->BD6_VLRGLO := BD6->BD6_VLRMAN
				Endif  

			Endif

		BD6->(MsUnLock())			
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё atualiza as glosas sugeridas pelo sistema...                             Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		For nFor := 1 To Len(aCriticas)
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Analisa cada procedimento com a respectiva glosa...                      Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cCodGlo := aCriticas[nFor,1]
			cCodPad := aCriticas[nFor,6]
			cCodPro := aCriticas[nFor,7]
			
			If Len(aCriticas[nFor]) < 8
				bCond   := { || Alltrim(cCodPad+cCodPro) == Alltrim(BD6->(BD6_CODPAD+BD6_CODPRO)) }
			Else
				cSequen := aCriticas[nFor,8]
				If ! Empty(cSequen)
					bCond   := { || cSequen == BD6->BD6_SEQUEN }
				Else
					bCond   := { || Alltrim(cCodPad+cCodPro) == Alltrim(BD6->(BD6_CODPAD+BD6_CODPRO)) }
				Endif
			Endif
			
			If ( ! Empty(cCodGlo) ) .And. Eval(bCond)
				
				BDU->(DbSetOrder(1))
				If ! BDU->(MsSeek(xFilial("BDU")+cNumGuia+;
					BD6->(BD6_CODPAD+BD6_CODPRO+BD6_SEQUEN)))
					BDU->(RecLock("BDU",.T.))
					BDU->BDU_FILIAL := xFilial("BDU")
					BDU->BDU_IMGSTA := "BR_VERMELHO"
					BDU->BDU_CODOPE := &(cAlias+"->"+cAlias+"_CODOPE")
					BDU->BDU_CODLDP := &(cAlias+"->"+cAlias+"_CODLDP")
					BDU->BDU_CODPEG := &(cAlias+"->"+cAlias+"_CODPEG")
					BDU->BDU_NUMERO := &(cAlias+"->"+cAlias+"_NUMERO")
					BDU->BDU_NIVEL  := aCriticas[nFor,4]
					BDU->BDU_CODPAD := cCodPad
					BDU->BDU_CODPRO := cCodPro
					BDU->BDU_DESPRO := If(!Empty(BD6->BD6_DESPRO),BD6->BD6_DESPRO,Posicione("BR8",1,xFilial("BR8")+cCodPad+cCodPro,"BR8_DESCRI"))
					BDU->BDU_SEQUEN := BD6->BD6_SEQUEN
					BDU->BDU_TIPO   := aCriticas[nFor,5]
					BDU->BDU_TIPGLO := "1"
					BDU->BDU_ORIMOV := BD6->BD6_ORIMOV
					BDU->(MsUnLock())
				EndIf
				
				BCT->(DbSetOrder(1))
				BCT->(MsSeek(xFilial("BCT")+BDU->BDU_CODOPE+cCodGlo))
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Vai alimentar o BDX. o valor de glosa ja esta calculado				  Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				nBDX_PAG := 0
				nBDX_MAN := 0
				nBDX_BPR := 0
				nBDX_APR := 0
				nBDX_GLO := 0
				nBDX_PER := 0
				PLSA720GCr(aCriticas[nFor,4],cCodGlo,aCriticas,nFor,cAlias,cNumGuia,"1",@nBDX_PAG,@nBDX_MAN,@nBDX_BPR,@nBDX_APR,@nBDX_GLO,@nBDX_PER,lValido,@nQTD_BDX)
				
				nFor ++
				If nFor <= Len(aCriticas) .And. Empty(aCriticas[nFor,1])
					nFor2 := nFor
					While nFor2 <= Len(aCriticas) .And. Empty(aCriticas[nFor2,1])
						
						PLSA720GCr(aCriticas[nFor2,4],cCodGlo,aCriticas,nFor2,cAlias,cNumGuia,"2",nBDX_PAG,nBDX_MAN,nBDX_BPR,nBDX_APR,nBDX_GLO,nBDX_PER,lValido,nQTD_BDX)
						nFor2 ++
					Enddo
					nFor := --nFor2
				Else
					nFor --
				Endif
				
			Endif
		Next
		
		BD6->( DbSkip() )
	EndDo
EndIf                                  
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Finaliza transacao...                                                    Ё       
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Existblock("PLS720G1")
     ExecBlock("PLS720G1",.F.,.F.,{cAlias,cNumGuia})
Endif                    

End Transaction
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA720GCRЁ Autor Ё Tulio Cesar           Ё Data Ё 13.06.00 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Grava dados...                                             Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function PLSA720GCr(cNivel,cCodGlo,aCriticas,nFor,cAlias,cNumGuia,cTipReg,nBDX_PAG,nBDX_MAN,nBDX_BPR,nBDX_APR,nBDX_GLO,nBDX_PER,lValido,nQTD_BDX)
LOCAL cChavePes 	:= ""   
LOCAL cSQL 			:= ""
LOCAL lTemComp 		:= .T.    
LOCAL nVlrApr 		:= 0
LOCAL nVlrBpr 		:= 0
LOCAL nVlrGlo		:= 0
LOCAL nVlrMan		:= 0
LOCAL nVlrPag		:= 0
LOCAL nVlTxAp		:= 0
LOCAL nVlTxPg		:= 0
LOCAL nVlrInf		:= 0
LOCAL nQtdInf		:= 0
LOCAL nQtdApr		:= 0
LOCAL aArea 		:= GetArea()
LOCAL aRet			:= {}
LOCAL cUNM			:= ""
/*VARIAVEIS DE FIELDPOS*/
LOCAL lBDX_QTDPRO   := BDX->(FieldPos("BDX_QTDPRO")) > 0
LOCAL lBDX_DATPRO   := BDX->(FieldPos("BDX_DATPRO")) > 0
LOCAL lBDX_VLRGL2   := BDX->(FieldPos("BDX_VLRGL2")) > 0

DEFAULT lValido 	:= .F.
DEFAULT nQTD_BDX	:= 1

BDX->( DbSetOrder(2) )

If ! "BDX_SEQUEN" $ BDX->( IndexKey() )
   Conout("**************************************************************************************************************************************")
   Conout("SIGAPLS - "+STR0040) //"Por favor altere o indice BDX numero 2 para"
   Conout("-> BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV+BDX_CODPAD+BDX_CODPRO+BDX_SEQUEN+BDX_CODGLO+BDX_TIPREG+BDX_INFGLO")
   Conout("**************************************************************************************************************************************")
   cChavePes := cNumGuia+BD6->BD6_CODPAD+BD6->BD6_CODPRO+cCodGlo+cTipReg+AllTrim(aCriticas[nFor,3])
Else
   cChavePes := cNumGuia+BD6->BD6_CODPAD+BD6->BD6_CODPRO+BD6->BD6_SEQUEN+cCodGlo+cTipReg+AllTrim(aCriticas[nFor,3])
EndIf

If ! BDX->( MsSeek(xFilial("BDX")+cChavePes) ) .Or. ( Len(aCriticas[nFor]) >= 9 .And. !Empty( aCriticas[nFor,9] ) )
	
	BDX->( RecLock("BDX",.T.) )
	
	BDX->BDX_FILIAL 	:= xFilial("BDX")
	BDX->BDX_IMGSTA 	:= "BR_VERMELHO"
	BDX->BDX_CODOPE 	:= &(cAlias+"->"+cAlias+"_CODOPE")
	BDX->BDX_CODLDP 	:= &(cAlias+"->"+cAlias+"_CODLDP")
	BDX->BDX_CODPEG 	:= &(cAlias+"->"+cAlias+"_CODPEG")
	BDX->BDX_NUMERO 	:= &(cAlias+"->"+cAlias+"_NUMERO")
	BDX->BDX_NIVEL  	:= cNivel
	BDX->BDX_CODPAD 	:= BD6->BD6_CODPAD
	BDX->BDX_CODPRO 	:= BD6->BD6_CODPRO
	BDX->BDX_DESPRO 	:= If(!Empty(BD6->BD6_DESPRO),BD6->BD6_DESPRO,BR8->(Posicione("BR8",1,xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO),"BR8_DESCRI")))
	BDX->BDX_SEQUEN 	:= BD6->BD6_SEQUEN
	BDX->BDX_CODGLO 	:= cCodGlo
	BDX->BDX_GLOSIS 	:= cCodGlo
	BDX->BDX_DESGLO 	:= aCriticas[nFor,2]
	BDX->BDX_INFGLO 	:= aCriticas[nFor,3]
	BDX->BDX_TIPGLO 	:= "1"
	BDX->BDX_ORIMOV 	:= BD6->BD6_ORIMOV
	nQtdApr		    	:= BD6->BD6_QTDAPR
	
	If lBDX_QTDPRO
		If nQtdApr>0
			BDX->BDX_QTDPRO := Iif(BD6->BD6_QTDPRO>nQtdApr,nQtdApr,BD6->BD6_QTDPRO)
		Else
			BDX->BDX_QTDPRO := BD6->BD6_QTDPRO
		EndIf
	EndIf
	   If lBDX_DATPRO
			BDX->BDX_DATPRO := BD6->BD6_DATPRO
	   EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Critica principal
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	If cTipReg == "1"
		BDX->BDX_RESPAL := ""
		BDX->BDX_TIPREG := cTipReg
		BDX->BDX_VLRPAG := BD6->BD6_VLRPAG
		nBDX_PAG        := BDX->BDX_VLRPAG
		BDX->BDX_VLRMAN := BD6->BD6_VLRMAN
		nBDX_MAN        := BDX->BDX_VLRMAN
		BDX->BDX_VLRBPR := BD6->BD6_VLRBPR
		nBDX_BPR        := BDX->BDX_VLRBPR
		nVlrApr := BD6->BD6_VLRAPR
		If nVlrApr == 0
			nVlrApr := PlsVlTxAP(1)
		EndIf
		
		BDX->BDX_VLRAPR	:= nVlrApr
		BDX->BDX_VLRGLO := BD6->BD6_VLRGLO 
		
		BDX->BDX_PERGLO := Round((BDX->BDX_VLRGLO*100)/BD6->BD6_VLRMAN,2 )
		If lBDX_VLRGL2
			BDX->BDX_VLRGL2 := BDX->BDX_VLRGLO
			BDX->BDX_PERGL2 := BDX->BDX_PERGLO
		Endif				
		nBDX_PER		  := BDX->BDX_PERGLO
		nBDX_GLO		  := BDX->BDX_VLRGLO		
		
		If lValido
			If nBDX_PAG > 0
				BDX->BDX_ACAO := "2"
			Else
				BDX->BDX_ACAO := "1"
			EndIf
		EndIf
	Else
		BDX->BDX_TIPREG := cTipReg
		BDX->BDX_VLRPAG := nBDX_PAG
		BDX->BDX_VLRMAN := nBDX_MAN
		BDX->BDX_VLRBPR := nBDX_BPR
		BDX->BDX_VLRAPR := nBDX_APR
		BDX->BDX_PERGLO := nBDX_PER
		BDX->BDX_VLRGLO := nBDX_GLO
	EndIf
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Grava bdx
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	BDX->(MsUnLock())

ElseIf BDX->( Found() ) .And. cTipReg == "1"
	
	BDX->( RecLock("BDX",.F.) )
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Valor e percentual da glosa
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		BDX->BDX_VLRGLO := BD6->BD6_VLRGLO
		
		BDX->BDX_PERGLO := Round((BDX->BDX_VLRGLO*100)/BD6->BD6_VLRMAN,2 )
		If lBDX_VLRGL2
			BDX->BDX_VLRGL2 := BDX->BDX_VLRGLO
			BDX->BDX_PERGL2 := BDX->BDX_PERGLO
		Endif				
		nBDX_PER		  := BDX->BDX_PERGLO
		nBDX_GLO		  := BDX->BDX_VLRGLO
				
		BDX->BDX_VLRPAG := BD6->BD6_VLRPAG
		nBDX_PAG        := BDX->BDX_VLRPAG

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Grava bdx
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	BDX->(MsUnLock())		
EndIf                    

RestArea(aArea)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fim da rotina
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA720GATЁ Autor Ё Tulio Cesar           Ё Data Ё 13.02.03 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Gatilho do campo BD6_CODPRO                                Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720GAT()
LOCAL cMacro       
LOCAL cAlias    := BCL->BCL_ALIAS
LOCAL cTipoGuia := BCL->BCL_TIPGUI
LOCAL cCodPla   := ""
LOCAL cOpeOri   := ""
LOCAL aCodTab
LOCAL cCodTab:= ""
LOCAL cRegExe:= ""
LOCAL cSigExe:= ""
LOCAL cEstExe:= ""
LOCAL cCdPfRe:= "" 
LOCAL nFor
LOCAL nI
LOCAL aDadUsr := PLSGETUSR()
LOCAL dDatPro := IIF(EMPTY(M->BD6_DATPRO), Iif(BR8->BR8_TPPROC != '6',dDataBase,&("M->"+cAlias+"_DATPRO")), M->BD6_DATPRO)
LOCAL cCodPro := M->BD6_CODPRO
LOCAL cCodPad := M->BD6_CODPAD
LOCAL cCodSeq := M->BD6_SEQUEN
LOCAL nQtdPro := M->BD6_QTDPRO
LOCAL nPos	  := 0
LOCAL nSize	  := 0
LOCAL nInd	  := 0            
LOCAL aRetB43 := {}
LOCAL cSequen := M->BD6_SEQUEN
LOCAL lHonor  := .F.                                   
LOCAL aPartic := {}
LOCAL cGraPa  := ""


If Len(aDadUsr) >= 11
   cCodPla := aDadUsr[11]
Endif

If Len(aDadUsr) >= 45
   cOpeOri := aDadUsr[45]
Endif

M->BD6_QTD1   := 0
M->BD6_PERC1  := 0
M->BD6_QTD2   := 0
M->BD6_PERC2  := 0
M->BD6_QTD3   := 0
M->BD6_PERC3  := 0
M->BD6_QTD4   := 0
M->BD6_PERC4  := 0
M->BD6_QTD5   := 0
M->BD6_PERC5  := 0
M->BD6_QTD6   := 0
M->BD6_PERC6  := 0
        
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Procura a regra cadastrada no procedimento,subgrupo,gupo...              Ё
//| Por exemplo:     														 Ё	
//| Quando solicitado mais de um exame na mesma guia, sera cobrado: 		 Ё
//| Ressonancia: 														 	 Ё
//| 	primeiro 100%														 Ё
//| 	segundo  80 %														 Ё
//|		terceiro 50 %														 Ё
//|  Tomografia: 															 Ё
//| 	primeiro 100% 														 Ё
//| 	segundo  70 % 														 Ё
//| 	terceiro 50 %														 Ё
//| Para se parametrizar deve-se cadastrar no subgrupo da					 Ё 
//|	tomografia (34.01.000-9) a regra:										 Ё
//|																			 Ё
//| 	BL0_QTD (Quantidade) = 1   (hum)                                     |
//| 	BL0_PERC(Percentual) = 100 (cem)									 Ё
//| 	BL0_TIPO(Tipo)		 = 1   (debito) 								 Ё
//|     											 						 Ё
//| 	BL0_QTD (Quantidade) = 2   (dois)									 Ё
//| 	BL0_PERC(Percentual) = 70  (setenta)								 Ё
//| 	BL0_TIPO(Tipo)		 = 1   (debito) 								 Ё
//|										 									 Ё
//| 	BL0_QTD (Quantidade) = 3   (tres)									 Ё
//| 	BL0_PERC(Percentual) = 50  (cinquenta)								 Ё
//| 	BL0_TIPO(Tipo)		 = 1   (debito) 								 Ё
//| 																		 Ё	
//|	Idem para ressonancia...												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If M->BD6_QTDAPR>0 .and. M->BD6_QTDAPR < M->BD6_QTDPRO
	nQtdPro := M->BD6_QTDAPR
Endif  

PlMonQtPer(cCodSeq,cCodPad,cCodPro,nQtdPro,.T.,nil,IIf(!Empty (&("M->"+cAlias+"_DATPRO")),&("M->"+cAlias+"_DATPRO"),nil),,,,,BCI->BCI_CODRDA,,,,,)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta itens do pacote													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ReadVar() == "M->BD6_CODPRO"
	If PLSALIASEXI("B43") .and. Type('aColsB43') <> 'U' .and. Type('aHeaderB43') <> 'U' .and. Type('aVetTrabB43') <> 'U'                                        
		PlAliPac(M->BD6_CODPAD,M->BD6_CODPRO,nil,dDatPro,cAlias,aColsB43,aHeaderB43,aVetTrabB43,cSequen)          	
	Endif
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta os subitens da conta...                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  ReadVar() == "M->BD6_CODPRO" .and. cTipoGuia $ "02,03,05,06"

       aCodTab := PLSRETTAB(M->BD6_CODPAD,M->BD6_CODPRO,If(Empty(&("M->"+cAlias+"_DATPRO")),dDatPro,&("M->"+cAlias+"_DATPRO")),;
                            &("M->"+cAlias+"_OPERDA"),&("M->"+cAlias+"_CODRDA"),;
                            &("M->"+cAlias+"_CODESP"),"",&("M->"+cAlias+"_CODLOC"),;
                            dDatPro,"1",cOpeOri,cCodPla,"1","1",nil,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(cTipoGuia=='04'))

       If aCodTab[1]
          cCodTab := aCodTab[3]
       Endif

       If Type("M->"+cAlias+"_REGEXE") <> "U"
          cRegExe:= &("M->"+cAlias+"_REGEXE")
       Endif
       
       If Type("M->"+cAlias+"_SIGEXE") <> "U"
          cSigExe:= &("M->"+cAlias+"_SIGEXE")
       Endif

       If Type("M->"+cAlias+"_ESTEXE") <> "U"
          cEstExe:= &("M->"+cAlias+"_ESTEXE")
       Endif
       
       If Type("M->"+cAlias+"_CDPFRE") <> "U"
          cCdPfRe:= &("M->"+cAlias+"_CDPFRE")
       Endif
       
       If Type("M->"+cAlias+"_DATPRO") <> "U"
          dDatPro := &("M->"+cAlias+"_DATPRO")
       Endif
        
       If Type("M->"+cAlias+"_GRAPAR") <> "U"
          cGraPa := &("M->"+cAlias+"_GRAPAR")
          If ! Empty(cGraPa)
             aadd(aPartic, {	cGraPa, cCodSeq, M->BD6_CODPAD+M->BD6_CODPRO, 0,cRegExe,cSigExe,cEstExe,0 } ) 
             lHonor := .T.
          Endif
       Endif   
              
       PLS720IBD7("0",0,M->BD6_CODPAD,M->BD6_CODPRO,cCodTab,&("M->"+cAlias+"_OPERDA"),&("M->"+cAlias+"_CODRDA"),;
                  cRegExe,cSigExe,cEstExe,;
                  cCdPfRe,&("M->"+cAlias+"_CODESP"),&("M->"+cAlias+"_CODLOC+"+"M->"+cAlias+"_LOCAL"),"2",M->BD6_SEQUEN,BCL->BCL_CDORIT,BCL->BCL_TIPGUI,;
                  Iif(Empty(M->BD6_DATPRO),&("M->"+cAlias+"_DATPRO"),M->BD6_DATPRO),nil,nil,;
                    nil,nil,nil,nil,cCodpla,nil,aPartic,nil,lHonor)
                   
Endif                   



Return(.T.)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA720PROЁ Autor Ё Tulio Cesar           Ё Data Ё 13.02.03 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё                                                            Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720PRO()
LOCAL cCodPro    
LOCAL cCodPad
LOCAL cSequen

If     cTipoGuia == "01"
       cCodPad := M->BD5_CODPAD
       cCodPro := M->BD5_CODPRO
       cSequen := "001"
ElseIf cTipoGuia $ "02,03,05,06,10"
       cCodPad := oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPAD",oBrwBD6:aHeader)]
       cCodPro := oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPRO",oBrwBD6:aHeader)]
       cSequen := oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_SEQUEN",oBrwBD6:aHeader)]
Endif

Return(cCodPad+cCodPro+cSequen)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA720BD7Ё Autor Ё Tulio Cesar           Ё Data Ё 13.02.03 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Valoriza os subitens das guias de acordo com regras.       Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720BD7(aAux,nVlrTot,cLocalExec,nPercHEsp,aVlBloq,nPrTxPag,aCri,nVlrTBlo,nDifUs,nVlrDifUs,aBDXSeAnGl,lRecGlo)   
LOCAL nAux
LOCAL nInd                                     
LOCAL cKeyAux   := ""                                                  
LOCAL lRet      := .T.         
LOCAL nDesconto := 0
LOCAL nAcrescimo:= 0
LOCAL nQtdCH    := 0
LOCAL cChaveAnt	:= ""
LOCAL cChaveAntI:= ""
LOCAL aRegsSalv := {}
LOCAL aStrucBD7 := BD7->(DbStruct())
LOCAL nVlrPagSlv
LOCAL cMVPLSUNCD := GetNewPar("MV_PLSUNCD","FIL")
LOCAL nTotCenPTU := GetNewPar("MV_PLCEPTU",0)
LOCAL cSequen                              
LOCAL cOldCodPro                              
LOCAL nPercCalc  := 0   
LOCAL nPercDifa  := GetNewPar("MV_PLSDIFA",0.02)
LOCAL lCalcDop
LOCAL lFlag      := .F.
LOCAL lBloPagBD6 := .F.
LOCAL nOrdBD6 
LOCAL nRecBD6 
LOCAL nRecBD7 
LOCAL nVlrPag  := 0  //Valor p/ Pagamento (nVlrMan-nVlrGlo)                           
LOCAL nVlrApr  := 0  //Valor apresentado              
LOCAL nVlrCon  := 0  //Valor contratado
LOCAL nVlrMan  := 0  //Valor Base p/ Pagamento
LOCAL nVlrGlo  := 0  //Valor da glosa
LOCAL nVlrTmp  := 0
LOCAL nPerGlo  := 0
LOCAL cTipGloPro
LOCAL lGlosaApr
LOCAL nTTVlrPag := 0  //Valor p/ Pagamento (nVlrMan-nVlrGlo)                           
LOCAL nTTVlrCon := 0  //Valor contratado
LOCAL nTTVlrMan := 0  //Valor Base p/ Pagamento
LOCAL nTTVlrGlo := 0  //Valor Base p/ Pagamento
LOCAL nQtdApr   := IF(BD6->(FieldPos("BD6_QTDAPR"))>0,BD6->BD6_QTDAPR,0)
LOCAL nQtdPro   := BD6->BD6_QTDPRO                                       
LOCAL nQtdAprRea:= IF(nQtdApr>0,nQtdApr,nQtdPro)
LOCAL cMatCob   := IF(BD6->(FieldPos("BD6_MATCOB"))>0,BD6->BD6_MATCOB,"")
LOCAL cNomCob   := IF(BD6->(FieldPos("BD6_NOMCOB"))>0,BD6->BD6_NOMCOB,"")
LOCAL dDatCob   := IF(BD6->(FieldPos("BD6_DATCOB"))>0,BD6->BD6_DATCOB,ctod(""))
LOCAL cHorCob   := IF(BD6->(FieldPos("BD6_HORCOB"))>0,BD6->BD6_HORCOB,"")
LOCAL cMatrUsr  := BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_DIGITO)               
LOCAL dDatPro   := BD6->BD6_DATPRO
LOCAL cHorPro   := BD6->BD6_HORPRO
LOCAL cNomUsr   := BD6->BD6_NOMUSR
LOCAL cMatAnt   := BD6->BD6_MATANT
LOCAL aRetUnd
LOCAL nForUnd
LOCAL nVlrTotApr := 0
LOCAL nVlrPagLiq:= 0
LOCAL nVlrDopTmp:= 0   
LOCAL nVlrTxPg  := 0
LOCAL lExit		:= .F.
LOCAL nSlvMan   := 0
LOCAL nSlvPag   := 0
LOCAL nSlvGlo   := 0
LOCAL cTipGlo  := If(BD6->BD6_VLRAPR>0,"1","2")
LOCAL aBloq    := {}                              
LOCAL cCodUnd
LOCAL lFoundBD7              
LOCAL nSomaPerc:= 0
LOCAL nTotGlo := 0
LOCAL nTotPag := 0                                 
LOCAL nTotMan := 0
LOCAL nTTVlrCBl := 0
LOCAL nTTVlrMBl := 0
LOCAL lFindBD6 	:= .F.                            
LOCAL lPagAlgum := .F.                            
      //"1" - Valor apresentado no item
      //"2" - Valor apresentado no subitem                                   
LOCAL lUsouBC1  := .F.      
LOCAL aRetFx                                              
LOCAL nCalcDesc   := 0
LOCAL nCalcDsTOT  := 0
/*VARIAVEIS DE FIELDPOS*/
LOCAL lBD6_PERDES := BD6->(FieldPos("BD6_PERDES")) > 0 //BD6
LOCAL lBD6_VLRDES := BD6->(FieldPos("BD6_VLRDES")) > 0
LOCAL lBD6_TABDES := BD6->(FieldPos("BD6_TABDES")) > 0
LOCAL lBD6_ENVCON := BD6->(FieldPos("BD6_ENVCON")) > 0 
LOCAL lBD6_SEQREL := BD6->(FieldPos("BD6_SEQREL")) > 0
LOCAL lBC1_DATBLO := BC1->(FieldPos("BC1_DATBLO")) > 0 //BC1
LOCAL lBC1_PERACR := BC1->(FieldPos("BC1_PERACR")) > 0
LOCAL lBD7_TIPCOE := BD7->(FieldPos("BD7_TIPCOE")) > 0 //BD7
LOCAL lBD7_DSCCLI := BD7->(FieldPos("BD7_DSCCLI")) > 0
LOCAL lBD7_ACCCLI := BD7->(FieldPos("BD7_ACCCLI")) > 0
LOCAL lBD7_FATMUL := BD7->(FieldPos("BD7_FATMUL")) > 0 
LOCAL lBD7_REFTDE := BD7->(FieldPos("BD7_REFTDE")) > 0 
LOCAL lBD7_TIPEVE := BD7->(FieldPos("BD7_TIPEVE")) > 0
LOCAL lBD7_VTXPCT := BD7->(FieldPos("BD7_VTXPCT")) > 0
LOCAL lBD7_VLTXPG := BD7->(FieldPos("BD7_VLTXPG")) > 0
LOCAL lBD7_PRTXPG := BD7->(FieldPos("BD7_PRTXPG")) > 0
LOCAL lBD7_VTXPAP := BD7->(FieldPos("BD7_VTXPAP")) > 0
LOCAL lBD7_UTHRES := BD7->(FieldPos("BD7_UTHRES")) > 0
LOCAL lBD7_USDIF  := BD7->(FieldPos("BD7_USDIF"))  > 0
LOCAL lBD7_VLRDIF := BD7->(FieldPos("BD7_VLRDIF")) > 0
LOCAL lBD7_TPUSDF := BD7->(FieldPos("BD7_TPUSDF")) > 0
LOCAL lBD7_CONSFT := BD7->(FieldPos("BD7_CONSFT")) > 0
DEFAULT nPercHEsp := 0      
DEFAULT aVlBloq   := {}             
DEFAULT nPrTxPag  := 0
DEFAULT aCri      := {.T.,{}}
DEFAULT nVlrTBlo  := 0
DEFAULT nDifUs 		:= 1
DEFAULT nVlrDifUs	:= 0
DEFAULT aBDXSeAnGl  := {.T.,{}}
DEFAULT lRecGlo		:= .F.

If Type("cTipGui") <> "U" // Tratamento com o Tipo de Guia pois em algum momento esta se perdendo 
	If cTipGui == "10"
		lRecGlo := .T.
	EndIf
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Desconto
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If lBD6_PERDES .And. lBD6_VLRDES .And. lBD6_TABDES
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
   //Ё Desconto do procedimento
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд                                                   
   aRetFx	:= RetFxDes(BD6->BD6_OPERDA, BD6->BD6_CODRDA, Nil, BD6->BD6_CODPLA,;
						BD6->BD6_CODPAD, BD6->BD6_CODPRO, BD6->BD6_VLRPAG, Nil,;
						BD6->BD6_CODLOC, DtoS(BD6->BD6_DATPRO))
						//rever passa valor porque o valor somente se sabe no final, por isso o BD6_VLRDES somente sera calculado na efetivacao
						//do desconto atraves do nDesconto
						//PADRONIZAR acesso ao desconto do BC1 em uma unica funcao...
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
   //Ё Grava o desconto
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд                                                   
   BD6->(RecLock("BD6",.F.))
   BD6->BD6_PERDES := aRetFx[3]
   BD6->BD6_TABDES := aRetFx[2]
   BD6->(MsUnLock())
EndIf

nVlrTot := 0 //agora sera pego a partir do BD7_VLRPAG

If Len(aVlBloq) > 0
   aBloq := aVlBloq[1]
Endif               

If lBD6_ENVCON .And. BD6->BD6_BLOPAG == "1" .And. BD6->BD6_ENVCON == "1"
	If PLSPOSGLO(PLSINTPAD(),BD6->BD6_MOTBPG,BD6->BD6_DESBPG,cLocalExec)  .And. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,BD6->BD6_MOTBPG} )
		aadd(aCri[2],{BD6->BD6_MOTBPG,PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
		lFlag      := .T.
		lBloPagBD6 := .T.
	Endif   
Endif

For nInd := 1 To Len(aAux)
	If AllTrim(aAux[nInd,1]) $ AllTrim(PLSCHMP())
		nQtdCH += aAux[nInd,9]
	Endif
Next

For nAux := 1 To Len(aAux)

	If Len(aAux[nAux,5]) == 0 //Houve alguma falha na valorizacao deste subitem

		BD7->(DbSetOrder(1))
		cCodUnd   := aAux[nAux,1]
		lFoundBD7 := BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+cCodUnd)))
       
		If ! lFoundBD7
			aRetUnd := PLSA720UND(cCodUnd)
			For nForUnd := 1 To Len(aRetUnd)
				cCodUnd   := aRetUnd[nForUnd]
				lFoundBD7 := BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+cCodUnd+cKeyAux)))
				If lFoundBD7
					Exit
				Endif
			Next
		Endif
       
		If lFoundBD7
			BD7->(RecLock("BD7",.F.))
			BD7->BD7_DESCRI := aAux[nAux,4]
			BD7->(MsUnLock())
		Endif
	Endif

	For nInd := 1 To Len(aAux[nAux,5])
		lUsouBC1 := .F.
		nCalcDesc:= 0
		BD7->(DbSetOrder(1))
               
		cKeyAux   := IF(alltrim(aAux[nAux,1]) $ GetNewPar("MV_PLSCAUX","AUX"),StrZero(aAux[nAux,5,nInd,3],2),"")
		cCodUnd   := aAux[nAux,1]
		lFoundBD7 := BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+cCodUnd+cKeyAux)))

		If ! lFoundBD7
        
			aRetUnd := PLSA720UND(cCodUnd)
			For nForUnd := 1 To Len(aRetUnd)
				cCodUnd   := aRetUnd[nForUnd]
				lFoundBD7 := BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+cCodUnd+cKeyAux)))
				If lFoundBD7
					Exit
				Endif
			Next
		Endif
        
		If lFoundBD7
           //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
           //Ё Define valores default para os parametros...                        Ё
           //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If Empty(aAux[nAux,4])
              //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
              //Ё Valor apresentado no subitem...                                     Ё
              //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If cTipGlo == "2"
					If  BD7->BD7_VLRAPR > 0
						nVlrTotApr += Round((BD7->BD7_VLRAPR*nQtdAprRea),2)
						nVlrApr 	:= Round(BD7->BD7_VLRAPR*nQtdAprRea,2)
						nVlrCon 	:= aAux[nAux,5,nInd,4]
						nVlrMan 	:= aAux[nAux,5,nInd,4]
						nVlrGlo 	:= 0
	                         
		                     //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Se o campo BAU_TPCALC estiver vazio ou com o valor 1, serА pago o menor ValorЁ
								//  Se o campo BAU_TPCALC estiver Com o valor 2, sera pago o valor contratado    Ё
								//  Se o campo BAU_TPCALC estiver Com o valor 3, sera pago o valor apresentado   Ё
								//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						   		//
						   		// INICIO
						   		//   
						If lRecGlo //Se for recurso de glosa nЦo usa a regra desse campo. Pq no recurso de glosa o valor
					   						// a ser pago jА foi acertado entre operadora e prestador
					   			
							nVlrMan := nVlrApr
							nVlrPag := nVlrApr
					   			
						Else
							If BAU->(FieldPos("BAU_TPCALC")) > 0
	   		
								If BAU->BAU_TPCALC $ "'', 1"
					                         //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					                         //Ё Se o valor apresentado for menor q/ o contratado esse e o a ser pagoЁ
					                         //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
									If nVlrApr <= nVlrCon
										nVlrMan := nVlrApr
										nVlrPag := nVlrApr
					                         //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					                         //Ё Se o valor apresentado for maior q/ o contratado gloso a diferenca..Ё
					                         //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
									ElseIf nVlrApr > nVlrCon
					                             	
										If (nTotCenPTU <> 0) .And. !Empty(BD7->BD7_SEQIMP) .And. ((nVlrApr - nVlrCon) <= nTotCenPTU/100 )
					                         	 	 //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					                                 //Ё MV_PLCEPTU - Solicitacao da Vale do Sinos para indicar quantidade   Ё
					                                 //Ё de centavos para tolerancia no PTU A500                             Ё
					                                 //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
											nVlrMan := nVlrCon
											nVlrPag := nVlrApr
										Else
											nVlrMan := nVlrApr
											nVlrPag := nVlrCon
											nVlrGlo := Round(nVlrApr,2)-Round(nVlrCon,2)
										EndIf
									EndIf
					                  
								ElseIf BAU->BAU_TPCALC $ "2"
									If (nTotCenPTU <> 0) .And. !Empty(BD7->BD7_SEQIMP) .And. ((nVlrApr - nVlrCon) <= nTotCenPTU/100 )
				                         	 	 //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				                                 //Ё MV_PLCEPTU - Solicitacao da Vale do Sinos para indicar quantidade   Ё
				                                 //Ё de centavos para tolerancia no PTU A500                             Ё
				                                 //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
										nVlrMan := nVlrCon
										nVlrPag := nVlrApr
									Else
										nVlrMan := nVlrApr
										nVlrPag := nVlrCon
										nVlrGlo := 0
									EndIf
								ElseIf BAU->BAU_TPCALC $ "3"
					                  		
									nVlrMan := nVlrApr
									nVlrPag := nVlrApr
								EndIf
							Else
					              	
					              	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			                         //Ё Se o valor apresentado for menor q/ o contratado esse e o a ser pagoЁ
			                         //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
								If nVlrApr <= nVlrCon
									nVlrMan := nVlrApr
									nVlrPag := nVlrApr
			                         //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			                         //Ё Se o valor apresentado for maior q/ o contratado gloso a diferenca..Ё
			                         //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
								ElseIf nVlrApr > nVlrCon
			                             	
									If (nTotCenPTU <> 0) .And. !Empty(BD7->BD7_SEQIMP) .And. ((nVlrApr - nVlrCon) <= nTotCenPTU/100 )
			                         	 	 //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			                                 //Ё MV_PLCEPTU - Solicitacao da Vale do Sinos para indicar quantidade   Ё
			                                 //Ё de centavos para tolerancia no PTU A500                             Ё
			                                 //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
										nVlrMan := nVlrCon
										nVlrPag := nVlrApr
									Else
										nVlrMan := nVlrApr
										nVlrPag := nVlrCon
										nVlrGlo := Round(nVlrApr,2)-Round(nVlrCon,2)
									EndIf
								EndIf
							EndIf
						EndIf
				              //
						   		// FIM
						   		//                 
					Else
						nVlrPag := aAux[nAux,5,nInd,4]
						nVlrCon := aAux[nAux,5,nInd,4]
						nVlrGlo := 0
						nVlrMan := aAux[nAux,5,nInd,4]
						nVlrApr := 0
					EndIf
              //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
              //Ё Valor apresentado no item...                                        Ё
              //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				ElseIf cTipGlo == "1"
					nVlrPag := aAux[nAux,5,nInd,4]
					nVlrCon := aAux[nAux,5,nInd,4]
					nVlrGlo := 0
					nVlrMan := aAux[nAux,5,nInd,4]
					nVlrApr := 0
                     //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
              		 //Ё Guias importadas pelo PTU A500                                      Ё
              		 //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If !Empty(BD7->BD7_SEQIMP)
				
                	     //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	                     //Ё MV_PLCEPTU - Solicitacao da Vale do Sinos para indicar quantidade   Ё
	                     //Ё de centavos para tolerancia no PTU A500                             Ё
	                     //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
						If (nTotCenPTU <> 0) .And. !Empty(BD7->BD7_VLRAPR) .And. Round(aAux[nAux,5,nInd,4],2) <> (BD7->BD7_VLRAPR * BD6->BD6_QTDPRO) .And. ;
								(((BD7->BD7_VLRAPR * BD6->BD6_QTDPRO) - aAux[nAux,5,nInd,4]) <= nTotCenPTU/100)
                	       	  	   
							nVlrPag := BD7->BD7_VLRAPR * BD6->BD6_QTDPRO
						Else
							nVlrPag := Round(aAux[nAux,5,nInd,4],2) //array ja calculado a qunaditada X o valor
						Endif
						nVlrCon := Round(aAux[nAux,5,nInd,4],2) //array ja calculado a qunaditada X o valor
						nVlrMan := Round(aAux[nAux,5,nInd,4],2) //array ja calculado a qunaditada X o valor
					EndIf
				EndIf
              //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
              //Ё Verifica se tem percentual de desconto p/ este corpo clinico...     Ё
              //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				BC1->(DbSetOrder(1))
				If BC1->(MsSeek(xFilial("BC1")+BD6->(BD6_CODRDA+BD6_CODLOC+BD6_CODESP+BD7->BD7_CDPFPR))) .And. BC1->BC1_PERDES > 0
					If lBC1_DATBLO
						If Empty(BC1->BC1_DATBLO) .Or. BC1->BC1_DATBLO > dDatPro
							nDesconto := BC1->BC1_PERDES
							nCalcDesc := round((nVlrPag*nDesconto)/100,2)
							nVlrPag   := nVlrPag-nCalcDesc
							nVlrMan   := nVlrPag
							nVlrCon   := nVlrPag
							lUsouBC1  := .T.
						EndIf
					Else
						nDesconto := BC1->BC1_PERDES
						nCalcDesc := round((nVlrPag*nDesconto)/100,2)
						nVlrPag   := nVlrPag-nCalcDesc
						nVlrMan   := nVlrPag
						nVlrCon   := nVlrPag
						lUsouBC1  := .T.
					EndIf
				Else
					nDesconto := 0
				Endif
              
				If ! lUsouBC1 .And. lBD6_PERDES .And. BD6->BD6_PERDES > 0
					nDesconto := BD6->BD6_PERDES
					nCalcDesc := round((nVlrPag*nDesconto)/100,2)
					nVlrPag   := nVlrPag-nCalcDesc
					nVlrMan   := nVlrPag
					nVlrCon   := nVlrPag
				Endif
              //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
              //Ё Verifica se tem percentual de acrescimo p/ este corpo clinico...    Ё
              //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				BC1->(DbSetOrder(1))
				If lBC1_PERACR .And. ;
						BC1->(MsSeek(xFilial("BC1")+BD6->(BD6_CODRDA+BD6_CODLOC+BD6_CODESP+BD7->BD7_CDPFPR))) .And. BC1->BC1_PERACR > 0
                 
					If lBC1_DATBLO
						If Empty(BC1->BC1_DATBLO) .Or. BC1->BC1_DATBLO > dDatPro
							nAcrescimo := BC1->BC1_PERACR
							nVlrPag    := nVlrPag+round(((nVlrPag*nAcrescimo)/100),2)
							nVlrMan    := nVlrPag
							nVlrCon    := nVlrPag
						EndIf
					Else
						nAcrescimo := BC1->BC1_PERACR
						nVlrPag    := nVlrPag+round(((nVlrPag*nAcrescimo)/100),2)
						nVlrMan    := nVlrPag
						nVlrCon    := nVlrPag
					EndIf
				Else
					nAcrescimo := 0
				Endif
              //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
              //Ё Grava valor no bd7
              //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				BD7->( RecLock("BD7",.F.) )
				BD7->BD7_VLRPAG := nVlrPag
				BD7->BD7_VLRMAN := nVlrMan
				BD7->BD7_VLRBPR := nVlrCon
				BD7->BD7_VLRGLO := nVlrGlo
                     
				If     AllTrim(BD7->BD7_CODUNM) $ GetNewPar("MV_PLSCPA","PA")
					BD7->BD7_COEFUT := aAux[nAux,5,nInd,3]
				ElseIf AllTrim(BD7->BD7_CODUNM) $ GetNewPar("MV_PLSCAUX","AUX")
					BD7->BD7_COEFUT := aAux[nAux,5,nInd,1]
				Else
					BD7->BD7_COEFUT := aAux[nAux,5,nInd,3]
				Endif

				If lBD7_TIPCOE
					BD7->BD7_TIPCOE := aAux[nAux,5,nInd,7]
				Endif
				BD7->BD7_ALIAUS := aAux[nAux,5,nInd,2]
              
				BD7->BD7_FASE   := BD6->BD6_FASE
				BD7->BD7_SITUAC := BD6->BD6_SITUAC
				BD7->BD7_CODPAD := BD6->BD6_CODPAD
				BD7->BD7_CODPRO := BD6->BD6_CODPRO
				BD7->BD7_PERHES := aAux[nAux,17]
                     
				If lBD7_DSCCLI
					BD7->BD7_DSCCLI := nDesconto
				Endif

				If lBD7_ACCCLI
					BD7->BD7_ACCCLI := nAcrescimo
				Endif
                     
				If lBD7_FATMUL
					BD7->BD7_FATMUL := aAux[nAux,5,nInd,6]
				Endif
              
				If BE4->BE4_REGINT $ GetNewPar("MV_FTREGI","")
					BD7->BD7_FATMUL := 1
				EndIf
                     
				If lBD7_REFTDE
					If     AllTrim(BD7->BD7_CODUNM) $ GetNewPar("MV_PLSCAUX","AUX")
						BD7->BD7_REFTDE := BD7->BD7_COEFUT/100*(nQtdCH)
					ElseIf AllTrim(BD7->BD7_CODUNM) $ GetNewPar("MV_PLSCRCC","RCC")
						BD7->BD7_REFTDE := aAux[nAux,9]
					ElseIf AllTrim(BD7->BD7_CODUNM) $ GetNewPar("MV_PLSCPA","PA")
						BD7->BD7_REFTDE := aAux[nAux,5,nInd,1]
					ElseIf AllTrim(BD7->BD7_CODUNM) $ "PPM"  //nao necessario criar mais um parametro no sistema
						BD7->BD7_REFTDE := aAux[nAux,5,nInd,1]
					Else
						If Len(aAux[nAux]) >= 9
							BD7->BD7_REFTDE := aAux[nAux,9]
						Endif
					Endif
				Endif
       
				If lBD7_TIPEVE
					BD7->BD7_TIPEVE := If(BAU->BAU_COPCRE=="1","1","2")
				Endif
                     
				If     lBD7_VTXPCT .And. Len(aAux[nAux,5,nInd]) >= 8
					BD7->BD7_VTXPCT := Round( (aAux[nAux,5,nInd,8]*nPrTxPag)/100 ,2 )
				ElseIf lBD7_VTXPCT .And. lBD7_VLTXPG
					BD7->BD7_VLTXPG := NoRound( (aAux[nAux,5,nInd,8]*nPrTxPag)/100 ,2 )
				Endif

				If lBD7_PRTXPG
					BD7->BD7_PRTXPG := nPrTxPag
				Endif
              
               /*
			  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд[©
			  //ЁRegra para PTU                                            Ё
			  //Ё                                                          Ё
			  //ЁSe o campo BD6_SEQIMP estiver em branco, significa que naoЁ
			  //Ёse trata de PTU, com isso mantem a regra ja utilizada.    Ё
			  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддд[ы
			  */
				If Empty(BD6->BD6_SEQIMP)
   			   
					If lBD7_VLTXPG .And. lBD7_VTXPCT .And. lBD7_VTXPAP
						If BD7->BD7_VLRAPR == 0
							BD7->BD7_VLTXPG := BD7->BD7_VTXPCT
						ElseIf BD7->BD7_VTXPAP == 0 .And. !Empty(BD6->BD6_SEQIMP)
							BD7->BD7_VLTXPG :=  0
						ElseIf (BD7->BD7_VTXPAP * BD6->BD6_QTDPRO) < BD7->BD7_VTXPCT
							BD7->BD7_VLTXPG := round(BD7->BD7_VTXPAP*BD6->BD6_QTDPRO,2)
						Else
							BD7->BD7_VLTXPG := BD7->BD7_VTXPCT 	//a taxa e do calculado porque foi pago por ele...
						EndIf
					Endif
				Else       // Arquivo PTU
					If lBD7_VLTXPG .And. lBD7_VTXPCT .And. lBD7_VTXPAP
						If BD7->BD7_VLRAPR == 0
							BD7->BD7_VLTXPG := BD7->BD7_VTXPCT
						ElseIf BD7->BD7_VTXPAP == 0 .And. !Empty(BD6->BD6_SEQIMP)
							BD7->BD7_VLTXPG :=  0
							BD7->BD7_VTXPCT :=  0
						ElseIf BD7->BD7_VTXPAP < BD7->BD7_VTXPCT
							BD7->BD7_VLTXPG := Round(BD7->BD7_VTXPAP,2)
						Else
							BD7->BD7_VLTXPG := BD7->BD7_VTXPCT //a taxa e do calculado porque foi pago por ele...
						EndIf
					Endif
				Endif
                
				If lBD7_UTHRES .and. Len(aAux[nAux,5,nInd]) >= 11
					BD7->BD7_UTHRES := aAux[nAux,5,nInd,11]
				Endif
              
				If nDifUs <> 1 .And. LBD7_TIPCOE .And. lBD7_USDIF .And. lBD7_VLRDIF .And. lBD7_REFTDE .And. lBD7_TPUSDF .And. SubStr(BD7->BD7_TIPCOE,1,3) == "U.S"
               	 
					BD7->BD7_USDIF := nVlrDifUs
					BD7->BD7_VLRDIF:= (BD7->BD7_REFTDE*nVlrDifUs)*BD7->BD7_FATMUL
					BD7->BD7_TPUSDF:= Iif( nVlrDifUs > BD7->BD7_COEFUT,"2","1")
              	
				Endif
				BD7->(MsUnLock())
              
              //If BD7->BD7_BLOPAG <> "1"  // Evento Bloqueado
              //	nVlrTot += BD7->BD7_VLRPAG
              //Endif	
				nVlrTot += BD7->BD7_VLRPAG
              // alteracao daher - neste caso o sistema tem que valorizar o bd7, mesmo  o evento estando bloqueado... 
              //senao quando vai para glosao sistema nao consegue apurar o valor de glosa
              //na FEF esse if parou a analise de glosa
              
              //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
              //Ё Quando for no item o apresentado eu devo acumular o valor total...  Ё
              //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				nTTVlrPag += nVlrPag
				nTTVlrCon += nVlrCon
				nTTVlrMan += nVlrMan
				nTTVlrGlo += nVlrGlo
				nCalcDsTOT+=nCalcDesc
			Endif
			BD7->(RecLock("BD7",.F.))
			If lBD7_CONSFT .And. Len(aAux[nAux]) > 13
				BD7->BD7_CONSFT := IIf(Empty(aAux[nAux,14]),"0",aAux[nAux,14])
			Endif
			BD7->(MsUnLock())
		EndIf
	Next
Next

If nCalcDesc > 0 .And. lBD6_VLRDES
	BD6->(RecLock("BD6",.F.))
	BD6->BD6_VLRDES := nCalcDsTOT
	BD6->(MsUnLock())
Endif


BD7->(DbSetOrder(1))
If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
	While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
			xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
         
		If !(( BD7->BD7_BLOPAG == "1" ) .And. ( !lBD6_ENVCON .Or. ( lBD6_ENVCON .And. BD6->BD6_ENVCON $ " ,0" )))
			BD7->(RecLock("BD7",.F.))
	         
			BD7->BD7_PERCEN := round((BD7->BD7_VLRPAG)*100/nVlrTot,2)
			nSomaPerc += BD7->BD7_PERCEN
	         
			BD7->(MsUnLock())
			nRecBD7 := BD7->(Recno())
			lPagAlgum := .T.
		EndIf
		BD7->(DbSkip())
	EndDo
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Minha margem de erro eh no maximo 1 porcento, mais que isso eh erro |
//Ё controlado															|
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды              
If nSomaPerc > 99 .and. nSomaPerc < 100
	BD7->(DbGoto(nRecBD7))
	BD7->(Reclock("BD7",.F.))
	BD7->BD7_PERCEN += 100 - nSomaPerc
	nSomaPerc		+= 100 - nSomaPerc
	BD7->(MsUnlock())
Elseif nSomaPerc > 100 .and. nSomaPerc < 101
	BD7->(Dbgoto(nRecBD7))
	BD7->(Reclock("BD7",.F.))
	BD7->BD7_PERCEN -= nSomaPerc - 100
	nSomaPerc		-= nSomaPerc - 100
	BD7->(MsUnlock())
Endif

For nAux := 1 To Len(aBloq)
	For nInd := 1 To Len(aBloq[nAux,5])
		BD7->(DbSetOrder(1))
               
		cKeyAux := IF(alltrim(aBloq[nAux,1]) $ GetNewPar("MV_PLSCAUX","AUX"),StrZero(aBloq[nAux,5,nInd,3],2),"")
        
		If BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+aBloq[nAux,1]+cKeyAux)))
           //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
           //Ё Define valores default para os parametros...                        Ё
           //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If Empty(aBloq[nAux,4])
              //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
              //Ё Valor apresentado no subitem...                                     Ё
              //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If     cTipGlo == "2"
					If  BD7->BD7_VLRAPR > 0
						nVlrApr := Round(BD7->BD7_VLRAPR*nQtdAprRea,2)
						nVlrCon := aBloq[nAux,5,nInd,4]
						nVlrMan := aBloq[nAux,5,nInd,4]
						nVlrGlo := 0
	                         //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	                         //Ё Se o valor apresentado for menor q/ o contratado esse e o a ser pagoЁ
	                         //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If     nVlrApr <= nVlrCon
							nVlrMan := nVlrApr
							nVlrPag := nVlrApr
	                         //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	                         //Ё Se o valor apresentado for maior q/ o contratado gloso a diferenca..Ё
	                         //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						ElseIf nVlrApr > nVlrCon
							nVlrMan := nVlrApr
							nVlrPag := nVlrApr
						Endif
					Else
						nVlrPag := aBloq[nAux,5,nInd,4]
						nVlrCon := aBloq[nAux,5,nInd,4]
						nVlrMan := aBloq[nAux,5,nInd,4]
						nVlrGlo := 0
						nVlrApr := 0
					Endif
              //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
              //Ё Valor apresentado no item...                                        Ё
              //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				ElseIf cTipGlo == "1"
					nVlrPag := aBloq[nAux,5,nInd,4]
					nVlrCon := aBloq[nAux,5,nInd,4]
					nVlrMan := aBloq[nAux,5,nInd,4]
					nVlrGlo := 0
					nVlrApr := 0
				Endif
              //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
              //Ё Verifica se tem percentual de desconto p/ este corpo clinico...     Ё
              //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				BC1->(DbSetOrder(1))
				IF BC1->(MsSeek(xFilial("BC1")+BD6->(BD6_CODRDA+BD6_CODLOC+BD6_CODESP+BD7->BD7_CDPFPR))) .And. BC1->BC1_PERDES > 0
					If lBC1_DATBLO
						If Empty(BC1->BC1_DATBLO) .Or. BC1->BC1_DATBLO > dDatPro
							nDesconto := BC1->BC1_PERDES
							nVlrPag   := round((nVlrPag*nDesconto)/100,2)
							nVlrMan    := nVlrPag
							nVlrCon    := nVlrPag
						EndIf
					Else
						nDesconto := BC1->BC1_PERDES
						nVlrPag   := round((nVlrPag*nDesconto)/100,2)
						nVlrMan    := nVlrPag
						nVlrCon    := nVlrPag
					EndIf
				Else
					nDesconto := 0
				Endif
              //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
              //Ё Verifica se tem percentual de acrescimo p/ este corpo clinico...    Ё
              //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				BC1->(DbSetOrder(1))
				IF lBC1_PERACR .And. ;
						BC1->(MsSeek(xFilial("BC1")+BD6->(BD6_CODRDA+BD6_CODLOC+BD6_CODESP+BD7->BD7_CDPFPR))) .And. BC1->BC1_PERACR > 0
					If lBC1_DATBLO
						If Empty(BC1->BC1_DATBLO) .Or. BC1->BC1_DATBLO > dDatPro
							nAcrescimo := BC1->BC1_PERACR
							nVlrPag    := nVlrPag+round(((nVlrPag*nAcrescimo)/100),2)
							nVlrMan    := nVlrPag
							nVlrCon    := nVlrPag
						EndIf
					Else
						nAcrescimo := BC1->BC1_PERACR
						nVlrPag    := nVlrPag+round(((nVlrPag*nAcrescimo)/100),2)
						nVlrMan    := nVlrPag
						nVlrCon    := nVlrPag
					EndIf
				Else
					nAcrescimo := 0
				Endif
              
				BD7->(RecLock("BD7",.F.))
				BD7->BD7_VLRPAG := nVlrPag
				BD7->BD7_VLRMAN := nVlrMan
				BD7->BD7_VLRBPR := nVlrCon
				BD7->BD7_VLRGLO := nVlrGlo
				BD7->BD7_BLOPAG := "1"
                     
				If     AllTrim(BD7->BD7_CODUNM) $ GetNewPar("MV_PLSCPA","PA")
					BD7->BD7_COEFUT := aBloq[nAux,5,nInd,3]
				ElseIf AllTrim(BD7->BD7_CODUNM) $ GetNewPar("MV_PLSCAUX","AUX")
					BD7->BD7_COEFUT := aBloq[nAux,5,nInd,1]
				Else
					BD7->BD7_COEFUT := aBloq[nAux,5,nInd,3]
				Endif

				If lBD7_TIPCOE
					BD7->BD7_TIPCOE := aBloq[nAux,5,nInd,7]
				Endif
				BD7->BD7_PERCEN := round((nVlrPag*100)/nVlrTBlo,2)
				BD7->BD7_ALIAUS := aBloq[nAux,5,nInd,2]
              
				BD7->BD7_FASE   := BD6->BD6_FASE
				BD7->BD7_SITUAC := BD6->BD6_SITUAC
				BD7->BD7_CODPAD := BD6->BD6_CODPAD
				BD7->BD7_CODPRO := BD6->BD6_CODPRO
				If Len(aBloq[nAux]) >= 17
					BD7->BD7_PERHES := aBloq[nAux,17]
				Endif
				If lBD7_DSCCLI
					BD7->BD7_DSCCLI := nDesconto
				Endif

				If lBD7_ACCCLI
					BD7->BD7_ACCCLI := nAcrescimo
				Endif
                     
				If lBD7_FATMUL
					BD7->BD7_FATMUL := aBloq[nAux,5,nInd,6]
				Endif
                     
				If lBD7_CONSFT .And. Len(aBloq[nAux]) > 13
					BD7->BD7_CONSFT := aBloq[nAux,14]
				Endif
              	                                                     
				If lBD7_REFTDE .And. Len(aBloq[nAux]) >= 9
					BD7->BD7_REFTDE := aBloq[nAux,9]
				Endif
       
				If lBD7_REFTDE .And. AllTrim(BD7->BD7_CODUNM) $ GetNewPar("MV_PLSCAUX","AUX")
					BD7->BD7_REFTDE := round(BD7->BD7_COEFUT/100*(nQtdCH),2)
				Endif
                     
				If lBD7_REFTDE .And. AllTrim(BD7->BD7_CODUNM) $ GetNewPar("MV_PLSCRCC","RCC")
					BD7->BD7_REFTDE := aBloq[nAux,9]
				Endif
              
				If lBD7_REFTDE .And. AllTrim(BD7->BD7_CODUNM) $ GetNewPar("MV_PLSCPA","PA")
					BD7->BD7_REFTDE := aBloq[nAux,5,nInd,1]
				Endif
              
				If lBD7_REFTDE .And. AllTrim(BD7->BD7_CODUNM) $ "PPM"//nao necessario criar mais um parametro no sistema
					BD7->BD7_REFTDE := aBloq[nAux,5,nInd,1]
				Endif
              
				If lBD7_TIPEVE
					BD7->BD7_TIPEVE := If(BAU->BAU_COPCRE=="1","1","2")
				Endif
                     
				If lBD7_VTXPCT .And. Len(aBloq[nAux,5,nInd]) >= 8
					BD7->BD7_VTXPCT := Round( (aBloq[nAux,5,nInd,8]*nPrTxPag)/100 ,2 )
				Endif

				If lBD7_PRTXPG
					BD7->BD7_PRTXPG := nPrTxPag
				Endif
              
				If lBD7_VLTXPG .And. lBD7_VTXPCT .And. lBD7_VTXPAP
					If     BD7->BD7_VLRAPR == 0
						BD7->BD7_VLTXPG := BD7->BD7_VTXPCT //A taxa e o calculado...
					ElseIf BD7->BD7_VLRMAN == BD7->BD7_VLRPAG
						If lBD7_VTXPAP
							If Empty(BD6->BD6_SEQIMP)  // Verifica se trata de PTU
								BD7->BD7_VLTXPG := round(BD7->BD7_VTXPAP*BD6->BD6_QTDPRO,2) // a taxa e a taxa do apresentado por ser igual...
							Else
								BD7->BD7_VLTXPG := round(BD7->BD7_VTXPAP,2) // a taxa e a taxa do apresentado por ser igual...
							EndIf
						Endif
					Else
						BD7->BD7_VLTXPG := BD7->BD7_VTXPCT //a taxa e do calculado porque foi pago por ele...
					Endif
				Endif
              //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
              //Ё Quando for no item o apresentado eu devo acumular o valor total...  Ё
              //| Esta linha foi comentada pois na suinte situacao ocorria o problema:Ё
              //| VlrApr = 337 , VlrCont = 441 - 105(bloq no bd7) = 336					  Ё
              //| O sistema nao glosava 1 real													  Ё
              //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
                            
				nTTVlrCBl += nVlrCon
				nTTVlrMBl += nVlrMan
              
				BD7->(MsUnLock())
			EndIf
		EndIf
	Next
Next
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Nova implementacao em 07-06-2004                                    Ё
//Ё                                                                     Ё
//Ё Abrir os lancamentos do doppler ...                                 Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ! Empty(BD6->BD6_PROREL)

	nOrdBD6   := BD6->(IndexOrd())
	nRecBD6   := BD6->(Recno())
	cSequen   := BD6->BD6_SEQUEN
	cOldCodPro:= BD6->BD6_CODPRO
	nPercCalc := BD6->BD6_PRPRRL

	lCalcDop  := .F.

	BD7->(DbSetOrder(1))
	If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
		While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
				xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
                                      
			If Alltrim(BD7->BD7_CODUNM) $ "DOP"
				lCalcDop := .T.
				Exit
			Endif
            
			BD7->(DbSkip())
		EndDo
	EndIf

	If lBD6_SEQREL
		cChaveAnt := BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQREL+BD6_CDPDRC+BD6_PROREL)
		BD6->(DbSetOrder(1))//BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV + BD6_SEQUEN + BD6_CODPAD + BD6_CODPRO
	Else
		cChaveAnt := BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_CDPDRC+BD6_PROREL)
		BD6->(DbSetOrder(6))//BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV + BD6_CODPAD + BD6_CODPRO
	EndIf
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Verifica se acha o procedimento relacionado						   Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lCalcDop
   
		cChaveAntI := BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_CDPDRC+BD6_PROREL)
		If BD6->( MsSeek(xFilial("BD6")+cChaveAnt) )
			lFindBD6 := .T.
		Else
			cONout("Procedimento Relacionado nЦo encontrado - ["+cChaveAnt+"]")
	   		
			BD6->(DbSetOrder(6))//BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV + BD6_CODPAD + BD6_CODPRO
			If BD6->( MsSeek(xFilial("BD6")+cChaveAntI) )
				lFindBD6 := .T.
			Else
				cONout("Procedimento Relacionado nЦo encontrado - ["+cChaveAntI+"]")
		   		
				BD6->( DbGoTo(nRecBD6) )
				BD6->( DbSetOrder(nOrdBD6) )
			EndIf
		EndIf
	EndIf
   
	If lCalcDop .And. lFindBD6
      //Recalcula nVlrTot
		BD7->(DbSetOrder(1))
		If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))

			nVlrTot := 0.00

			While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
					xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
      
				If ! (Alltrim(BD7->BD7_CODUNM) $ cMVPLSUNCD)
					nVlrTot += (BD7->BD7_VLRPAG*nPercCalc)/100
				Endif
               
				BD7->(DbSkip())
			EndDo
         
		EndIf

		BD7->(DbSetOrder(1))
		If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))

			While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
					xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
      
				If ! (Alltrim(BD7->BD7_CODUNM) $ cMVPLSUNCD)
					nRecBD7   := BD7->(Recno())
					aRegsSalv := {}
					nVlrPagSlv:= round((BD7->BD7_VLRPAG*nPercCalc)/100,2)
               
					For nAux := 1 To Len(aStrucBD7)
						aadd(aRegsSalv,{"BD7->"+aStrucBD7[nAux,1],&("BD7->"+aStrucBD7[nAux,1])})
					Next
               
					BD7->(RecLock("BD7",.T.))
					For nAux := 1 To Len(aRegsSalv)
						&(aRegsSalv[nAux,1]) := aRegsSalv[nAux,2]
					Next
					BD7->BD7_FILIAL := xFilial("BD7")
					BD7->BD7_CODOPE := BD6->BD6_CODOPE
					BD7->BD7_CODLDP := BD6->BD6_CODLDP
					BD7->BD7_CODPEG := BD6->BD6_CODPEG
					BD7->BD7_NUMERO := BD6->BD6_NUMERO
					BD7->BD7_SEQUEN := cSequen
					BD7->BD7_ORIMOV := BD6->BD6_ORIMOV
					BD7->BD7_VLRPAG := nVlrPagSlv
					BD7->BD7_CODPRO := cOldCodPro
					BD7->BD7_PERCEN := round((nVlrPagSlv*100)/nVlrTot,2)
					BD7->BD7_VLRMAN := round((BD7->BD7_VLRMAN*nPercCalc)/100,2)
					BD7->BD7_VLRBPR := round((BD7->BD7_VLRBPR*nPercCalc)/100,2)
					BD7->(MsUnLock())
               
					BD7->(DbGoTo(nRecBD7))
				EndIf

				BD7->(DbSkip())
			EndDo
		EndIf

		BD6->(DbGoTo(nRecBD6))
		BD6->(DbSetOrder(nOrdBD6))

		BD7->(DbSetOrder(1))
		If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))

			nTTVlrCon := 0
			nTTVlrMan := 0
			nTTVlrPag := 0

			While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
					xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
                                      
				If Alltrim(BD7->BD7_CODUNM) $ "DOP"
					BD7->(RecLock("BD7",.F.))
					BD7->(DbDelete())
					BD7->(MsUnLock())
				Else
					nTTVlrPag += BD7->BD7_VLRPAG
					nTTVlrCon += BD7->BD7_VLRBPR
					nTTVlrMan += BD7->BD7_VLRMAN
				EndIf
         
				BD7->(DbSkip())
			EndDo
		EndIf
	EndIf
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Trata o valor apresentado no subitem...                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
If cTipGlo == "1" .And. BD6->BD6_VLRAPR > 0
	nVlrTotApr := round(BD6->BD6_VLRAPR*nQtdAprRea,2)
	nVlrApr    := round(BD6->BD6_VLRAPR*nQtdAprRea,2)
	nVlrCon    := nTTVlrCon
	nVlrMan    := nTTVlrMan
	nVlrGlo    := 0
	lExit      := .F.
	lAprMai    := .F.
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Se o sistema bloqueou todas as unidades o valor contratado fica 0   Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  nVlrCon == 0 .and. nVlrApr <> 0
		If nVlrApr <= nTTVlrCBl
			nVlrMan := nVlrApr
			nVlrPag := nVlrApr
		Else
			nVlrMan := nVlrApr
			nVlrPag := nTTVlrCBl
			nVlrGlo := Round(nVlrApr,2)-Round(nTTVlrCBl,2)
		EndIf
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Se o valor apresentado ja eh igual ao que estou pagando			   Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	ElseIf nVlrApr == nVlrCon .and. nVlrApr == nTTVlrPag
		lExit := .T.
	Else
   		
   		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se o campo BAU_TPCALC estiver vazio ou com o valor 1, serА pago o menor ValorЁ
		//  Se o campo BAU_TPCALC estiver Com o valor 2, sera pago o valor contratado    Ё
		//  Se o campo BAU_TPCALC estiver Com o valor 3, sera pago o valor apresentado   Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   		//
   		// INICIO
   		//
		If lRecGlo //Se for recurso de glosa nЦo usa a regra desse campo. Pq no recurso de glosa o valor
   						// a ser pago jА foi acertado entre operadora e prestador
   			
			nVlrMan := nVlrApr
			nVlrPag := nVlrApr
		
		Else
			If BAU->(FieldPos("BAU_TPCALC")) > 0
				If BAU->BAU_TPCALC $ "'', 1"
					If nVlrApr < nVlrCon
						If Empty(BD6->BD6_SEQIMP)  // Verifica se trata de PTU
							nVlrMan := nVlrApr
							nVlrPag := nVlrApr-nVlrGlo
						Else
							nVlrMan := nVlrApr
							nVlrPag := nVlrApr
						EndIf
				    	  
				   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   //Ё Se o valor apresentado for maior q/ o contratado gloso a diferenca..Ё
				   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					ElseIf nVlrApr > nVlrCon .AND. !lRecGlo
						nVlrMan := nVlrApr
						nVlrPag := nVlrCon
						nVlrGlo := Round(nVlrApr,2)-Round(nVlrCon,2)
						lAprMai := .T.
					Endif
				
				ElseIf BAU->BAU_TPCALC $ "2"
					nVlrMan := nVlrApr
					nVlrPag := nVlrCon
					nVlrGlo := 0
		          
				ElseIf BAU->BAU_TPCALC $ "3"
		          
					If Empty(BD6->BD6_SEQIMP)  // Verifica se trata de PTU
						nVlrMan := nVlrApr
						nVlrPag := nVlrApr-nVlrGlo
					Else
						nVlrMan := nVlrApr
						nVlrPag := nVlrApr
					EndIf
				EndIf
			Else
		   		
				If nVlrApr < nVlrCon
					If Empty(BD6->BD6_SEQIMP)  // Verifica se trata de PTU
						nVlrMan := nVlrApr
						nVlrPag := nVlrApr-nVlrGlo
					Else
						nVlrMan := nVlrApr
						nVlrPag := nVlrApr
					EndIf
			    	  
				   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   //Ё Se o valor apresentado for maior q/ o contratado gloso a diferenca..Ё
				   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				ElseIf (nVlrApr > nVlrCon) .AND. !lRecGlo
					nVlrMan := nVlrApr
					nVlrPag := nVlrCon
					nVlrGlo := Round(nVlrApr,2)-Round(nVlrCon,2)
					lAprMai := .T.
				Endif
			EndIf
		EndIf
	   //
	   //FIM
	   //      
	EndIf
	           
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Le todos os BD7 de novo atualizando o valor de acordo com o apresen.Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nTotGlo := 0
	nRecBD7 := 0
	nTotPag := 0
	nTotMan := 0
	BD7->(DbSetOrder(1))
	If !lExit .And. BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
		While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
				xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
      		 //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		     //ЁAtencao,                                                             |
   			 //| antes de alterar esta ordem deve-se contactar o Daher, pto critico	 |
   			 //| do sistema.														 |
             //| O BD7 que esta bloqueado, que estiver no aBloq, deve ser mantido	 |
             //| inerte, nunca se deve mexe nele !!!                                 |
   			 //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

			If !(( BD7->BD7_BLOPAG == "1" ) .And. ( !lBD6_ENVCON .Or. ( lBD6_ENVCON .And. BD6->BD6_ENVCON $ " ,0" )))
				BD7->(RecLock("BD7",.F.))
	             
				nSlvMan := BD7->BD7_VLRMAN
				BD7->BD7_VLRMAN := round((nVlrMan*BD7->BD7_PERCEN)/100,2)
				If abs(nSlvMan - BD7->BD7_VLRMAN) > 0 .and. abs(nSlvMan - BD7->BD7_VLRMAN) <= nPercDifa .and. lAprMai
					BD7->BD7_VLRMAN := nSlvMan
				Endif
	             
				nSlvPag := BD7->BD7_VLRPAG
				BD7->BD7_VLRPAG := round((nVlrPag*BD7->BD7_PERCEN)/100,2)
				If abs(nSlvPag - BD7->BD7_VLRPAG) > 0 .and. abs(nSlvPag - BD7->BD7_VLRPAG) <= nPercDifa .and. lAprMai
					BD7->BD7_VLRPAG := nSlvPag
				Endif
	             
				nSlvGlo := BD7->BD7_VLRGLO
				BD7->BD7_VLRGLO := Round( (nVlrGlo*BD7->BD7_PERCEN)/100,2 )
				If lAprMai
					BD7->BD7_VLRGLO := BD7->BD7_VLRMAN - BD7->BD7_VLRPAG
				Endif
	             	             
				BD7->(MsUnLock())
	             
				nTotGlo   += BD7->BD7_VLRGLO
				nTotPag   += BD7->BD7_VLRPAG
				nTotMan   += BD7->BD7_VLRMAN
             
				nTTVlrGlo += BD7->BD7_VLRGLO
				nRecBD7   := BD7->(Recno())
			Endif
                
			BD7->(DbSkip())
		Enddo
	Endif
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Tratamento de erros de arredondamento							   Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If nTotGlo/nVlrGlo <> 1  .and. nTotGlo/nVlrGlo <> 0 .and. nRecBD7 <> 0
		BD7->(DbGoTo(nRecBD7))
		If nTotGlo > nVlrGlo
			BD7->(RecLock("BD7",.F.))
			BD7->BD7_VLRGLO	-= (nTotGlo - nVlrGlo)
			nTTVlrGlo		-= (nTotGlo - nVlrGlo)
			nTotGlo		    -= (nTotGlo - nVlrGlo)
			BD7->(MsUnLock())
		Else
			BD7->(RecLock("BD7",.F.))
			BD7->BD7_VLRGLO	+= (nVlrGlo - nTotGlo)
			nTTVlrGlo		+= (nVlrGlo - nTotGlo)
			nTotGlo		    += (nVlrGlo - nTotGlo)
			BD7->(MsUnLock())
		Endif
	Endif
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Tratamento de erros de arredondamento							   Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If nTotPag/nVlrPag <> 1 .and. nTotPag/nVlrPag <> 0 .and. nRecBD7 <> 0
		BD7->(DbGoTo(nRecBD7))
		If nTotPag > nVlrPag
			BD7->( RecLock("BD7",.F.) )
			BD7->BD7_VLRPAG	-= (nTotPag - nVlrPag)
			nTotPag			-= (nTotPag - nVlrPag)
			BD7->( MsUnLock() )
		Else
			BD7->( RecLock("BD7",.F.) )
			BD7->BD7_VLRPAG	+= (nVlrPag - nTotPag)
			nTotPag			+= (nVlrPag - nTotPag)
			BD7->( MsUnLock() )
		Endif
	Endif
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Tratamento de erros de arredondamento							   Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If nTotMan/nVlrMan <> 1 .and. nTotMan/nVlrMan <> 0 .and. nRecBD7 <> 0
		BD7->(DbGoTo(nRecBD7))
		If nTotMan > nVlrMan
			BD7->(RecLock("BD7",.F.))
			BD7->BD7_VLRMAN -= (nTotMan - nVlrMan)
			nTotMan         -= (nTotMan - nVlrMan)
			BD7->(MsUnLock())
		Else
			BD7->(RecLock("BD7",.F.))
			BD7->BD7_VLRMAN += (nVlrMan - nTotMan)
			nTotMan         += (nVlrMan - nTotMan)
			BD7->(MsUnLock())
		Endif
	Endif
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Tratamento de erros de arredondamento							   Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
	If nVlrGlo > 0 .and. nTotGlo == 0 .and. lAprMai .and. nRecBD7 <> 0  //se teve glosa, mais o sistema nЦo conseguiu arrendondar
		BD7->(DbGoTo(nRecBD7))
		BD7->(RecLock("BD7",.F.))
		BD7->BD7_VLRGLO += nVlrGlo
		nTotGlo := nVlrGlo
		BD7->(MsUnLock())
	Endif
   
Endif 
		
If Len(aAux) == 0 .And. Len(aBloq) == 0  //p casos de tempo cirurgico
   BD7->(DbSetOrder(1))
   If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
      BD7->(RecLock("BD7",.F.))
		BD7->BD7_PERCEN := 100
      BD7->(MsUnLock())    
      nSomaPerc := 100
   Endif
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Veja se houve glosa...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nTTVlrGlo > 0 .And. (nTTVlrPag+nTTVlrGlo > nTTVlrCon) .And. ( !GetNewPar("MV_PLSDTPG",.F.) .Or. BD6->BD6_LIBERA <> '1' )
   //MV_PLSRGVA - Regra de glosa de valor apresentado
   //conteudo '1' (padrao) - Glosa considerando subitem a subitem, o apresentado do subitem deve bater com o 
   //                        valor contratado.
   //         '2'          - Somente glosa caso a soma dos valores apresentados seja maior que o contratado

   If GetNewPar("MV_PLSRGVA","1") == "1" 
      lGlosaApr := .T. //Glosa em funcao do valor apresentado ser diferente a nivel de BD7 X BD7
   Else
      lGlosaApr := ( nVlrTotApr <> nTTVlrPag ) //Somente glosa se o total apresentado for diferente do contratado
   Endif

   If lGlosaApr
      cTipGloPro := GetNewPar("MV_PLSTPGV","")
      If Empty(cTipGloPro) //Nao foi criado o parametro, obedece o padrao que seria habilitar ou nao (campo BCT_ATIVO) a critica
         lGlosaApr := PLSPOSGLO(PLSINTPAD(),__aCdCri049[1],__aCdCri049[2],cLocalExec) .And. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri049[1]} )
      Else
         lGlosaApr := BR8->BR8_TPPROC$cTipGloPro                              
         PLSPOSGLO(PLSINTPAD(),__aCdCri049[1],__aCdCri049[2],cLocalExec)
      Endif   
      
      If lGlosaApr
         aadd(aCri[2],{__aCdCri049[1],PLSBCTDESC()			,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
         aadd(aCri[2],{""   ,STR0041                 		,str(nTTVlrCon,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Valor Contratado"
         aadd(aCri[2],{""   ,STR0042+" + "+STR0043     	,str(nTTVlrPag+nTTVlrGlo,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Valor Informado/Apresentado"###"Valor Contratado (caso nao seja apresentado nenhum valor para o subitem)"
         aadd(aCri[2],{""   ,STR0044+"                  "	,str(nTTVlrGlo,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Diferenca"
         lFlag := .T.
      Else              
      	 //cria o bdx sem que a guia vА para anlaise de glosas
      	 aBDXSeAnGl[1] := .F.
      	 aadd(aBDXSeAnGl[2],{__aCdCri049[1],PLSBCTDESC()			,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
         aadd(aBDXSeAnGl[2],{""   ,STR0041                 			,str(nTTVlrCon,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Valor Contratado"
         aadd(aBDXSeAnGl[2],{""   ,STR0042+" + "+STR0043   		,str(nTTVlrPag+nTTVlrGlo,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Valor Informado/Apresentado"###"Valor Contratado (caso nao seja apresentado nenhum valor para o subitem)"
         aadd(aBDXSeAnGl[2],{""   ,STR0044+"                  "    ,str(nTTVlrGlo,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Diferenca"
      Endif   
   Endif   
Endif                        

If lPagAlgum .And. round(nsomaperc,2) <> 100 .And. Len(aAux) > 0 .and. nsomaperc > 0//teve valor a cobrar mais % nao somou 100%
   PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec)
   aadd(aCri[2],{__aCdCri032[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
   aadd(aCri[2],{""   ,STR0045                 ,str(nSomaPerc,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Soma dos percentuais nos subitens para este evento OU nao foi possivel valorizar o pagamento"
   lFlag := .T.
Endif

If ( nQtdApr > 0 ) .And. ( nQtdApr > nQtdPro ) .And. ( PLSPOSGLO(PLSINTPAD(),__aCdCri087[1],__aCdCri087[2],cLocalExec) .And. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri087[1]} ) )
   aadd(aCri[2],{__aCdCri087[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
   aadd(aCri[2],{""   ,STR0046                 ,str(nQtdPro,7,2),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Quantidade Contratada/Autorizada"
   aadd(aCri[2],{""   ,STR0047     ,str(nQtdApr,7,2),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Quantidade Informada/Cobrada"
   aadd(aCri[2],{""   ,STR0044+"                  "     ,str(nQtdApr-nQtdPro,7,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Diferenca"
   lFlag := .T.
Endif

If ( ! Empty(cMatCob) ) .And. ( ! cMatCob $ cMatrUsr+cMatAnt ) .And. ( PLSPOSGLO(PLSINTPAD(),__aCdCri088[1],__aCdCri088[2],cLocalExec) .And. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri088[1]} ) )
   aadd(aCri[2],{__aCdCri088[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
   aadd(aCri[2],{""   ,STR0048                 ,cMatrUsr+" - "+cNomUsr,"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Usuario autorizado"
   If ! Empty(cMatAnt)
      aadd(aCri[2],{""   ,STR0049+"    "                 ,cMatAnt,"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Matric. Antiga"
   Endif   
   aadd(aCri[2],{""   ,STR0050     ,cMatCob+" - "+cNomCob,"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Usuario cobrado"
   lFlag := .T.
Endif

If ( ! Empty(dDatCob) ) .And. ( dDatCob <> dDatPro ) .And. ( PLSPOSGLO(PLSINTPAD(),__aCdCri089[1],__aCdCri089[2],cLocalExec,"0") .And. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri089[1]} ) )
   aadd(aCri[2],{__aCdCri089[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
   aadd(aCri[2],{""   ,STR0051                 ,dtoc(dDatPro),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Data autorizada"
   aadd(aCri[2],{""   ,STR0052     ,dtoc(dDatCob),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Data cobrada"
   lFlag := .T.
Endif 

If ( ! Empty(cHorCob) ) .And. ( cHorCob <> cHorPro ) .And. ( PLSPOSGLO(PLSINTPAD(),__aCdCri089[1],__aCdCri089[2],cLocalExec,"0") .And. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri089[1]} ) )
   aadd(aCri[2],{__aCdCri089[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
   aadd(aCri[2],{""   ,STR0053                 ,cHorPro,"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Hora autorizada"
   aadd(aCri[2],{""   ,STR0054     ,cHorCob,"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Hora cobrada"
   lFlag := .T.
Endif
                                     
If PlQuatroCasas(aCampBD6,"BD6")                                                                                                   
   PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec,"0")
   aadd(aCri[2],{__aCdCri032[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
   aadd(aCri[2],{""   ,STR0055                 ,"","","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Campos do BD6 preenchidos com quatro casas decimais."
   lFlag := .T.
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ponto de Entrada para gerar/manipular BD7                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
If ExistBlock("PLGERBD7")
   ExecBlock("PLGERBD7",.F.,.F.,{BD6 ->(Recno())})
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё busca o valor liquido do pagamento ja considerando desconto/glosa/etc    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BD7->(DbSetOrder(1))
If BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
   While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
                                  xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)      

         If BD7->BD7_BLOPAG <> "1" //Se nao foi bloqueado
            nVlrPagLiq += BD7->BD7_VLRPAG
		 Endif

         If lBD6_ENVCON .And. BD6->BD6_BLOPAG == "1" .And. BD6->BD6_ENVCON == "1" .and. BD7->BD7_BLOPAG == "1" .and. !empty(BD7->BD7_MOTBLO)
				aadd(aCri[2],{BD7->BD7_MOTBLO,BD7->BD7_CODUNM+" - "+BD7->BD7_DESBLO,"",'','',BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
				lFlag      := .T.
				lBloPagBD6 := .T.   
		Endif
		
         If lBD7_VLTXPG
			nVlrTxPg += BD7->BD7_VLTXPG
		 Endif   
         		 
		 If PlQuatroCasas(aCampBD7,"BD7") 
		 	PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec,"0")
   			aadd(aCri[2],{__aCdCri032[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
   			aadd(aCri[2],{""   ,STR0056                 ,"","","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Campos do BD7 preenchidos com quatro casas decimais."
   			lFlag := .T.
         Endif
   BD7->(DbSkip())
   Enddo
Endif
         
If lFlag
   lRet := .F. //Houve pelo menos 1 critica...
Endif   
                                                                  
Return({lRet,aCri[2],nVlrPagLiq,nVlrTxPg})
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLS720IBD7Ё Autor Ё Tulio Cesar           Ё Data Ё 13.02.03 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Grava os subitens das guias...                             Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLS720IBD7(cPacote,nVlrInfA,cCodPad,cCodPro,cCodTab,cCodInt,cCodRDA,cRegExe,cSigExe,cEstExe,;
                    cCodPrfExe,cCodEsp,cCodLoc,cTipo,cSequen,cOriMov,cTipoGuia,dDatPro,__aNiveis,aCompo,;
                    aUniAti,oBrwComp,lCompara,cUnCompara,cCodpla,aMatCom,aPartic,aTipPart,lHonor,dDatAcat,aCompo)
                    
Local aArea      	:= GetArea()
LOCAL lFoundBD7  	:= .F.                         	
LOCAL lNovo      	:= .T.                     
LOCAL lPagarItem 	:= .T.
LOCAL lBlocAte		:= .F.
LOCAL lCorpoCli  	:= IF(Empty(cRegExe),.F.,.T.)
LOCAL nInd  	 	:= 0
LOCAL nPos       	:= 0
LOCAL nPos2 	 	:= 0             
LOCAL nPos3		 	:= 0
LOCAL nLinCols	 	:= 0
LOCAL nNiveis    	:= 0 
LOCAL nForUnd	 	:= 0
LOCAL nPosPart		:= 0
LOCAL nI		 	:= 0                  
LOCAL nK			:= 1
LOCAL nJ			:= 1
LOCAL nRegBAU    	:= BAU->(Recno())
LOCAL nOrdBAU    	:= BAU->(IndexOrd())
LOCAL nRegBR8    	:= BR8->(Recno())
LOCAL nOrdBR8    	:= BR8->(IndexOrd())
LOCAL cNoSeApli		:= GetNewPar("MV_PLSNAPL","O")
LOCAL cCodEspExe 	:= ""
LOCAL cSQL		 	:= ""
LOCAL cTipoCorpo 	:= ""
LOCAL cChave     	:= ""                        
LOCAL cProBD7Ori 	:= ""                             
LOCAL cCodUnd    	:= ""                                                  
LOCAL cCodPrfSol 	:= ""
LOCAL cNomPrfExe 	:= ""
LOCAL cNameBZB   	:= RetSQLName("BZB")
LOCAL cFilialBZB 	:= xFilial("BZB")
LOCAL cCodRdaOri 	:= cCodRda
LOCAL cLocal 	 	:= If (Len(cCodLoc) = 6 ,Subs(cCodLoc,4,3),"")
LOCAL aRetEspec	 	:= {}
LOCAL aUnidsProp 	:= {}
LOCAL aRdas      	:= {}
LOCAL aRetUnd    	:= {}
LOCAL aPosSeq	 	:= {}
LOCAL bRest      	:= { || BAU->(DbSetOrder(nOrdBAU)), BAU->(DbGoTo(nRegBAU)) }
LOCAL bRest2     	:= { || BR8->(DbSetOrder(nOrdBR8)), BR8->(DbGoTo(nRegBR8)) }
LOCAL cGrpEmpInt 	:= GetNewPar("MV_PLSGEIN","0050")
LOCAL lBD6_SEQIMP   := BD6->(FieldPos("BD6_SEQIMP")) > 0
LOCAL lBD6_BLOPAG   := BD6->(FieldPos("BD6_BLOPAG")) > 0
LOCAL lBD7_BLOPAG   := BD7->(FieldPos("BD7_BLOPAG")) > 0
LOCAL lBD7_SEQIMP   := BD7->(FieldPos("BD7_SEQIMP")) > 0
LOCAL lBD7_PERPRO   := BD7->(FieldPos("BD7_PERPRO")) > 0
LOCAL lBD7_LOTGUI   := BD7->(FieldPos("BD7_LOTGUI")) > 0
LOCAL lBD7_CLAINS   := BD7->(FieldPos("BD7_CLAINS")) > 0
LOCAL lBD7_NOMUSR   := BD7->(FieldPos("BD7_NOMUSR")) > 0 
LOCAL lBD7_ESPSOL   := BD7->(FieldPos("BD7_ESPSOL")) > 0
LOCAL lBD7_ESPEXE   := BD7->(FieldPos("BD7_ESPEXE")) > 0  
LOCAL lBD7_PROBD7   := BD7->(FieldPos("BD7_PROBD7")) > 0
LOCAL lBD7_TIPGUI   := BD7->(FieldPos("BD7_TIPGUI")) > 0
LOCAL lBD7_UNITDE   := BD7->(FieldPos("BD7_UNITDE")) > 0
LOCAL lBD7_CONMFT   := BD7->(FieldPos("BD7_CONMFT")) > 0
LOCAL lBD7_CONSFT   := BD7->(FieldPos("BD7_CONSFT")) > 0
LOCAL lBD7_REFTDE   := BD7->(FieldPos("BD7_REFTDE")) > 0
LOCAL lBD7_PROCCI   := BD7->(FieldPos("BD7_PROCCI")) > 0 
LOCAL lBD7_CONEMP   := BD7->(FieldPos("BD7_CONEMP")) > 0
LOCAL lBD7_SUBCON   := BD7->(FieldPos("BD7_SUBCON")) > 0
LOCAL lBD7_VERSUB   := BD7->(FieldPos("BD7_VERSUB")) > 0
LOCAL lBD7_VERCON   := BD7->(FieldPos("BD7_VERCON")) > 0
LOCAL lBD7_DTDIG1   := BD7->(FieldPos("BD7_DTDIG1")) > 0 
LOCAL lBD7_SALDO    := BD7->(FieldPos("BD7_SALDO")) > 0
LOCAL lBQC_CLAINS   := BQC->(FieldPos("BQC_CLAINS")) > 0
LOCAL aDadUsr       := PLSGETUSR()    
LOCAL 	aUnidades := {"COP","COR","UCO","FIL","DOP","CRR","INC","TCR","VDI","VMD","VMT","VTX","REA"}
DEFAULT cTipo 	   	:= "1" 	//1 - Atualizar na Base
                     		//2 - Atualizar na getdados 
                     		//3 - Retornar matriz com aRdas
                     		//4 - Gravar na B47 e retornar o aRdas
DEFAULT cSequen    	:= ""
DEFAULT __aNiveis  	:= PLSESPNIV(cCodPad)  
DEFAULT aCompo     	:= PLSCOMEVE(cCodTab,cCodPad,cCodPro,cCodInt,dDatPro,cTipoGuia,,,,,,,,aPartic)// Caso esse array venha preenchi И devido o  MV_PLCAAUX esta com valor 3 para tratamento de distribuicao de auxiliares nos procedimentos
DEFAULT aUniAti    	:= {}
DEFAULT oBrwComp   	:= nil
DEFAULT lCompara   	:= .F.
DEFAULT cUnCompara 	:= ""                  
DEFAULT cCodPla    	:= ""                 
DEFAULT aMatCom		:= {} 
DEFAULT aPartic		:= {}//participacao que o cara mandou na guia   
DEFAULT aTipPart	:= If(FindFunction('PlRConTPA'),PlRConTPA(),{})
DEFAULT lHonor		:= .F.                                         
DEFAULT dDatAcat	:= dDataBase
nHorIn2 := Seconds()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pega o codigo do profissional solicitante								 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cTipoGuia == '03,05' .And. Type("M->BE4_CDPFSO") == "C"
	cCodPrfSol := M->BE4_CDPFSO
	cNomPrfExe := M->BE4_NOMEXE
ElseIf Type("M->BD5_CDPFSO") == "C"         
	cCodPrfSol := M->BD5_CDPFSO
	cNomPrfExe := M->BD5_NOMEXE
EndIf

cCodLoc := Subs(cCodLoc,1,3)        
nNiveis := (__aNiveis[1]+1) 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento para o Local, para evitar erro, pois o codloc pode vir com 3 posiУes apenas   Ё  
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

If Empty(cLocal)
	BB8->(DbSetOrder(1))	//BB8_FILIAL + BB8_CODIGO + BB8_CODINT + BB8_CODLOC + BB8_LOCAL
	If BB8->( MsSeek(xFilial("BB8")+cCodRda+cCodInt+cCodLoc) )
		cLocal := BB8->BB8_LOCAL
	Endif
Endif	            

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se for informa o corpo clinico trato o desmenbrado...                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lCorpoCli
	BC1->(DbSetOrder(1))//BC1_FILIAL, BC1_CODIGO, BC1_CODLOC, BC1_CODESP, BC1_CODPRF
	If ! BC1->(MsSeek(xFilial("BC1")+cCodRDA+cCodLoc+cCodEsp+cCodPrfExe)).or. (BC1->(Fieldpos('BC1_CONSDV')) > 0 .and. BC1->BC1_CONSDV<>'1'.and. IsInCallStack("PLSA973"))
		lCorpoCli := .F.
	Else
		If BC1->(FieldPos("BC1_DATBLO")) > 0
			If Empty(BC1->BC1_DATBLO) .Or. BC1->BC1_DATBLO > dDatPro
				cTipoCorpo := BC1->BC1_TIPLAN
			Endif
		Else
			cTipoCorpo := BC1->BC1_TIPLAN
		EndIf
		
		BZB->(DbSetOrder(1))
		If BZB->(MsSeek(xFilial("BZB")+cCodRDA+cCodInt+cCodLoc))
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Checa na RDA X Especialidade X Local Atendimento X Procedimento          Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			For nInd := 1 To nNiveis
				
				cSQL := "SELECT BZB_CODUNI, BZB_STATUS FROM "+cNameBZB+" WHERE "
				cSQL += "BZB_FILIAL = '"+cFilialBZB+"' AND "
				cSQL += "BZB_CODIGO = '"+cCodRDA+"' AND "
				cSQL += "BZB_CODINT = '"+cCodInt+"' AND "
				cSQL += "BZB_CODLOC = '"+cCodLoc+"' AND "
				cSQL += "BZB_CODESP = '"+cCodEsp+"' AND "
				cSQL += "BZB_CODTAB = '"+cCodTab+"' AND "
				
				If nInd == 1
					cSQL += "BZB_CODOPC = '"+AllTrim(cCodPro)+"' AND "
				Else
					cSQL += "BZB_CDNV0"+StrZero(nInd-1,1)+" = '"+Subs(cCodPro,__aNiveis[2,(nInd-1),1],__aNiveis[2,(nInd-1),2])+"' AND "
					cSQL += "BZB_NIVEL = '"+__aNiveis[2,(nInd-1),3]+"' AND "
				Endif
				
				cSQL +=  cNameBZB+".D_E_L_E_T_ = ''"
				
				PLSQuery(cSQL,"PLS720IBD7")
				
				While ! PLS720IBD7->(Eof())
					aadd(aUnidsProp,{PLS720IBD7->BZB_CODUNI,PLS720IBD7->BZB_STATUS})
					PLS720IBD7->(DbSkip())
				Enddo
				
				PLS720IBD7->(DbCloseArea())
				RestArea(aArea)
			Next
		Endif
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Checa agora na RDA X Local de Atendimento                                Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		BZA->(DbSetOrder(1))
		If BZA->(MsSeek(xFilial("BZA")+cCodRDA+cCodInt+cCodLoc))
			While ! BZA->(Eof()) .And. BZA->(BZA_FILIAL+BZA_CODIGO+BZA_CODINT+BZA_CODLOC) == ;
				xFilial("BZA")+cCodRDA+cCodInt+cCodLoc
				
				nPos := Ascan(aUnidsProp,{|x| x[1] == BZA->BZA_CODUNI })
				
				If nPos > 0
					If BZA->BZA_STATUS == "1" .And. aUnidsProp[nPos,2] == "0"
						aUnidsProp[nPos,2] := "0"
					Endif
				Else
					aadd(aUnidsProp,{BZA->BZA_CODUNI,BZA->BZA_STATUS})
				Endif
				
				BZA->(DbSkip())
			Enddo
		Endif
	Endif
Endif   

If     cTipo == "1"
	
       lPagarItem := PLSPRRDAP(BD6->BD6_CODRDA,BD6->BD6_OPERDA,BD6->BD6_CODLOC,BD6->BD6_CODESP,BD6->BD6_CODPLA,BD6->BD6_CODPAD,BD6->BD6_CODPRO)       


ElseIf cTipo == "2"
	
       If cTipoGuia $ "01,02,06,10"
          lPagarItem := PLSPRRDAP(BCI->BCI_CODRDA,BCI->BCI_CODOPE,M->BD5_CODLOC,M->BD5_CODESP,;
          						  IIF(cPaisLoc=="BRA",BA3->BA3_CODPLA,IIF(!Empty(cCodPLa),cCodPLa,BD6->BD6_CODPLA)),;
          						  BD6->BD6_CODPAD,BD6->BD6_CODPRO)       
       Else
          lPagarItem := PLSPRRDAP(BCI->BCI_CODRDA,BCI->BCI_CODOPE,M->BE4_CODLOC,M->BE4_CODESP,;
          						  IIF(cPaisLoc=="BRA",BA3->BA3_CODPLA,IIF(!Empty(cCodPLa),cCodPLa,BD6->BD6_CODPLA)),;
          						  BD6->BD6_CODPAD,BD6->BD6_CODPRO)              
       Endif                  
             
Else
       lPagarItem := .T.
Endif        
cDesEspBD7 := BAQ->(Posicione("BAQ",1,xFilial("BAQ")+BD6->(BD6_OPERDA+BD6_CODESP),"BAQ_DESCRI"))
BR8->(DbSetOrder(1)) 
BR8->(MsSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO)))
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Composicao do procedimento												
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
For nInd := 1 To Len(aCompo)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Se nao tiver no array nao gravar participacao
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	nPosPart := 0
	nJ:= 0
	//la embaixo quando И honorario o sistema exclui o apartic
	If lHonor .and. Len(aPartic) == 0
        loop
	Endif
	//voltei com este bloco de codigo, ponto critico da importacao xml.. so altere aqui se tiver muita certeza do que esta fazendo
	If Len(aPartic) > 0  .And. Len( aCompo[nInd] ) >= 16 
		                             
			nPosPart := aScan(aPartic,{|x| (AllTrim(x[3]) == AllTrim(cCodPad+cCodPro)) .and.;
										((!Empty(aCompo[nInd,16]) .and. AllTrim(x[1]) == AllTrim(aCompo[nInd,16]) .and. IIF(Len(x)>=13 .and. Len(x[13])>=0,(aScan(x[13],{|x| alltrim(x) == AllTrim(aCompo[nInd,1])}) > 0) ,.T.)) .or. ;
											 (Empty(aCompo[nInd,16]) .and. (;
										 IIF(Len(x)>=13 .and. Len(x[13])>=0,(aScan(x[13],{|x| alltrim(x) == AllTrim(aCompo[nInd,1])}) > 0) ,.T.).or. AllTrim(x[1]) == cNoSeApli))) })   
		If nPosPart > 0
			lLoop := .F.
		Else
			lLoop := .T.
		Endif
		//retirei o oop que tinha aqui para efitos de otimizacao - daher
		If lLoop
			loop
		EndIf
	Endif

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se alguma unidade (composicao do procedimento) foi negado no atendimento  Ё
	//Ё Tratamento no atendimento (liberacao, sadt, odonto e internacao)				   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	lBlocAte := .F.
    If Len(aMatCom) > 0
    	If ( nPos := Ascan(aMatCom,{|x| x[1] == cSequen+cCodPad+cCodPro } ) ) > 0
			If ( nPos2 := Ascan(aMatCom[nPos,2],{|x| x[2] == aCompo[nInd,1]}) ) > 0 .And. aMatCom[nPos,2,nPos2,Len(aMatCom[nPos,2,nPos2]) ]
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё a composicao nao foi autorizada agora vou chegar se a critica esta ativa		   Ё
				//Ё se tiver bloqueio o sub-item se nao nao inclui no bd7							   Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If PLSPOSGLO(PLSINTPAD(),__aCdCri178[1],__aCdCri178[2]) .And. PLSCHKCRI( {'BAU',cCodRDA,__aCdCri178[1]} )
					lBlocAte := .T.
				Else
					Loop
				EndIf                    
			EndIf
    	EndIf
    EndIf                                                               
  	
    If cTipo == "1"
       cChave := xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+cOriMov+BD6_SEQUEN)+;
                 aCompo[nInd,1]+IF(alltrim(aCompo[nInd,1]) $ GetNewPar("MV_PLSCAUX","AUX"),;
                 StrZero(aCompo[nInd,3],2),"")
    ElseIf cTipo == "2"
       If cTipoGuia $ "01,02,06"
          cChave := xFilial("BD7")+BCI->BCI_CODOPE+BCI->BCI_CODLDP+BCI->BCI_CODPEG+M->BD5_NUMERO+cOriMov+M->BD6_SEQUEN+;
                    aCompo[nInd,1]+IF(alltrim(aCompo[nInd,1]) $ GetNewPar("MV_PLSCAUX","AUX"),;
                    StrZero(aCompo[nInd,3],2),"")                                                                          
       Else
          cChave := xFilial("BD7")+BCI->BCI_CODOPE+BCI->BCI_CODLDP+BCI->BCI_CODPEG+M->BE4_NUMERO+cOriMov+M->BD6_SEQUEN+;
                    aCompo[nInd,1]+IF(alltrim(aCompo[nInd,1]) $ GetNewPar("MV_PLSCAUX","AUX"),;
                    StrZero(aCompo[nInd,3],2),"")
       Endif
    ElseIf cTipo == "4"
    	  cChave := cSequen+aCompo[nInd,1]+IF(aCompo[nInd,1]==GetNewPar("MV_PLSCAUX","AUX"),StrZero(aCompo[nInd,3],2),"")
    Endif             
    
  	
    If cTipo == "1"

       lFoundBD7 := BD7->(MsSeek(cChave))
     
    
       If ! lFoundBD7
          aRetUnd := PLSA720UND(aCompo[nInd,1])
          For nForUnd := 1 To Len(aRetUnd)
              cCodUnd   := aRetUnd[nForUnd]
              cChave := xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+cOriMov+BD6_SEQUEN)+;
                        cCodUnd+IF(alltrim(cCodUnd) $ GetNewPar("MV_PLSCAUX","AUX"),;
                        StrZero(aCompo[nInd,3],2),"")
             
              lFoundBD7 := BD7->(MsSeek(cChave))

              If lFoundBD7
                 Exit
              Endif
          Next                         
       Endif   
       //se o bd7, nЦo esta ativo (esta deletado) nem continuo a funcao
       If !lFoundBD7 .and.;
          ( (Len(aUniAti) > 0 .and. aScan(aUniAti,{|x| alltrim(x[1]+x[2]+x[3]) == alltrim(BD6->BD6_SEQUEN+aCompo[nInd,1]+IF(alltrim(aCompo[nInd,1]) $ GetNewPar("MV_PLSCAUX","AUX"),StrZero(aCompo[nInd,3],2),"")) }) == 0) .or.;
            (lCompara .and. !alltrim(aCompo[nInd,1]) $ cUnCompara) )
       		Loop
       Endif
       
       // Verificar novamente pois na importaГЦo nЦo esta considerando a unidade de medida da ComposiГЦo depois da conversЦo das unidades
       If lFoundBD7 .and. !Empty(aCompo[nInd,1])
         	cChave := xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+cOriMov+BD6_SEQUEN)+;
         	aCompo[nInd,1]+IF(alltrim(aCompo[nInd,1]) $ GetNewPar("MV_PLSCAUX","AUX"),;
                        StrZero(aCompo[nInd,3],2),"")
       		lFoundBD7 := BD7->(MsSeek(cChave))
       Endif
       BD7->(DbSetOrder(1))
       
       If ! lFoundBD7
       
          lNovo := .T.
          BD7->(RecLock("BD7",.T.))
          BD7->BD7_FILIAL := xFilial("BD7")
          BD7->BD7_CODOPE := BD6->BD6_CODOPE
          BD7->BD7_CODLDP := BD6->BD6_CODLDP
          BD7->BD7_CODPEG := BD6->BD6_CODPEG
          BD7->BD7_NUMERO := BD6->BD6_NUMERO
          BD7->BD7_SEQUEN := BD6->BD6_SEQUEN          
          BD7->BD7_CODUNM := aCompo[nInd,1]
          BD7->BD7_CODPRO := BD6->BD6_CODPRO
          BD7->BD7_CODPAD := BD6->BD6_CODPAD
          BD7->BD7_LIBERA := BD6->BD6_LIBERA
          BD7->BD7_CC     := BD6->BD6_CC
          BD7->BD7_NUMIMP := BD6->BD6_NUMIMP
          BD7->BD7_NLANC  := IF(alltrim(aCompo[nInd,1])$GetNewPar("MV_PLSCAUX","AUX"),StrZero(aCompo[nInd,3],2),"")       
          BD7->BD7_ORIMOV := cOriMov
          BD7->BD7_FASE   := BD6->BD6_FASE
          BD7->BD7_SITUAC := BD6->BD6_SITUAC       
          BD7->BD7_MODCOB := BA3->BA3_MODPAG
          BD7->BD7_TIPUSR := BD6->BD6_TIPUSR

		  If aCompo[nInd,10] == "1" .AND. aCompo[nInd,18]
          	BD7->BD7_PERHES := BD6->BD6_PERHES
		  Else
			BD7->BD7_PERHES := 0
          EndIf

          If Len(aCompo[nInd]) > 15
	          BD7->BD7_CODTPA := aCompo[nInd,16]
		  EndIf     
		  
		  //percentual de provisionamento contabil
		  If lBD7_PERPRO .and. Len(aCompo[nInd]) >= 19
		  	  BD7->BD7_PERPRO := aCompo[nInd,19]       
          Endif
          
          If lBD7_LOTGUI
	          BD7->BD7_LOTGUI := BD6->BD6_LOTGUI
          EndIf

          If lBD7_CLAINS .And. lBQC_CLAINS .And. FindFunction("PLSCLAINS")
             BD7->BD7_CLAINS := PLSCLAINS() //Considera o BD6 posicionado!!!
          Endif                  
          
		  If lBD7_NOMUSR
             BD7->BD7_NOMUSR := BD6->BD6_NOMUSR 
          Endif                  
          
          BD7->BD7_INTERC := BD6->BD6_INTERC
          If lBD7_SEQIMP .And. lBD6_SEQIMP
             BD7->BD7_SEQIMP := BD6->BD6_SEQIMP
          Endif   
          
          If lBD7_ESPSOL
             BD7->BD7_ESPSOL := BD6->BD6_ESPSOL
          Endif   

          If lBD7_ESPEXE
             BD7->BD7_ESPEXE := BD6->BD6_ESPEXE
          Endif   
          
          If lBD7_PROBD7
             If Empty(BD7->BD7_PROBD7)
                cProBD7Ori      := "0"
                BD7->BD7_PROBD7 := "1"        
             Else   
                cProBD7Ori := BD7->BD7_PROBD7
             Endif   
          Endif   
          
          If lBD7_TIPGUI //todos os campos abaixo foram criados de uma unica vez
             BD7->BD7_TIPGUI := BD6->BD6_TIPGUI
             BD7->BD7_CID    := BD6->BD6_CID
             BD7->BD7_OPEUSR := BD6->BD6_OPEUSR
             BD7->BD7_CODESP := BD6->BD6_CODESP
             BD7->BD7_DESESP := cDesEspBD7//BAQ->(Posicione("BAQ",1,xFilial("BAQ")+BD6->(BD6_OPERDA+BD6_CODESP),"BAQ_DESCRI"))
             BD7->BD7_TIPREG := BD6->BD6_TIPREG
             BD7->BD7_MATRIC := BD6->BD6_MATRIC
             BD7->BD7_CODEMP := BD6->BD6_CODEMP         
          Endif   
          
          If lBD7_BLOPAG .And. lBD6_BLOPAG

             BD7->BD7_BLOPAG := If(!lPagarItem .Or. aCompo[nInd,13]=="1","1",IIF(EMPTY(BD6->BD6_BLOPAG),"0",BD6->BD6_BLOPAG))
             If BD7->BD7_BLOPAG == "1"
             	BD7->BD7_MOTBLO := BD6->BD6_MOTBPG
             	BD7->BD7_DESBLO := BD6->BD6_DESBPG 
             EndIf
          ElseIf lBD7_BLOPAG

             BD7->BD7_BLOPAG := If(!lPagarItem .Or. aCompo[nInd,13]=="1","1","0")          
			 If BD7->BD7_BLOPAG == "1"
             	BD7->BD7_MOTBLO := BD6->BD6_MOTBPG
             	BD7->BD7_DESBLO := BD6->BD6_DESBPG 
             EndIf
          Endif   
		  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		  //Ё Bloqueio da composicao do procedimento pelo atendimento							 Ё
		  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
          If lBD7_BLOPAG
				If lBlocAte
					PLSPOSGLO(PLSINTPAD(),__aCdCri179[1],__aCdCri179[2])
					BD7->BD7_BLOPAG := "1"
					BD7->BD7_MOTBLO := __aCdCri179[1]
					BD7->BD7_DESBLO := PLSBCTDESC()
				EndIf
          EndIf
          
          If lBD7_UNITDE .And. lBD7_REFTDE
             BD7->BD7_UNITDE := aCompo[nInd,7]
             BD7->BD7_REFTDE := aCompo[nInd,3]
          Endif                                                
          
          If lBD7_CONMFT
             //BR8->(DbSetOrder(1))
             //BR8->(MsSeek(xFilial("BR8")+BD7->(BD7_CODPAD+BD7_CODPRO)))
             
             BD7->BD7_CONMFT := BR8->BR8_CONMFT
             Eval(bRest2)
          Endif   
          
          If lBD7_PROCCI
             //BR8->(DbSetOrder(1))
             //BR8->(MsSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO)))
             BD7->BD7_PROCCI := If(BR8->BR8_TIPEVE$"2,3","1","0")
             Eval(bRest2)
          Endif   
          
          If lBD7_CONEMP
	          BD7->BD7_CONEMP := BD6->BD6_CONEMP
          EndIf

          If lBD7_SUBCON
	          BD7->BD7_SUBCON := BD6->BD6_SUBCON
          EndIf
          
          If lBD7_VERSUB
	          BD7->BD7_VERSUB := BD6->BD6_VERSUB
          EndIf

          If lBD7_VERCON
	          BD7->BD7_VERCON := BD6->BD6_VERCON
          EndIf          
          
          If lBD7_DTDIG1
             BD7->BD7_DTDIG1 := dDatAcat
          Endif  
          
  		  //percentual de provisionamento contabil
		  If lBD7_PERPRO .and. Len(aCompo[nInd]) >= 19
		  	  BD7->BD7_PERPRO := aCompo[nInd,19]       
          Endif
          
       Else 
          BD7->(RecLock("BD7",.F.))               
          BD7->BD7_LIBERA := BD6->BD6_LIBERA
          BD7->BD7_TIPUSR := BD6->BD6_TIPUSR          

          If lBD7_CLAINS .And. lBQC_CLAINS .And. FindFunction("PLSCLAINS")
             BD7->BD7_CLAINS := PLSCLAINS() //Considera o BD6 posicionado!!!
          Endif                  

          lNovo := .F.
		  BD7->BD7_CODLOC := subs(BD7->BD7_LOCATE,1,3)
          BD7->BD7_LOCAL  := subs(BD7->BD7_LOCATE,4,3)

          If lBD7_PROBD7
             cProBD7Ori := BD7->BD7_PROBD7
          Endif   
          
		  If lBD7_NOMUSR
             BD7->BD7_NOMUSR := BD6->BD6_NOMUSR 
          Endif            
          
          If lBD7_SEQIMP .and. lBD6_SEQIMP
             BD7->BD7_SEQIMP := BD6->BD6_SEQIMP
          Endif       
          If lBD7_CONEMP
	          BD7->BD7_CONEMP := BD6->BD6_CONEMP
          EndIf

          If lBD7_SUBCON
	          BD7->BD7_SUBCON := BD6->BD6_SUBCON
          EndIf
          
          If lBD7_VERSUB
	          BD7->BD7_VERSUB := BD6->BD6_VERSUB
          EndIf

          If lBD7_VERCON
	          BD7->BD7_VERCON := BD6->BD6_VERCON
          EndIf          
          
          //percentual de provisionamento contabil
		  If lBD7_PERPRO .and. Len(aCompo[nInd]) >= 19
		  	  BD7->BD7_PERPRO := aCompo[nInd,19]       
          Endif
          
          If lBD7_ESPSOL .and. Empty(BD7->BD7_ESPSOL)
             BD7->BD7_ESPSOL := BD6->BD6_ESPSOL
	      Endif   
	
	      If lBD7_ESPEXE .and. Empty(BD7->BD7_ESPEXE)
	             BD7->BD7_ESPEXE := BD6->BD6_ESPEXE
	      Endif
	
       Endif   
    ElseIf cTipo == "2"
       nPos     := oBrwBD7:PLRETPOS("BD7_CODUNM")                     
       nPos2    := oBrwBD7:PLRETPOS("BD7_SEQUEN")
       nPos3    := oBrwBD7:PLRETPOS("BD7_NLANC")
       
       nLinCols := Ascan(oBrwBD7:aCols,{ |x| AllTrim(x[nPos]) == "" } )
       If nLinCols == 0
          nLinCols := Ascan(oBrwBD7:aCols,{ |x| AllTrim(x[nPos]) == aCompo[nInd,1] .And. x[nPos2] == M->BD6_SEQUEN })

          If nLinCols > 0 
             If alltrim(oBrwBD7:FieldGet("BD7_CODUNM",nLinCols)) $ GetNewPar("MV_PLSCAUX","AUX") 
                nLinCols := Ascan(oBrwBD7:aCols,{ |x| AllTrim(x[nPos]) == aCompo[nInd,1] .And. x[nPos2] == M->BD6_SEQUEN .And. AllTrim(x[nPos3]) == StrZero(aCompo[nInd,3],2) })
             Endif
          Endif   
       Endif
       
       If nLinCols == 0                                              
          oBrwBD7:AddBlank()                           
          oBrwBD7:SetPos(Len(oBrwBD7:aCols))
          oBrwBD7:FieldPut("BD7_SEQUEN",cSequen)
       Else                                            
          oBrwBD7:SetPos(nLinCols)                                     
          oBrwBD7:FieldPut("BD7_SEQUEN",cSequen)  
       Endif   
       aadd(aPosSeq,oBrwBD7:Linha())
       
       If lBD7_UNITDE .And. lBD7_REFTDE
          oBrwBD7:FieldPut("BD7_UNITDE",aCompo[nInd,7])
          oBrwBD7:FieldPut("BD7_REFTDE",aCompo[nInd,3])
       Endif   

       oBrwBD7:FieldPut("BD7_CODUNM",aCompo[nInd,1])    

       If oBrwBD7:FieldPos("BD7_CODTPA") > 0 .And. Len(aCompo[nInd]) > 15
       		oBrwBD7:FieldPut("BD7_CODTPA",aCompo[nInd,16])
       EndIf

       oBrwBD7:FieldPut("BD7_NLANC",IF(alltrim(aCompo[nInd,1])$GetNewPar("MV_PLSCAUX","AUX"),StrZero(aCompo[nInd,3],2),""))
       oBrwBD7:FieldPut("BD7_CODPAD",M->BD6_CODPAD)       
       oBrwBD7:FieldPut("BD7_CODPRO",M->BD6_CODPRO) 
       
       If nLinCols == 0  // so altera se for registro novo
       		oBrwBD7:FieldPut("BD7_BLOPAG",If(!lPagarItem .Or. aCompo[nInd,13]=="1","1","0"))    
       Endif  
       
       If oBrwBD7:FieldPos("BD7_PROBD7") > 0
          If Empty(oBrwBD7:FieldGet("BD7_PROBD7"))
             cProBD7Ori := "0"
             oBrwBD7:FieldPut("BD7_PROBD7","1")
          Else
             cProBD7Ori := oBrwBD7:FieldGet("BD7_PROBD7")
          Endif                                            
       Endif  
       
       If oBrwBD7:FieldPos("BD7_NOMUSR") > 0
	       	If Len(aDadUsr) >= 6 .and. aDadUsr[1]
	       		oBrwBD7:FieldPut("BD7_NOMUSR",aDadUsr[6])
	        Else//se ele entrar neste else aqui ocorrera de ele poder gravar o nome do usuario diferente entre BD5 e BE4 x BD7
	        	oBrwBD7:FieldPut("BD7_NOMUSR",BD6->BD6_NOMUSR)
	        Endif
       Endif  
       
		If oBrwBD7:FieldPos("BD7_INTERC") > 0
   			If Len(aDadUsr) >= 38 .and. aDadUsr[1]
	       		oBrwBD7:FieldPut("BD7_INTERC",If(substr(aDadUsr[38],1,4)==cGrpEmpInt,"1","0"))
	        Else//se ele entrar neste else aqui ocorrera de ele poder gravar o interc diferente entre BD5 e BE4 x BD7
	        	oBrwBD7:FieldPut("BD7_INTERC",If(BA3->BA3_CODEMP==cGrpEmpInt,"1","0"))
	        Endif
   		Endif
   		
   		If oBrwBD7:FieldPos("BD7_TIPUSR") > 0       
  			oBrwBD7:FieldPut("BD7_TIPUSR",If(BG9->BG9_TIPO=="1",BA3->BA3_TIPOUS,IF(BQC->BQC_ENTFIL=="1","3",BA3->BA3_TIPOUS)))
  		Endif
       
        If oBrwBD7:FieldPos("BD7_MODCOB") > 0		
			If Len(aDadUsr) >= 48 .and. aDadUsr[1]
	       		oBrwBD7:FieldPut("BD7_MODCOB",aDadUsr[48])
	        Else//se ele entrar neste else aqui ocorrera de ele poder gravar a modalidade de pagemtno do usuario diferente entre BD5 e BE4 x BD7
	        	oBrwBD7:FieldPut("BD7_MODCOB",BA3->BA3_MODPAG)
	        Endif
		Endif

       If oBrwBD7:FieldPos("BD7_CODPLA") > 0
       		If Len(aDadUsr) >= 11 .and. aDadUsr[1]
	       		oBrwBD7:FieldPut("BD7_CODPLA",aDadUsr[11])
	        Else//se ele entrar neste else aqui ocorrera de ele poder gravar o plano do usuario diferente entre BD5 e BE4 x BD7
	        	oBrwBD7:FieldPut("BD7_CODPLA",BD6->BD6_CODPLA)
	        Endif
   			
		Endif
       
       If oBrwBD7:FieldPos("BD7_PROCCI") > 0 
       		 //BR8->(DbSetOrder(1)) 
             //BR8->(MsSeek(xFilial("BR8")+M->(BD6_CODPAD+BD6_CODPRO)))
             oBrwBD7:FieldPut("BD7_PROCCI",If(BR8->BR8_TIPEVE$"2,3","1","0"))             
             Eval(bRest2)
       Endif   
        
    ElseIf cTipo == "3"
           
           BAU->(DbSetOrder(1))
           BAU->(MsSeek(xFilial("BAU")+cCodRda))
           aadd(aRdas,{aCompo[nInd,1],cCodRDA,cCodLoc,cCodEsp,0,BAU->BAU_TIPPRE,0,0,IF(alltrim(aCompo[nInd,1])$GetNewPar("MV_PLSCAUX","AUX"),StrZero(aCompo[nInd,3],2),""),;
				If( lBD7_CONSFT,BD7->BD7_CONSFT,"1")})
           Eval(bRest)
           
    ElseIf cTipo == "4"
           
           BAU->(DbSetOrder(1))
           BAU->(MsSeek(xFilial("BAU")+cCodRda))
           aadd(aRdas,{aCompo[nInd,1],cCodRDA,cCodLoc,cCodEsp,0,BAU->BAU_TIPPRE,0,0,IF(aCompo[nInd,1]==GetNewPar("MV_PLSCAUX","AUX"),StrZero(aCompo[nInd,3],2),""),;
				If( BD7->(FieldPos("BD7_CONSFT")) > 0,BD7->BD7_CONSFT,"1")})
           Eval(bRest)
           
           nPos     := oBrwComp:PLRETPOS("B47_CODUNM")                     
	       nPos2    := oBrwComp:PLRETPOS("B47_SEQUEN")
	       nPos3    := oBrwComp:PLRETPOS("B47_NLANC")
	       
	       nLinCols := Ascan(oBrwComp:aCols,{ |x| AllTrim(x[nPos]) == "" .and. !x[len(x)] } )
	       If nLinCols == 0
	          nLinCols := Ascan(oBrwComp:aCols,{ |x| AllTrim(x[nPos]) == aCompo[nInd,1] .And. x[nPos2] == cSequen .and. !x[len(x)] })
	
	          If nLinCols > 0 
	             If oBrwComp:FieldGet("B47_CODUNM",nLinCols) == GetNewPar("MV_PLSCAUX","AUX") 
	                nLinCols := Ascan(oBrwComp:aCols,{ |x| AllTrim(x[nPos]) == aCompo[nInd,1] .And. x[nPos2] == cSequen .And. AllTrim(x[nPos3]) == StrZero(aCompo[nInd,3],2) .and. !x[len(x)]  })
	             Endif
	          Endif   
	       Endif
	       
	       If nLinCols == 0                                              
	          oBrwComp:AddBlank()                           
	          oBrwComp:SetPos(Len(oBrwComp:aCols))
	          oBrwComp:FieldPut("B47_SEQUEN",cSequen)
	       Else                                            
	          oBrwComp:SetPos(nLinCols)                                     
	          oBrwComp:FieldPut("B47_SEQUEN",cSequen)  
	       Endif   
	       aadd(aPosSeq,oBrwComp:Linha())               
	       
	       oBrwComp:FieldPut("B47_UNITDE",aCompo[nInd,7])
	       oBrwComp:FieldPut("B47_REFTDE",aCompo[nInd,3])
	       oBrwComp:FieldPut("B47_CODUNM",aCompo[nInd,1])
	       oBrwComp:FieldPut("B47_NLANC",IF(aCompo[nInd,1]==GetNewPar("MV_PLSCAUX","AUX"),StrZero(aCompo[nInd,3],2),""))
	       oBrwComp:FieldPut("B47_CODPAD",cCodPad)       
	       oBrwComp:FieldPut("B47_CODPRO",cCodPro)                 
	    
	       BR8->(DbSetOrder(1))
	       BR8->(MsSeek(xFilial("BR8")+cCodPad+cCodPro))
	       oBrwComp:FieldPut("B47_PROCCI",If(BR8->BR8_TIPEVE$"2,3","1","0"))             
	       eval(bRest2)
    Endif   
    
    If cTipo == "1"
       BD7->BD7_FASE   := BD6->BD6_FASE
       BD7->BD7_SITUAC := BD6->BD6_SITUAC
       BD7->BD7_TPGRV  := BD6->BD6_TPGRV
       BD7->BD7_CODPLA := BD6->BD6_CODPLA         
       BD7->BD7_ANOPAG := BD6->BD6_ANOPAG
       BD7->BD7_MESPAG := BD6->BD6_MESPAG
       BD7->BD7_DATPRO := BD6->BD6_DATPRO
       BD7->BD7_INTERC := BD6->BD6_INTERC
       BD7->BD7_MODCOB := BA3->BA3_MODPAG

	   If aCompo[nInd,10] == "1" .AND. aCompo[nInd,18]
       		BD7->BD7_PERHES := BD6->BD6_PERHES
       Else
			BD7->BD7_PERHES := 0
       EndIf

       If lBD7_CONMFT
          BR8->(DbSetOrder(1))
          BR8->(MsSeek(xFilial("BR8")+BD7->(BD7_CODPAD+BD7_CODPRO)))
             
          BD7->BD7_CONMFT := BR8->BR8_CONMFT
          Eval(bRest2)
       Endif  
       
       If lBD7_DTDIG1
             If Empty(BD7->BD7_DTDIG1)
             	BD7->BD7_DTDIG1 := dDatAcat
             Endif
       Endif  
		//percentual de provisionamento contabil
	  If lBD7_PERPRO .and. Len(aCompo[nInd]) >= 19
		 BD7->BD7_PERPRO := aCompo[nInd,19]       
      Endif
      
      If lBD7_ESPSOL .and. Empty(BD7->BD7_ESPSOL)
             BD7->BD7_ESPSOL := BD6->BD6_ESPSOL
      Endif   

      If lBD7_ESPEXE .and. Empty(BD7->BD7_ESPEXE)
             BD7->BD7_ESPEXE := BD6->BD6_ESPEXE
      Endif   
       
    Endif   
    
    If lCorpoCli

       nPos := Ascan(aUnidsProp,{|x| AllTrim(x[1]) == AllTrim(aCompo[nInd,1])})
    
       If      nPos > 0 .And. aUnidsProp[nPos,2] == "1"
       
               If BAU->(BAU_FILIAL+BAU_CODIGO) <> xFilial("BAU")+cCodRDA
                  BAU->(DbSetOrder(1))                      
                  BAU->(MsSeek(xFilial("BAU")+cCodRDA))
               Endif   

               If cTipo == "1"   
                    BD7->BD7_CODRDA := cCodRDA
                    BD7->BD7_LOCATE := cCodLoc+cLocal
					BD7->BD7_CODLOC := cCodLoc
					BD7->BD7_LOCAL  := cLocal
                    BD7->BD7_DATPRO := dDatPro
                    BD7->BD7_DESLOC := BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC"))
               ElseIf     cTipo == "2"   
               		If Empty(oBrwBD7:FieldGet("BD7_CODRDA"))
                    	oBrwBD7:FieldPut("BD7_CODRDA",cCodRda)    
						If oBrwBD7:FieldPos("BD7_LOCATE") > 0
							oBrwBD7:FieldPut("BD7_LOCATE",cCodLoc+cLocal)
				        Endif
				        If oBrwBD7:FieldPos("BD7_CODLOC") > 0
							oBrwBD7:FieldPut("BD7_CODLOC",cCodLoc)
						EndIf
				        If oBrwBD7:FieldPos("BD7_LOCAL") > 0
				        	oBrwBD7:FieldPut("BD7_LOCAL",cLocal)
				        EndIf 
				        If oBrwBD7:FieldPos("BD7_DATPRO") > 0
				        	oBrwBD7:FieldPut("BD7_DATPRO",dDatPro)
				        EndIf
						If oBrwBD7:FieldPos("BD7_DESLOC") > 0
							oBrwBD7:FieldPut("BD7_DESLOC",BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC")))
               			Endif
               		Endif
               ElseIf     cTipo == "3"                       
                    aRdas[nInd,2] := cCodRda
                    aRdas[nInd,6] := BAU->BAU_TIPPRE
               ElseIf cTipo == "4"
                    aRdas[nInd,2] := cCodRda
                    aRdas[nInd,6] := BAU->BAU_TIPPRE
               Endif    
       ElseIf nPos > 0 .And. aUnidsProp[nPos,2] == "0" 
       
              If cTipoCorpo == "1" //Profissisonal de saude
                 BAU->(DbSetOrder(5))
                 BAU->(MsSeek(xFilial("BAU")+cCodPrfExe))
               
                 If cTipo == "1"   
					BD7->BD7_CODRDA := BAU->BAU_CODIGO
                    BD7->BD7_LOCATE := cCodLoc+cLocal
					BD7->BD7_CODLOC := cCodLoc
					BD7->BD7_LOCAL  := cLocal
                    BD7->BD7_DATPRO := dDatPro
                    BD7->BD7_DESLOC := BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC"))                    
                 ElseIf cTipo == "2"                                          
                 	If Empty(oBrwBD7:FieldGet("BD7_CODRDA"))
                       	oBrwBD7:FieldPut("BD7_CODRDA",BAU->BAU_CODIGO)    
						If oBrwBD7:FieldPos("BD7_LOCATE") > 0
							oBrwBD7:FieldPut("BD7_LOCATE",cCodLoc+cLocal)
				        Endif                                    
				        If oBrwBD7:FieldPos("BD7_DATPRO") > 0
				        	oBrwBD7:FieldPut("BD7_DATPRO",dDatPro)
				        EndIf
				        If oBrwBD7:FieldPos("BD7_CODLOC") > 0
							oBrwBD7:FieldPut("BD7_CODLOC",cCodLoc)
						EndIf
				        If oBrwBD7:FieldPos("BD7_LOCAL") > 0
				        	oBrwBD7:FieldPut("BD7_LOCAL",cLocal)
				        EndIf                           
				        If oBrwBD7:FieldPos("BD7_DESLOC") > 0
							oBrwBD7:FieldPut("BD7_DESLOC",BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC")))
                 		Endif
                 	Endif
                 ElseIf cTipo == "3"                                                                 
                       aRdas[nInd,2] := BAU->BAU_CODIGO
                       aRdas[nInd,6] := BAU->BAU_TIPPRE 
                 ElseIf cTipo == "4"
                 	   aRdas[nInd,2] := BAU->BAU_CODIGO
                       aRdas[nInd,6] := BAU->BAU_TIPPRE
                 Endif   
              Else
                 If BAU->(BAU_FILIAL+BAU_CODIGO) <> xFilial("BAU")+cCodRDA
                    BAU->(DbSetOrder(1))                      
                    BAU->(MsSeek(xFilial("BAU")+cCodRDA))
                 Endif                             
                 
                 If cTipo == "1"   
					BD7->BD7_CODRDA := BAU->BAU_CODIGO
					BD7->BD7_LOCATE := cCodLoc+cLocal
					BD7->BD7_CODLOC := cCodLoc
					BD7->BD7_DATPRO := dDatPro
					BD7->BD7_LOCAL  := cLocal
                    BD7->BD7_DESLOC := BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC"))
                 ElseIf cTipo == "2"      
                 	If Empty(oBrwBD7:FieldGet("BD7_CODRDA"))
						oBrwBD7:FieldPut("BD7_CODRDA",BAU->BAU_CODIGO)    
						If oBrwBD7:FieldPos("BD7_LOCATE") > 0
							oBrwBD7:FieldPut("BD7_LOCATE",cCodLoc+cLocal)
				        Endif                        
				        
				        If oBrwBD7:FieldPos("BD7_DATPRO") > 0
				        	oBrwBD7:FieldPut("BD7_DATPRO",dDatPro)
				        EndIf
				        If oBrwBD7:FieldPos("BD7_CODLOC") > 0
							oBrwBD7:FieldPut("BD7_CODLOC",cCodLoc)
						EndIf
				        If oBrwBD7:FieldPos("BD7_LOCAL") > 0
				        	oBrwBD7:FieldPut("BD7_LOCAL",cLocal)
				        EndIf                           
				        If oBrwBD7:FieldPos("BD7_DESLOC") > 0
							oBrwBD7:FieldPut("BD7_DESLOC",BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC")))
						Endif
					Endif
                 ElseIf cTipo == "3"
                       aRdas[nInd,2] := BAU->BAU_CODIGO                       
                       aRdas[nInd,6] := BAU->BAU_TIPPRE
                 ElseIf cTipo == "4"
                 	   aRdas[nInd,2] := BAU->BAU_CODIGO
                       aRdas[nInd,6] := BAU->BAU_TIPPRE
                 Endif   
              Endif   
       ElseIf nPos <= 0
              If BAU->(BAU_FILIAL+BAU_CODIGO) <> xFilial("BAU")+cCodRDA
                 BAU->(DbSetOrder(1))                      
                 BAU->(MsSeek(xFilial("BAU")+cCodRDA))
              Endif                             
                 
              If cTipo == "1"   
                    If !lBD7_PROBD7 .Or. cProBD7Ori <> "1"
						BD7->BD7_CODRDA := BAU->BAU_CODIGO
						BD7->BD7_LOCATE := cCodLoc+cLocal
						BD7->BD7_CODLOC := cCodLoc
						BD7->BD7_LOCAL  := cLocal
	                    BD7->BD7_DATPRO := dDatPro
	                    BD7->BD7_DESLOC := BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC"))
                    Endif   
              ElseIf cTipo == "2"    
                    If (oBrwBD7:FieldPos("BD7_PROBD7") == 0 .Or. ;
                        cProBD7Ori <> "1") .and. Empty(oBrwBD7:FieldGet("BD7_CODRDA"))
                        oBrwBD7:FieldPut("BD7_CODRDA",BAU->BAU_CODIGO)    
						If oBrwBD7:FieldPos("BD7_LOCATE") > 0
							oBrwBD7:FieldPut("BD7_LOCATE",cCodLoc+cLocal)
				        Endif                                           
				        If oBrwBD7:FieldPos("BD7_DATPRO") > 0
				        	oBrwBD7:FieldPut("BD7_DATPRO",dDatPro)
				        EndIf
				        If oBrwBD7:FieldPos("BD7_CODLOC") > 0
							oBrwBD7:FieldPut("BD7_CODLOC",cCodLoc)
						EndIf
				        If oBrwBD7:FieldPos("BD7_LOCAL") > 0
				        	oBrwBD7:FieldPut("BD7_LOCAL",cLocal)
				        EndIf
						If oBrwBD7:FieldPos("BD7_DESLOC") > 0
				        	oBrwBD7:FieldPut("BD7_DESLOC",BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC")))
                    	Endif
                    Endif   
              ElseIf cTipo == "3"
                     If Empty(aRdas[nInd,2])
                        aRdas[nInd,2] := BAU->BAU_CODIGO                             
                        aRdas[nInd,6] := BAU->BAU_TIPPRE
                     Endif  
              ElseIf cTipo == "4"
              		If Empty(aRdas[nInd,2])
                        aRdas[nInd,2] := BAU->BAU_CODIGO                             
                        aRdas[nInd,6] := BAU->BAU_TIPPRE
                     Endif  
              Endif   
       Endif        
    Else
       If BAU->(BAU_FILIAL+BAU_CODIGO) <> xFilial("BAU")+cCodRDA
          BAU->(DbSetOrder(1))                      
          BAU->(MsSeek(xFilial("BAU")+cCodRDA))
       Endif   
       
       If lNovo
          If     cTipo == "1"   
                  BD7->BD7_CODRDA := cCodRDA
                  BD7->BD7_LOCATE := cCodLoc+cLocal                  
  				  BD7->BD7_CODLOC := cCodLoc
				  BD7->BD7_LOCAL  := cLocal
                  BD7->BD7_DATPRO := dDatPro
                  BD7->BD7_DESLOC := BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC"))
          ElseIf cTipo == "2" 
          		If Empty(oBrwBD7:FieldGet("BD7_CODRDA"))
             			oBrwBD7:FieldPut("BD7_CODRDA",cCodRDA)                                    
						If oBrwBD7:FieldPos("BD7_LOCATE") > 0
							oBrwBD7:FieldPut("BD7_LOCATE",cCodLoc+cLocal)
				        Endif                                           
				        If oBrwBD7:FieldPos("BD7_DATPRO") > 0
				        	oBrwBD7:FieldPut("BD7_DATPRO",dDatPro)
				        EndIf
				        If oBrwBD7:FieldPos("BD7_CODLOC") > 0
							oBrwBD7:FieldPut("BD7_CODLOC",cCodLoc)
						EndIf
				        If oBrwBD7:FieldPos("BD7_LOCAL") > 0
				        	oBrwBD7:FieldPut("BD7_LOCAL",cLocal)
				        EndIf
						If oBrwBD7:FieldPos("BD7_DESLOC") > 0
							oBrwBD7:FieldPut("BD7_DESLOC",BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC")))
          				Endif
          		Endif
          ElseIf cTipo == "3"
                 BAU->(DbSetOrder(1))
                 BAU->(MsSeek(xFilial("BAU")+cCodRda))

                 aRdas[nInd,2] := cCodRDA            
                 aRdas[nInd,6] := BAU->BAU_TIPPRE
                 Eval(bRest)
          ElseIf cTipo == "4"                    
          
                BAU->(DbSetOrder(1))
                BAU->(MsSeek(xFilial("BAU")+cCodRda))
                aRdas[nInd,2] := cCodRDA            
                aRdas[nInd,6] := BAU->BAU_TIPPRE
          		
          Endif   
       Else                        
          BAU->(DbSetOrder(1))                      
          BAU->(MsSeek(xFilial("BAU")+BD7->BD7_CODRDA))
       Endif   
    Endif   
       
    If cTipo == "1"
       If lBD7_PROBD7 .Or. cProBD7Ori <> "1"
          BD7->BD7_NOMRDA := BAU->BAU_NOME
       Endif   
       
       If lNovo
          If !Empty(BD6->BD6_CDPFRE)
			  BD7->BD7_REGPRE := BD6->BD6_REGEXE
			  BD7->BD7_SIGLA  := BD6->BD6_SIGEXE
			  BD7->BD7_ESTPRE := BD6->BD6_ESTEXE
				
			  BD7->BD7_NOMPRE := BB0->( Posicione("BB0",1,xFilial("BB0")+BD6->BD6_CDPFRE,"BB0_NOME") )
		  EndIf	    
		  BD7->BD7_CDPFPR := BD6->BD6_CDPFRE
		  
		  If lBD7_SALDO .And. AllTrim(BD7->BD7_CODTPA) <> cNoSeApli .And. ( cTipoGuia $ '03,05' .Or. BD6->BD6_LIBERA == '1' ) 
			  BD7->BD7_SALDO := BD6->BD6_QTDPRO
		  EndIf
       EndIf         
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	   //Ё Atualiza informacoes complementares
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	   If nPosPart > 0               
	   	//NESTE MOMENTO O SISTEMA PEGA A PARTICIPACAO CORRETA QUE VEIO DO ARQUIVO POIS ESTAVA PEGANDO 
	   	//O QUE ESTAVA VINDO DA BD6 APENAS E IGNORANDO O QUE VEM NO ARQUIVO	              
	   	//DESTA FORMA ELE REPETIA O EXECUTANTE PARA TODAS OS ITENS DA BD7
              BD7->BD7_CODTPA := aPartic[nPosPart,1]
          	  BD7->BD7_NLANC  := IF(alltrim(aCompo[nInd,1]) $ alltrim(GetNewPar("MV_PLSCAUX","AUX")),StrZero(val(aPartic[nPosPart,1]),2),"") 
		      BD7->BD7_SIGLA  := aPartic[nPosPart,5]
	          BD7->BD7_REGPRE := aPartic[nPosPart,6]
		      BD7->BD7_ESTPRE := aPartic[nPosPart,7]
		      BD7->BD7_NOMPRE := BB0->( Posicione("BB0",4,xFilial("BB0")+BD7->(BD7_ESTPRE+BD7_REGPRE+BD7_SIGLA),"BB0_NOME") ) 
		      If Len(aPartic[nPosPart]) >= 9 
		      		//eu vou passar a pegar o codigo pelos dados do executante que na verdade dА no mesmo... 
		      		//e nao mais pelo dado vindo do array
		      		//o ideal eh pegar vindo do array, que vem la do plsa973, mas eventualmente ele esta vindo vazio
		      		//pois la no plsa973 que esta errado, corrigir esta situacao no futuro, la na origem que eh o plsa973 
		      		//BD7->BD7_CDPFPR := aPartic[nPosPart,9]		      		
		      		BD7->BD7_CDPFPR := BB0->( Posicione("BB0",4,xFilial("BB0")+BD7->(BD7_ESTPRE+BD7_REGPRE+BD7_SIGLA),"BB0_CODIGO") )
		      Endif 
		       
		      //caso o aPartic [nPosPart,13] estiver maior que zero, significa que nЦo considerei somente as participaГУes informadas por membros de equipe - parametro MV_PTRTAEV
		      //neste caso, o pagamento das unidades de custo (COP,FIL) etc nЦo devem ser pagas ao executante 
		      If Len(aPartic[nPosPart]) >= 10 .and. !Empty(aPartic[nPosPart,10]).and. ( (Len(aPartic[nPosPart,13]) > 0 .and. Ascan(aUnidades,{|x| alltrim(x) == Alltrim(aCompo[nInd,1])} ) ==0) .or. Len(aPartic[nPosPart,13]) == 0)
		       		BD7->BD7_CODRDA := aPartic[nPosPart,10]
		      Endif
		      If Len(aPartic[nPosPart]) >= 11 .and. !Empty(aPartic[nPosPart,11]).and. ( (Len(aPartic[nPosPart,13]) > 0 .and. Ascan(aUnidades,{|x| alltrim(x) == Alltrim(aCompo[nInd,1])} ) ==0) .or. Len(aPartic[nPosPart,13]) == 0)
		       		BD7->BD7_NOMRDA := aPartic[nPosPart,11]
		      Endif
		      If Len(aPartic[nPosPart]) >= 12 .and. !Empty(aPartic[nPosPart,12]) .and. lBD7_ESPEXE
		       		BD7->BD7_ESPEXE := aPartic[nPosPart,12]
		      Endif
		      //Se o prestador do BD7_CODRDA eh uma pessoa fisica e o o executante esta vazio significa que ele mesmo executou
		      If Empty(BD7->BD7_CDPFPR) .and. !Empty(BD7->BD7_CODRDA) .and. Empty(BD7->BD7_REGPRE) 
		      		nOrdBAU := BAU->(IndexOrd())
		      		nRecBAU := BAU->(Recno())
		      		BAU->(DbSetOrder(1))
                  BAU->(MsSeek(xFilial("BAU")+BD7->BD7_CODRDA))                
                  If BAU->BAU_TIPPE == 'F' .and. !Empty(BAU->BAU_CODBB0)
                  	BB0->(DbSetOrder(1))
                  	If BB0->(MsSeek(xFilial('BB0')+BAU->BAU_CODBB0))
			      			BD7->BD7_CDPFPR := BB0->BB0_CODIGO
			      			BD7->BD7_SIGLA  := BB0->BB0_CODSIG
				           BD7->BD7_REGPRE := BB0->BB0_NUMCR
					       BD7->BD7_ESTPRE := BB0->BB0_ESTADO
					       BD7->BD7_NOMPRE := BB0->BB0_NOME
					       //se a especialidade do executante esta vazia eu vou considerar uma especialidade que o executante tenha
					       //e seja valida e vou usa-la como default pois a especialidade nem sempre eh enviada
					       If Empty(BD7->BD7_ESPEXE) .and. PlsAliasExi('BQ1')
					    		BQ1->(DbSetOrder(1))
					    		If BQ1->(MsSeek(xFilial("BQ1")+BB0->BB0_CODIGO))  
					    			BD7->BD7_ESPEXE := BQ1->BQ1_CODESP
					    		Endif
					    	Endif
					    Endif		      
		      		Endif
		      		BAU->(DbGoTo(nRecBau))
		      		BAU->(DbSetOrder(nOrdBau))
		      Endif

		  //tenho que deletar aquela participacao no aPartic para ele nao incluir um novo bd7 - caso do auxiliar que ele manda separado - daher 13/11/2012
		  If lHonor .And. !GetNewPar("MV_PLPGPAN",.F.)
			  nTamCols := Len(aPartic)
	          aDel(aPartic,nPosPart)
	          aSize(aPartic,nTamCols-1)
          Endif
       EndIf
		       
       BD7->( MsUnLock() )
    ElseIf cTipo == "2"                                             
       If (oBrwBD7:FieldPos("BD7_PROBD7") == 0 .Or. ;
          cProBD7Ori <> "1" ) .And. Empty(oBrwBD7:FieldGet("BD7_NOMRDA"))
          oBrwBD7:FieldPut("BD7_NOMRDA",BAU->BAU_NOME)    
       Endif
       
       If !Empty(cCodPrfExe)
	       If Empty(oBrwBD7:FieldGet("BD7_REGPRE"))
	       		oBrwBD7:FieldPut("BD7_REGPRE",cRegExe)    
	       Endif
	       If Empty(oBrwBD7:FieldGet("BD7_SIGLA"))
	       		oBrwBD7:FieldPut("BD7_SIGLA",cSigExe)    
	       Endif
	       If Empty(oBrwBD7:FieldGet("BD7_ESTPRE"))
	       		oBrwBD7:FieldPut("BD7_ESTPRE",cEstExe)    
	       Endif       
	       If ! Empty(BAU->BAU_CONREG) .and. Empty(oBrwBD7:FieldGet("BD7_NOMPRE"))
	          oBrwBD7:FieldPut("BD7_NOMPRE",cNomPrfExe)    
	       Endif   
       EndIf
       If Empty(oBrwBD7:FieldGet("BD7_CDPFPR"))
       		oBrwBD7:FieldPut("BD7_CDPFPR",cCodPrfExe)    
       Endif
       
    Endif   

    If     cTipo == "1" .And. cCodRdaOri <> BD7->BD7_CODRDA .And. BD7->BD7_CODESP == cCodEsp

		aRetEspec := PLSGTESPP(cCodRdaOri)
   
   		If Empty(cCodEsp)
			cCodEsp := aRetEspec[1]
		EndIf
		
		BD7->(RecLock("BD7",.F.))
			BD7->BD7_CODESP := cCodEsp
			BD7->BD7_DESESP := BAQ->(Posicione("BAQ",1,xFilial("BAQ")+cCodInt+cCodEsp,"BAQ_DESCRI"))
		BD7->(MsUnLock())
    ElseIf cTipo == "2" .And. cCodRdaOri <> oBrwBD7:FieldGet("BD7_CODRDA") .And. oBrwBD7:FieldPos("BD7_CODESP") > 0
		
		aRetEspec := PLSGTESPP(cCodRdaOri)
        
		If Empty(cCodEsp)
			cCodEsp := aRetEspec[1]
		EndIf

		If oBrwBD7:FieldPos("BD7_CODESP") > 0
			oBrwBD7:FieldPut("BD7_CODESP",cCodEsp)
		Endif   
		If oBrwBD7:FieldPos("BD7_DESESP") > 0
			oBrwBD7:FieldPut("BD7_DESESP",BAQ->(Posicione("BAQ",1,xFilial("BAQ")+cCodInt+cCodEsp,"BAQ_DESCRI")))
		Endif   
	ElseIf cTipo == "2"    
		
		aRetEspec := PLSGTESPP(cCodRdaOri)  

		
		If Empty(cCodEsp)
			cCodEsp := aRetEspec[1]
		EndIf
				
		If oBrwBD7:FieldPos("BD7_CODESP") > 0
			oBrwBD7:FieldPut("BD7_CODESP",cCodEsp)
		Endif   
		If oBrwBD7:FieldPos("BD7_DESESP") > 0
			oBrwBD7:FieldPut("BD7_DESESP",BAQ->(Posicione("BAQ",1,xFilial("BAQ")+cCodInt+cCodEsp,"BAQ_DESCRI")))
		Endif   
    Endif
    
Next                                                                             

Eval(bRest)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento para alteracao												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды          
If cTipo == "2" .And. !Empty(cSequen)   
	For nI:=1 to Len(oBrwBD7:aCols)
		If oBrwBD7:FieldGet("BD7_SEQUEN",nI) == cSequen
		    If aScan(aPosSeq,nI) == 0
		    	oBrwBD7:aCols[nI][len(oBrwBD7:aCols[nI])] := .T.
		    Else
		     	oBrwBD7:SetPos(nI)                                     
		    Endif
		Endif
	Next
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento para alteracao												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды          
If cTipo == "4" .And. !Empty(cSequen)   
	For nI:=1 to Len(oBrwComp:aCols)
		If oBrwComp:FieldGet("B47_SEQUEN",nI) == cSequen
		    If aScan(aPosSeq,nI) == 0
		    	oBrwComp:aCols[nI][len(oBrwComp:aCols[nI])] := .T.
		    Else
		     	oBrwComp:SetPos(nI)                                     
		    Endif
		Endif
	Next
Endif

Return(aRdas)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё PLSA720AJU Ё Autor Ё Tulio Cesar         Ё Data Ё 18.09.03 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Tratamento para a opcao de ajuste de guias                 Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720AJU(aPar)
LOCAL cTipoGuia := aPar[1]
LOCAL aCampos   := aClone(aPar[2])
LOCAL cAlias    := aPar[3]
LOCAL nPos
LOCAL nFor
LOCAL aRetorno  := {}                
LOCAL cAux       
LOCAL cMacro1
LOCAL cMacro2

nPos    := Ascan(aCampos,{|x| x[1] == cAlias})
aCampos := aClone(aCampos[nPos,2])

For nFor := 1 To Len(aCampos)

    cAux := aCampos[nFor]
    
    If     cTipoGuia $ "01,02,06,10"
           cMacro1 := "M->"+cAux
           cMacro2 := "BD5->"+cAux
    ElseIf cTipoGuia $ "03,05"
           cMacro1 := "M->"+cAux
           cMacro2 := "BE4->"+cAux
    Endif                                        
    
    If ( &cMacro1 <> &cMacro2 )
       aadd(aRetorno,cAux)
    Endif   

Next

Return(aRetorno)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё PLSA720CPO Ё Autor Ё Tulio Cesar         Ё Data Ё 18.09.03 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Retorna os campos que serao exibidos na enchoice do ajuste Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720CPO()
LOCAL cTipoGuia := aPar[1]
LOCAL aAliasFld := {}

If     cTipoGuia $ "01,02,06,10"
       aadd(aAliasFld,{"BD5",{"BD5_CODRDA","BD5_USUARI"}})
       aadd(aAliasFld,{"BD6",{"BD6_CODPRO"}})
ElseIf cTipoGuia $ "03,05"   
       aadd(aAliasFld,{"BE4",{"BE4_CODRDA","BE4_USUARI"}})
       aadd(aAliasFld,{"BD6",{"BD6_CODPRO"}})
Endif       

Return(aAliasFld)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё PLSA720RDA Ё Autor Ё Tulio Cesar         Ё Data Ё 18.09.03 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Tratamento para o campo codigo da RDA...                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720RDA(aPar)
LOCAL cTipoGuia := aPar[1]                                                                       
LOCAL lRet

If     cTipoGuia $ "01,02,06,10"
       cCodRda := M->BD5_CODRDA
       cOpeRda := M->BD5_OPERDA    
ElseIf cTipoGuia $ "03,05"   
       cCodRda := M->BE4_CODRDA
       cOpeRDA := M->BE4_OPERDA
Endif       

lRet := PLSA500RDA(cCodRDA,cOpeRDA,nil,nil,aDadRDA,cCodEsp,cDesEsp,cCodLoc,cDesLoc,cEndLoc)

Return(lRet)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё PLSA720VLD Ё Autor Ё Tulio Cesar         Ё Data Ё 18.09.03 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Validacoes de campos....                                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720VLD(aPar)
LOCAL lRet      := .T.
Return(lRet)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё PLSA720BAJ Ё Autor Ё Tulio Cesar         Ё Data Ё 18.09.03 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Validacoes de campos....                                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
User Function PLSA720BAJ
LOCAL cAlias    := paramixb[1]
LOCAL cTipoGuia := paramixb[2]
LOCAL nOpc		:= paramixb[3]

If cTipoGuia $ "02,03,04,05,06,10"
   If     cAlias == "BD7"
          oBrwBD7:bFilter    := {|NLINE,ACOLS,AHEADER| OBRWBD6:FIELDGET("BD6_SEQUEN",OBRWBD6:LINHA(),OBRWBD6:AHEADER) == aCols[nLine,PLRETPOS("BD7_SEQUEN",aHeader)] }
          oBrwBD7:oPai := oBrwBD6
          oBrwBD7:aOrigem    := {"BD6_SEQUEN"}
          oBrwBD7:aRelac     := {"BD7_SEQUEN"}
          oBrwBD7:oBrowse:bDelOk := {|| PLSA720DEL() }      
          oBrwBD7:cVldLine := "PLA720CT(" + cTipoGuia + ")"
          oBrwBD7:bGotFocus  := { || cObjBrw := "oBrwBD7", oBrwBD7:oBrowse:oBrowse:bWhen := { || oBrwBD6:NotDel() } }
   ElseIf cALias == "BD6"             
          oBrwBD6:bLostFocus := { || oBrwBD7:ForceRefresh(oBrwBD6,PLRETPOS("BD7_SEQUEN",oBrwBD7:aHeader), OBRWBD6:FIELDGET("BD6_SEQUEN",OBRWBD6:LINHA(),OBRWBD6:AHEADER) ) }
          oBrwBD6:bChange    := { || oBrwBD7:ForceRefresh(oBrwBD6,PLRETPOS("BD7_SEQUEN",oBrwBD7:aHeader), OBRWBD6:FIELDGET("BD6_SEQUEN",OBRWBD6:LINHA(),OBRWBD6:AHEADER) ) }
          oBrwBD6:bGotFocus  := { || oBrwBD7:ForceRefresh(oBrwBD6,PLRETPOS("BD7_SEQUEN",oBrwBD7:aHeader), OBRWBD6:FIELDGET("BD6_SEQUEN",OBRWBD6:LINHA(),OBRWBD6:AHEADER), cObjBrw := "oBrwBD6", oBrwBD7:oBrowse:oBrowse:bWhen:={||.T.} ) }
          If FindFunction('P090Pacote') 
          		oBrwBD6:aButEsp	 := {{"VERNOTA",{|| P090Pacote(cAlias,aColsB43,aHeaderB43,aVetTrabB43)},STR0057,STR0058}} //"Visualizar procedimentos contidos no pacote"###"Pacote"
   		  Endif  		  
   ElseIf cAlias == "B43" .And. Type("oBrwB43") == "O" .And. Type("oBrwB43:oBrowse") == "O" .And. Type("oBrwB43:oBrowse:oBrowse") == "O"
          oBrwB43:oBrowse:oBrowse:bWhen := { || Type("M->BD6_CODPRO") == "C" } 
   Endif      
Endif             

Return                                        
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё PLA720CT   Ё Autor Ё Helio F. R Lecchi   Ё Data Ё 05.12.06 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Verifica se a unidade de medida faz parte da TDE padrao    Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametro | Tipo de Guia (02=Guia de Servico e 03=Guia de Internacao)  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё .T. ou .F., caso .F. nao sera permitido a inclusao		  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLA720CT(cTipoGuia)          
Local cCODTAB := ""
Local cCodPad := ""
Local cCodPro := ""
Local lOK     := .T.   
Local cErro   := ""    
Local cCampo  := ""
Local aComEve := {}
LOCAL nOrdBD4 := BD4->(IndexOrd())
LOCAL nRecBD4 := BD4->(Recno())
SX3->(DbSetOrder(2))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Validacao dos campos, caso nao existam sera apresentada mensagem na tela Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If StrZero(cTipoGuia,2) $ "02,06,10"
	If !Type("M->BD5_LOCATE") == "C" 
	    If SX3->(DbSeek("BD5_LOCATE"))
    	   cCampo := Trim(X3TITULO())
	    Else
			cCampo := ""
	    Endif   
		cErro += cCampo + "(BD5_LOCATE),"
	Endif
Elseif StrZero(cTipoGuia,2) $ "03,05"
	If !Type("M->BE4_CODLOC") == "C"
	    If SX3->(DbSeek("BE4_CODLOC"))
    	   cCampo := Trim(X3TITULO())
	    Else
			cCampo := ""
	    Endif   
		cErro += cCampo + "(BE4_CODLOC),"
	Endif
Endif

If oBrwBD6:FieldPos("BD6_DATPRO") == 0

    If SX3->(DbSeek("BD6_DATPRO"))
    	   cCampo := Trim(X3TITULO())
    Else
		cCampo := ""
    Endif   
	cErro += cCampo + "(BD6_DATPRO),"
Endif

If oBrwBD6:FieldPos("BD6_CODESP") == 0
    If SX3->(DbSeek("BD6_CODESP"))
    	   cCampo := Trim(X3TITULO())
    Else
		cCampo := ""
    Endif   
	cErro += cCampo + "(BD6_CODESP),"
Endif

If Alltrim(cCampo) <> ""
	lOK := .F.
	MsgAlert(STR0059 + cErro + chr(13) +  STR0060 ,STR0061)  //"Campos necessarios a esta rotina nЦo encontrados: "###"Eles devem ser adicionados no layout para este tipo de guia atraves do cadastro tipos de guias (PLSA496)."###"Campos inexistentes."
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Valida se a unidade de medida faz parte da Tabela da TDE				 
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If lOK
	If StrZero(cTipoGuia,2) $ "02,06"

		aCodTab := PLSRETTAB(oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPAD",oBrwBD6:aHeader)],;
								oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPRO",oBrwBD6:aHeader)],;
								oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_DATPRO",oBrwBD6:aHeader)],;
			                    BCI->BCI_CODOPE,M->BD7_CODRDA,oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODESP",oBrwBD6:aHeader)],;
			                    "",M->BD5_LOCATE)
	                    
		cCodPad := oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPAD",oBrwBD6:aHeader)]
		cCodPro := SubStr(AllTrim(oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPRO",oBrwBD6:aHeader)])+Space(16),1,16)

	ElseIf StrZero(cTipoGuia,2) $ "03,05"

		aCodTab := PLSRETTAB(oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPAD",oBrwBD6:aHeader)],;
								oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPRO",oBrwBD6:aHeader)],;
								oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_DATPRO",oBrwBD6:aHeader)],;
			                    BCI->BCI_CODOPE,M->BD7_CODRDA,oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODESP",oBrwBD6:aHeader)],;
			                    "",M->BE4_CODLOC)

		cCodPad := oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPAD",oBrwBD6:aHeader)]
		cCodPro := SubStr(alltrim(oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPRO",oBrwBD6:aHeader)])+Space(16),1,16)		

	EndIf

	If aCodTab[1]
	   cCodTab := aCodTab[3]

		BD4->( DBSetOrder(1) )
		If ! BD4->(MsSeek(xFilial("BD4")+BCI->BCI_CODOPE+cCodTab+cCodPad+cCodPro+AllTrim(M->BD7_CODUNM)))
		
			lOK := .F.
			BD4->( DbSetOrder(2) )           
			BD4->( MsSeek(xFilial("BD4")+AllTrim(cCodPro)) )
			
			While ! BD4->(Eof()) .And. BD4->(BD4_FILIAL+AllTrim(BD4_CODPRO)) == xFilial("BD4")+AllTrim(cCodPro)
			
				If BD4->BD4_CDPADP == cCodPad .And. AllTrim(BD4->BD4_CODIGO) == AllTrim(M->BD7_CODUNM)
					lOK := .T.
					Exit
				EndIf
				
				BD4->(DbSkip())
			EndDo
			
			If lOk         
				cCodTab := Subs(BD4->BD4_CODTAB,5,3)
			Else
				aComEve := PLSCOMEVE(cCodTab,cCodPad,cCodPro,BCI->BCI_CODOPE,oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_DATPRO",oBrwBD6:aHeader)],;
									 	StrZero(cTipoGuia,2),nil,nil,M->BD7_CODRDA,;
									 	oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODESP",oBrwBD6:aHeader)],nil,nil,nil)
									       
				If 	( aScan(aComEve,{|x| AllTrim(x[1]) == "DOP"}) == 0 ) .And. !GetNewPar("MV_PLPGPAN",.F.)
					lOK := .F.
					MsgAlert(STR0062+" '" + M->BD7_CODUNM + "' "+STR0063+" '" + cCODTAB + "' "+STR0064+cCodPad+" "+STR0065+" " + cCodPad + "-" + AllTrim(cCodPro)+ "." + CHR(13) + STR0066 ,STR0067) //"A unidade de medida"###"nЦo faz parte da TDE"###"e tambem de nenhuma outra TDE do tipo "###"para o procedimento"###"NЦo e possМvel incluir esta unidade."###"Mensagem"
				Else
					lOK := .T.
				EndIf
			EndIf
		EndIf   

		BD4->(DbGoTo(nRecBD4))
		BD4->(DbSetOrder(nOrdBD4))	
	Else
		lOK := .F.
		MsgAlert(STR0062+" '" + M->BD7_CODUNM + "' "+STR0063+" '" + cCODTAB + "' "+STR0064+cCodPad+" "+STR0065+" " + cCodPad + "-" + AllTrim(cCodPro) + "." + CHR(13) + STR0066 ,STR0067)		 //"A unidade de medida"###"nЦo faz parte da TDE"###"e tambem de nenhuma outra TDE do tipo "###"para o procedimento"###"NЦo e possМvel incluir esta unidade."###"Mensagem"
	EndIf
EndIf

Return(lOK)

Function PLSA720DEL
LOCAL nFor 
LOCAL lPode     := .F.

If ! oBrwBD7:NotDel() //Esta deletado nao preciso checar de novo
   Return(.T.)
Endif   

For nFor := 1 To Len(oBrwBD7:aCols)
    If oBrwBD6:FieldGet("BD6_SEQUEN") == oBrwBD7:FieldGet("BD7_SEQUEN") 
       If     nFor <> oBrwBD7:Linha() .And. ! oBrwBD7:aCols[nFor,oBrwBD7:ColDel()]
              lPode := .T.
       Endif   
    Endif
Next                                                                           

If ! lPode
   Aviso( STR0068, ; //"Deletar"
          STR0069,; //"Nao e permitido excluir todos as unidades de pagamento relacionadas a esta guia. Mantenha pelo menos um item ativo."
          { "Ok" }, 2 ) 	                                                                    
Endif

Return(lPode)


/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁGravaPFBDH╨Autor  ЁMicrosiga           ╨ Data Ё  09/03/09   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁGera o registro de participacao financeira na tabela        ╨╠╠
╠╠╨          ЁBDH.                                                        ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function GravaPFBDH(cMatricUsr,cTipo,cAnoPag,cMesPag,cAliasPri,aErro,cTpPaci)
LOCAL cSeq
LOCAL lNovo 	:= .F.
LOCAL aRet    	:= {}
LOCAL aRetCOV 	:= {}
LOCAL aRetTXV 	:= {}
LOCAL lCobPF  	:= .T.
LOCAL cAux  
LOCAL nRet      := 0
LOCAL cLancF	:= ""
LOCAL lCobProPF	:= .F.
DEFAULT cAnoPag := ""
DEFAULT cMesPag := ""
DEFAULT aErro   := {}
DEFAULT cTpPaci := "1"  // 1= Assitencia 2= Ocupacional


//cTipo "1" Adicao
//      "0" Subtracao
//
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Gravacao da participacao financeira acumulada...                    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

lCobPF 		:= ( BD6->(FieldPos("BD6_BLOCPA")) == 0 ) .Or. ( BD6->BD6_BLOCPA $ "0, " )

// ProteГЦo Financeira, marca registro zerado porque foi contemplado pela ProteГЦo.
lCobProPF 	:= ( BD6->(FieldPos("BD6_PFORIG")) > 0 .AND. BD6->BD6_PFORIG > 0 )

If ! lCobPF
	Return
Endif

If ( cTipo == "1" .And. (BD6->BD6_VLRTPF > 0 .or. lCobProPF)) .Or. ( cTipo = "0" )
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifico se eh guia comprada										Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды			
	If BD6->BD6_GUIACO <> "1" 
		If BD6->BD6_TPPF == "1" //co-participacao   
			// ProteГЦo financeira.
			If (BD6->BD6_VLRTPF == 0 .and. lCobProPF)
			
				//ProteГЦo Financeira: Co-part zerada, so vai preencher o SEQPF do ITEM para controle.
				cLancF := "116"
				GravaBDH("BDH_VALOR",cLancF,cTipo,0,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.F.,cTpPaci)
							
			ElseIf BD6->BD6_TIPUSR == '1' .and. !Existblock('PLTIPATO') //Fisica
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Gravacao da participacao financeira 								Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				cLancF := "116"
				GravaBDH("BDH_VALOR",cLancF,cTipo,BD6->BD6_VLRPF,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.F.,cTpPaci)
				
			Else
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Apuro os valores e lancamentos custo operacional					Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				aRet := PLSTIPOCOP('2')
				If  ValType(aRet[1]) == "A"
					aRetCOV := aRet[1]
					aRetTXV := aRet[2]
				Else
					aRetCOV := aRet
				Endif
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Gravacao da participacao financeira 								Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				For nRet := 1 to Len(aRetCOV)
					If nRet == 2 .or. nRet == 3//tem que desconsiderar estas posicoes por questoes de compatibilidade com o passado
						Loop
					Endif
					If aRetCOV[nRet] > 0
						nPos := Ascan(aCpVrInfo, {|x| x[3] == nRet})
						If nPos > 0
							cLancF := aCpVrInfo[nPos][2]
							GravaBDH(aCpVrInfo[nPos][1],aCpVrInfo[nPos][2],cTipo,aRetCOV[nRet],cMatricUsr,cAnoPag,cMesPag,cAliasPri,.F.,cTpPaci)
						Else
							aadd(aErro, { STR0127,;  //"Posicao da matriz do PLSTIPOCOP sem campo de referencia no BDH"
											BD6->(' ['+BD6_OPEUSR+'.'+BD6_CODEMP+'.'+BD6_MATRIC+'.'+BD6_TIPREG+'] '+BD6_ANOPAG+'/'+BDH_MESPAG),;
									  		"","",'0',alltrim(str(BD6->(Recno()))),'09' })//codigo do erro
						Endif
					 Endif
				Next
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Gravacao da taxa 													Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				For nRet := 1 to Len(aRetTXV)
					If nRet == 2 .or. nRet == 3//tem que desconsiderar estas posicoes por questoes de compatibilidade com o passado
						Loop
					Endif
					If aRetTXV[nRet] > 0
						nPos := Ascan(aTpVrInfo, {|x| x[3] == nRet})
						If nPos > 0						//a taxa tem que ficar no mesmo lanГamento, do lancamento principal para nao ser necessario criar campo no bd6 
							GravaBDH(aTpVrInfo[nPos][1],cLancF,cTipo,aRetTXV[nRet],cMatricUsr,cAnoPag,cMesPag,cAliasPri,.T.,cTpPaci)
						Else
							aadd(aErro, { STR0127,;  //"Posicao da matriz do PLSTIPOCOP sem campo de referencia no BDH"
											BD6->(' ['+BD6_OPEUSR+'.'+BD6_CODEMP+'.'+BD6_MATRIC+'.'+BD6_TIPREG+'] '+BD6_ANOPAG+'/'+BDH_MESPAG),;
									  		"","",'0',alltrim(str(BD6->(Recno()))),'09' })//codigo do erro
						Endif
					 Endif
				Next	
			Endif	
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Apuro os valores e lancamentos Custo operacional.					Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
		Else
			// ProteГЦo financeira.
			If (BD6->BD6_VLRTPF == 0 .and. lCobProPF)
				//ProteГЦo Financeira: Co-part zerada, so vai preencher o SEQPF do ITEM para controle.
				cLancF := "116"
				GravaBDH("BDH_VALOR",cLancF,cTipo,0,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.F.,.T.,cTpPaci)
			Else
				aRet := PLSTIPOCOP('1')
				If  ValType(aRet[1]) == "A"
					aRetCOV := aRet[1]
					aRetTXV := aRet[2]
				Else
					aRetCOV := aRet
				Endif       
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Gravacao da participacao financeira 								Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				For nRet := 1 to Len(aRetCOV)
					If aRetCOV[nRet] > 0
						nPos := Ascan(aCoVrInfo, {|x| x[3] == nRet})
						If nPos > 0                               
							cLancF := aCoVrInfo[nPos][2]
							GravaBDH(aCoVrInfo[nPos][1],aCoVrInfo[nPos][2],cTipo,aRetCOV[nRet],cMatricUsr,cAnoPag,cMesPag,cAliasPri,.F.,cTpPaci)
						Else
							aadd(aErro, { STR0127,;  //"Posicao da matriz do PLSTIPOCOP sem campo de referencia no BDH"
											BD6->(' ['+BD6_OPEUSR+'.'+BD6_CODEMP+'.'+BD6_MATRIC+'.'+BD6_TIPREG+'] '+BD6_ANOPAG+'/'+BDH_MESPAG),;
									  		"","",'0',alltrim(str(BD6->(Recno()))),'09' })//codigo do erro
						Endif
					Endif
				Next
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Gravacao da taxa 													Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				For nRet := 1 to Len(aRetTXV)
					If aRetTXV[nRet] > 0
						nPos := Ascan(aToVrInfo, {|x| x[3] == nRet})
						If nPos > 0                     //a taxa tem que ficar no mesmo lanГamento, do lancamento principal para nao ser necessario criar campo no bd6 
							GravaBDH(aToVrInfo[nPos][1],cLancF,cTipo,aRetTXV[nRet],cMatricUsr,cAnoPag,cMesPag,cAliasPri,.T.,cTpPaci)
						Else 
							aadd(aErro, { STR0127,;  //"Posicao da matriz do PLSTIPOCOP sem campo de referencia no BDH"
											BD6->(' ['+BD6_OPEUSR+'.'+BD6_CODEMP+'.'+BD6_MATRIC+'.'+BD6_TIPREG+'] '+BD6_ANOPAG+'/'+BDH_MESPAG),;
									  		"","",'0',alltrim(str(BD6->(Recno()))),'09' })//codigo do erro
						Endif
					 Endif
				Next	
			Endif
		Endif
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Caso nao houve composicao da taxa grava-se a taxa no campo fixo		Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If  Len(aRetTXV) == 0 .and. !Empty(cLancF)     
			GravaBDH("BDH_VLRTAX",cLancF,cTipo,BD6->BD6_VLRTAD,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.T.,cTpPaci)
		Endif
	Else
		If BD6->BD6_QUACOB == "1" // Paga no Ato
			If BD6->BD6_TPPF == "1" //Co-Participacao			                                                 
				GravaBDH("BDH_VALCOC","121",cTipo,BD6->BD6_VLRPF,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.F.,cTpPaci)
				GravaBDH("BDH_VALCOT","121",cTipo,BD6->BD6_VLRTAD,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.T.,cTpPaci)
			Else // Custo                                                
				GravaBDH("BDH_VALCOM","120",cTipo,BD6->BD6_VLRPF,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.F.,cTpPaci)
				GravaBDH("BDH_VALCOT","120",cTipo,BD6->BD6_VLRTAD,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.T.,cTpPaci)
			Endif        
		Else // Paga na proxima fatura
			If BD6->BD6_TPPF == "1" //Co-Participacao
				GravaBDH("BDH_VALCPF","124",cTipo,BD6->BD6_VLRPF,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.F.,cTpPaci)
				GravaBDH("BDH_VALTCF","124",cTipo,BD6->BD6_VLRTAD,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.T.,cTpPaci)
			Else // Custo
				GravaBDH("BDH_VALCOF","123",cTipo,BD6->BD6_VLRPF,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.F.,cTpPaci)
				GravaBDH("BDH_VALTCF","123",cTipo,BD6->BD6_VLRTAD,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.T.,cTpPaci)
			Endif
		Endif	
	Endif
Endif	
      
Return							

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁGravaBDH  ╨Autor  ЁDaher	             ╨ Data Ё  09/11/09   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁGrava BDH											          ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
//bd6 tem que estar posicionado
Function GravaBDH(cCampo,cLancF,cTipo,nValor,cMatricUsr,cAnoPag,cMesPag,cAliasPri,lTaxa,cTpPaci)
LOCAL cSeq 		:= ""
LOCAL lNovo     := .T.

Default cTpPaci :='1'

If cPaisLoc <> "BRA"
	BDH->(DbSetOrder(12))
	If !BDH->(MsSeek(xFilial("BDH")+cMatricUsr+cAnoPag+cMesPag+cLancF+"1"))  
		
		BDH->(DbSetOrder(11)) // Novo indice, pegar o numero
		BDH->(DbSeek(xFilial("BDH")+cMatricUsr+cAnoPag+cMesPag+cLancF+replicate('9',Len(BDH->BDH_SEQPF)),.T.)) // Criar novo indice.
		BDH->(DbSkip(-1))
		
		If BDH->(BDH_FILIAL+BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT+BDH_LANCF) == ;
			xFilial("BDH")+cMatricUsr+cAnoPag+cMesPag+cLancF
			cSeq := Soma1(BDH->BDH_SEQPF)
		Else
			cSeq := StrZero(1,Len(BDH->BDH_SEQPF))
		Endif
		
		lNovo     := .T.
		BDH->(RecLock("BDH",.T.))
		BDH->BDH_FILIAL := xFilial("BDH")
		BDH->BDH_CODINT := Subs(cMatricUsr,atCodOpe[1],atCodOpe[2])
		BDH->BDH_CODEMP := Subs(cMatricUsr,atCodEmp[1],atCodEmp[2])
		BDH->BDH_MATRIC := Subs(cMatricUsr,atMatric[1],atMatric[2])
		BDH->BDH_TIPREG := Subs(cMatricUsr,atTipReg[1],atTipReg[2])
		BDH->BDH_ANOFT  := cAnoPag
		BDH->BDH_MESFT  := cMesPag
		If BDH->( FieldPos("BDH_LANCF") ) > 0
			BDH->BDH_LANCF	:= cLancF		// Criar campo.
		Endif
		BDH->BDH_VALOR  := 0
		If BDH->( FieldPos("BDH_VLCOPA") ) > 0
			BDH->BDH_VLCOPA	:= 0
		EndIf
		BDH->BDH_OPEFAT := ""
		BDH->BDH_NUMFAT := ""
		BDH->BDH_PREFIX := ""
		BDH->BDH_NUMTIT := ""
		BDH->BDH_PARCEL := ""
		BDH->BDH_TIPTIT := ""
		BDH->BDH_STATUS := "1"
		BDH->BDH_SEQPF  := cSeq
		BDH->BDH_INTERC := BD6->BD6_INTERC
		BDH->BDH_TIPINT := BD6->BD6_TIPINT
		BDH->BDH_OPEORI := BD6->BD6_OPEORI
		If BDH->(FieldPos("BDH_EMPORI")) > 0
			BDH->BDH_EMPORI := If(Len(ALLTRIM(BD6->BD6_MATANT))==17,SUBS(BD6->BD6_MATANT,5,4),SUBS(BD6->BD6_MATANT,4,4))
		Endif
	Else
		cSeq := BDH->BDH_SEQPF
	Endif
	BDH->( MsUnlock() )
Else
	BDH->(DbSetOrder(1))
	If !BDH->(MsSeek(xFilial("BDH")+cMatricUsr+cAnoPag+cMesPag+"1"))  
		
		BDH->(DbSetOrder(3)) 
		BDH->(DbSeek(xFilial("BDH")+cMatricUsr+cAnoPag+cMesPag+replicate('9',Len(BDH->BDH_SEQPF)),.T.)) // Criar novo indice.
		BDH->(DbSkip(-1))
		
		If BDH->(BDH_FILIAL+BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT) == ;
			xFilial("BDH")+cMatricUsr+cAnoPag+cMesPag
			cSeq := Soma1(BDH->BDH_SEQPF)
		Else
			cSeq := StrZero(1,Len(BDH->BDH_SEQPF))
		Endif
		
		lNovo     := .T.
		BDH->(RecLock("BDH",.T.))
		BDH->BDH_FILIAL := xFilial("BDH")
		BDH->BDH_CODINT := Subs(cMatricUsr,atCodOpe[1],atCodOpe[2])
		BDH->BDH_CODEMP := Subs(cMatricUsr,atCodEmp[1],atCodEmp[2])
		BDH->BDH_MATRIC := Subs(cMatricUsr,atMatric[1],atMatric[2])
		BDH->BDH_TIPREG := Subs(cMatricUsr,atTipReg[1],atTipReg[2])
		BDH->BDH_ANOFT  := cAnoPag
		BDH->BDH_MESFT  := cMesPag
		BDH->BDH_VALOR  := 0
		BDH->BDH_OPEFAT := ""
		BDH->BDH_NUMFAT := ""
		BDH->BDH_PREFIX := ""
		BDH->BDH_NUMTIT := ""
		BDH->BDH_PARCEL := ""
		BDH->BDH_TIPTIT := ""
		BDH->BDH_STATUS := "1"
		BDH->BDH_SEQPF  := cSeq
		BDH->BDH_INTERC := BD6->BD6_INTERC
		BDH->BDH_TIPINT := BD6->BD6_TIPINT
		BDH->BDH_OPEORI := BD6->BD6_OPEORI
		If BDH->(FieldPos("BDH_EMPORI")) > 0
			BDH->BDH_EMPORI := If(Len(ALLTRIM(BD6->BD6_MATANT))==17,SUBS(BD6->BD6_MATANT,5,4),SUBS(BD6->BD6_MATANT,4,4))
		Endif
		If BDH->(FieldPos("BDH_TIPPAC")) > 0
			BDH->BDH_TIPPAC := cTpPaci
		Endif
	Else
		cSeq := BDH->BDH_SEQPF
	Endif
	BDH->( MsUnlock() )
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё nao pode ser inclusao e subtracao									Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ! ( cTipo == "0" .And. lNovo ) 
	If cTipo == "1" //adicao
		BDH->(RecLock("BDH",.F.))
			&("BDH->"+cCampo) += nValor	
			// Alimento o campo de valor para parcelamento bruto
			If 	BDH->( FieldPos("BDH_VLBRPA") ) > 0
				BDH->BDH_VLBRPA	+= nValor
	   		EndIf
			// Alimento o campo de valor para parcelamento liquido
			If 	BDH->( FieldPos("BDH_VLCOPA") ) > 0 .And.;
				BR8->(Posicione("BR8",1,xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO),"BR8_PODPAR")) != "1"
		   		BDH->BDH_VLCOPA	+= nValor
	   		EndIf
			If  !lTaxa
				BDH->BDH_QTDEVE += BD6->BD6_QTDPRO
			Endif
		BDH->( MsUnlock() )
	Else
		BDH->(RecLock("BDH",.F.))
			&("BDH->"+cCampo) -= nValor	 
			// Alimento o campo de valor para parcelamento bruto
			If 	BDH->( FieldPos("BDH_VLBRPA") ) > 0
				BDH->BDH_VLBRPA	-= nValor
	   		EndIf
			// Alimento o campo de valor para parcelamento liquido
			If 	BDH->( FieldPos("BDH_VLCOPA") ) > 0 .And.;
				BR8->(Posicione("BR8",1,xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO),"BR8_PODPAR")) != "1"
		   		BDH->BDH_VLCOPA -= nValor
	   		EndIf	
			If  !lTaxa
				BDH->BDH_QTDEVE -= BD6->BD6_QTDPRO
			Endif
		BDH->( MsUnlock() )
	Endif
Endif				
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё atualiza o BD6														Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды			
BD6->(RecLock("BD6",.F.))
	BD6->BD6_SEQPF := cSeq
	If cPaisLoc <> "BRA"
		If !lTaxa .and. BD6->(FieldPos("BD6_LANCF")) > 0
			BD6->BD6_LANCF := cLancF
		Endif
	Endif
BD6->(MsUnLock())
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё atualiza o cabecalho												Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды			
&(cAliasPri+"->(RecLock('"+cAliasPri+"',.F.))")
	&(cAliasPri+"->"+cAliasPri+"_SEQPF") := cSeq
	If cPaisLoc <> "BRA"
		If !lTaxa .and. (cAliasPri)->(FieldPos((cAliasPri+"_LANCF"))) > 0
			&(cAliasPri+"->"+cAliasPri+"_LANCF") := cLancF
		Endif
	Endif
&(cAliasPri+"->(MsUnLock())")
				

Return 



/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPlErroConsЁ Autor Ё Daher		           Ё Data Ё 21.07.06 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Verifica erro controlado na consolidacao                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PlErroCons(aErro)
                                
LOCAL nOrdBD6   := BD6->(IndexOrd())
LOCAL nRecBD6   := BD6->(Recno())
LOCAL bRest     := {|| BD6->(DbSetOrder(nOrdBD6)),BD6->(DbGoTo(nRecBD6))}
LOCAL nVlrToBD6 := 0
LOCAL nVlrToBDH := 0
LOCAL cRecBD6	:= ""
LOCAL aStruBDH  := BDH->(DbStruct())
LOCAL aCampNum  := {}
LOCAL nI		:= 0
LOCAL nSize		:= 0         
LOCAL nDif      := 0
LOCAL cLastCam  := ""

aEval(aStruBDH,{ |x| Iif( x[2] == 'N' .and. !(alltrim(x[1]) $ "BDH_QTDEVE,"),aadd( aCampNum , x[1] ), nil ) } )

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza dados de todos os BD6s relacionados a este BDH... (inclusive seu cabecalho que pode ser BD5 ou BE4) Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SIX->( dbSetorder(01) )
If cPaisLoc <> 'BRA' .And. SIX->( dbSeek("BD6L") ) 
	cKeyBDH := BDH->(BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT+BDH_LANCF+BDH_SEQPF)
	cKeyBD6 := "BD6->(BD6_FILIAL+BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_ANOPAG+BD6_MESPAG+BD6_LANCF+BD6_SEQPF)" 
	nOrdem 	:= 21
Else
	cKeyBDH := BDH->(BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT+BDH_SEQPF)
	cKeyBD6 := "BD6->(BD6_FILIAL+BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_ANOPAG+BD6_MESPAG+BD6_SEQPF)"
	nOrdem 	:= 12
Endif

BD6->(DbSetOrder(nOrdem))
If BD6->(MsSeek(xFilial("BD6")+cKeyBDH))
	While ! BD6->(Eof()) .And. &cKeyBD6 ==	xFilial("BD6") + cKeyBDH
		
		nVlrToBD6 += BD6->BD6_VLRTPF
		cRecBD6	  += alltrim(str(BD6->(Recno())))
		
		If PlQuatroCasas(aCampBD6,"BD6")
	   	aadd(aErro, { STR0070,; //"Campos no BD6 preenchidos com quatro casas decimais."
						BDH->(' ['+BDH_CODINT+'.'+BDH_CODEMP+'.'+BDH_MATRIC+'.'+BDH_TIPREG+'] '+BDH_ANOFT+'/'+BDH_MESFT+' ['+BDH_SEQPF+'] '),;
			   			,;
			   			,;
			   			alltrim(str(BDH->(Recno()))),;
			   			alltrim(str(BD6->(Recno()))),;
			   			'03' })//codigo do erro
			Endif
		
		   BD7->(DbSetOrder(1))
		   If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			
			         While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
			                                      xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
			      
			               If PlQuatroCasas(aCampBD7,"BD7") 
										aadd(aErro, { STR0071,; //"Campos de valores no BD7 preenchidos com quatro casas decimais."
													   BDH->(' ['+BDH_CODINT+'.'+BDH_CODEMP+'.'+BDH_MATRIC+'.'+BDH_TIPREG+'] '+BDH_ANOFT+'/'+BDH_MESFT+' ['+BDH_SEQPF+'] '),;
					   								   ,;
					   								   ,;
					   							      alltrim(str(BDH->(Recno()))),;
					   								   alltrim(str(BD6->(Recno()))),;
					   								   '04' })//codigo do erro
			               	  
			               Endif   
			
			         BD7->(DbSkip())
			         Enddo
		   Endif   
         
		   BD6->(DbSkip())
		   If ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_ANOPAG+BD6_MESPAG+BD6_SEQPF) == ;
                                  xFilial("BD6")+BDH->(BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT+BDH_SEQPF)               
         	cRecBD6 += ','
           Endif
   Enddo
   
   For nI := 1 to Len(aCampNum)
   		If (AllTrim(aCampNum[nI]) $ 'BDH_VLBRPA/BDH_VLCOPA')
			nVlrToBDH += &("BDH->"+aCampNum[nI])
		EndIf	
		If &("BDH->"+aCampNum[nI]) > 0
			cLastCam := "BDH->"+aCampNum[nI]
		Endif
   Next
    
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Atencao !! nao colocar round neste ponto, pois sempre o valor total |
   //| do BD6 deve ter 2 casas decimais									   Ё
   //| se por alguma razЦo o valor do bd6 esta com mais de 2 casas o contas|
   //| medicas esta mandando errado										   |
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
   If nVlrToBD6 <> nVlrToBDH
	        nDif := nVlrToBDH - nVlrToBD6
	        If nDif > 0 .and. nDif < 0.03
	        		BDH->(Reclock("BDH",.F.))
						&(cLastCam) -= abs(nDif)
					BDH->(MsUnlock())
	        Elseif nDif < 0 .and. nDif > -0.03
	        		BDH->(Reclock("BDH",.F.))
	        			&(cLastCam) += abs(nDif)
	        		BDH->(MsUnlock())
	        Endif
   Endif                        
	
   nVlrToBDH := 0
   aEval(aCampNum,{|x| Iif( !(AllTrim(x) $ 'BDH_VLBRPA/BDH_VLCOPA'),( nVlrToBDH += &("BDH->"+x) ),0 ) } )
   
   If (BDH->BDH_VALOR <> 0 .and. BDH->BDH_INTERC == '1') 
        If (nI := aScan(aErro,{|x| x[7]+x[5] == '02'+alltrim(str(BDH->(Recno())))})) == 0 
		   	aadd(aErro, { STR0072,; //"Tentativa de consolidacao de fator moderador como intercambio."
		   				    BDH->(' ['+BDH_CODINT+'.'+BDH_CODEMP+'.'+BDH_MATRIC+'.'+BDH_TIPREG+'] '+BDH_ANOFT+'/'+BDH_MESFT+' ['+BDH_SEQPF+'] '),;
		   				    TransForm(nVlrToBDH,PLPMONEY_M),;
		   				    TransForm(nVlrToBD6,PLPMONEY_M),;
		   				    alltrim(str(BDH->(Recno()))),;
		   				    cRecBD6,;
		   				    '02' })//codigo do erro
	   	Else
	   		aErro[nI][3] := TransForm(nVlrToBDH,PLPMONEY_M)
	   		aErro[nI][4] := TransForm(nVlrToBD6,PLPMONEY_M)
	   		aErro[nI][6] := cRecBD6
	   	Endif
   Endif
     
   If round(nVlrToBD6,2) <> round(nVlrToBDH,2) .and. GetNewPar("MV_PLERCON","1") == "1"
	     If (nI := aScan(aErro,{|x| x[7]+x[5] == '01'+alltrim(str(BDH->(Recno())))})) == 0 
		   	aadd(aErro, { STR0073,; //"Divergencia entre valores de participaГЦo financeira entre BDH e BD6."
		   				    BDH->(' ['+BDH_CODINT+'.'+BDH_CODEMP+'.'+BDH_MATRIC+'.'+BDH_TIPREG+'] '+BDH_ANOFT+'/'+BDH_MESFT+' ['+BDH_SEQPF+'] '),;
		   				    TransForm(nVlrToBDH,PLPMONEY_M),;
		   				    TransForm(nVlrToBD6,PLPMONEY_M),;
		   				    alltrim(str(BDH->(Recno()))),;
		   				    cRecBD6,;
		   				    '01' })//codigo do erro
	   	Else
	   		aErro[nI][3] := TransForm(nVlrToBDH,PLPMONEY_M)
	   		aErro[nI][4] := TransForm(nVlrToBD6,PLPMONEY_M)
	   		aErro[nI][6] := cRecBD6
	   	Endif
   Else
   	  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  //Ё Aqui se uma relacao BDH x BD6 estava errada ate que se consolidou   |
	  //| um BD6 que corrigiu a relacao,o BDH nao mais deve ser considerado   |
	  //| invalido, logo exclui ele do array												|
	  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	     
   	  If (nI := aScan(aErro,{|x| x[7]+x[5] == '01'+alltrim(str(BDH->(Recno())))})) > 0 
			nSize := Len(aErro)
			aDel(aErro,nI)
			nSize--   
			aSize(aErro,nSize)
   	  Endif
   Endif          
	     
Endif
    
Eval(bRest)

return 

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPlDelCons Ё Autor Ё Daher		           Ё Data Ё 12.03.04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Deleta a consolidaГЦo realizada									  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PlDelCons(aErro)
LOCAL nI := 0

If Len(aErro) > 0
	Begin transaction
	For nI:=1 to len(aErro)
	
		BDH->(DbGoTo(val(aErro[nI][5])))
  		PLSM180Del() //limpa seqpf a partir de um bdh              
         
    	BDH->(RecLock("BDH",.F.))
     	BDH->(DbDelete())
      BDH->(MsUnLock())
    
	Next	
	End transaction
	PLSCRIGEN(aErro,{ {STR0074,"@C",180},{STR0075,"@C",120},{STR0076,"@C",50},{STR0077,"@C",50},{"R_E_C_N_O_ BDH","@C",50},{"R_E_C_N_O_ BD6","@C",50} }, STR0078,NIL,NIL,NIL,NIL, NIL,NIL,"G",220) //"Critica"###"Chave BDH"###"Total BDH"###"Total BD6"###"  CRITICAS DE INTEGRIDADE NA CONSOLIDACAO, A CONSOLIDACAO DESTAS GUIAS FORAM EXCLUIDAS "
	
Endif
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA720GCPЁ Autor Ё Tulio Cesar           Ё Data Ё 12.03.04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Grava a composicao da co-participacao...                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720GCP(aAux,nValCop,nPrCbHEsp,aCri,cLocalExec,nVlrPagLiq,nVlrAprCob,cTipPre,aDadUsr,lCopPag)   
LOCAL nTotalBD6    := BD6->BD6_VLRTPF
LOCAL nTotalBD7    := 0
LOCAL nInd
LOCAL nAux
LOCAL cKeyAux      := ""
LOCAL nPerTad
LOCAL nVlrBase
LOCAL nVlrTAD
LOCAL nVlrTOT           
LOCAL lFoundBD7                 
LOCAL cCodUnd
LOCAL cCodUndNew
LOCAL nQtdCH       := 0             
LOCAL cFranquia    := ""
LOCAL nBase
LOCAL lFlag        := .F.     
LOCAL lRet         := .T.
LOCAL lEmValor     := .F.
LOCAL aRetCobLiq
LOCAL lVlrACB      := BD6->(FieldPos("BD6_VLRACB")) > 0 .And. BD6->BD6_VLRACB > 0
LOCAL nPercenEsp
LOCAL lDim
LOCAL lDOP         := .F.
LOCAL nTotalTax    := 0
LOCAL nBaseBD7     := 0
LOCAL aRetUnd
LOCAL nForUnd
LOCAL cModCTX      := GetNewPar("MV_PLSMCTA","1")
LOCAL lExiDis      := .f.
LOCAL lUsPer       := .f.
LOCAL nVlrTAXFr    := 0
LOCAL nValorCheio  := 0     
LOCAL aUndLidas    := {}
LOCAL nPercAjus    := 0
LOCAL cTipoAjus    := ""
LOCAL nQtdPto	   := 0 
LOCAL nPercDifa    := GetNewPar("MV_PLSDIFA",0.02)
LOCAL lBD7_CODUNC   := BD7->(FieldPos("BD7_CODUNC")) > 0
LOCAL lBD7_VLRBPF   := BD7->(FieldPos("BD7_VLRBPF")) > 0
LOCAL lBD7_VLRTAD   := BD7->(FieldPos("BD7_VLRTAD")) > 0
LOCAL lBD7_RFTDEC   := BD7->(FieldPos("BD7_RFTDEC")) > 0 
LOCAL lBD7_PRCHES   := BD7->(FieldPos("BD7_PRCHES")) > 0
LOCAL lBD7_MAJORA   := BD7->(FieldPos("BD7_MAJORA")) > 0
DEFAULT nValCop    := 0
DEFAULT nPrCbHEsp  := 0                         
DEFAULT aCri       := {.T.,{}}
DEFAULT cLocalExec := "2"
DEFAULT nVlrPagLiq := 0
DEFAULT nVlrAprCob := 0
DEFAULT cTipPre    := BAU->BAU_TIPPRE
DEFAULT aDadUsr	   := {} 
DEFAULT lCopPag    := .F.                             
                   
If BD6->BD6_QTDAPR > 0 .And. BD6->BD6_QTDAPR < BD6->BD6_QTDPRO
	nQtdPto := BD6->BD6_QTDAPR
Else
	nQtdPto := BD6->BD6_QTDPRO	
Endif

If lCopPag// indica que deve calcular a co-participacao com base no valor pago ao prestador
	lEmValor := .T.
Endif

If ExistBlock("PLSCBVPG")
   aRetCobLiq := ExecBlock("PLSCBVPG",.F.,.F.,{nVlrPagLiq,nVlrAprCob,BD6->BD6_CODPAD,BD6->BD6_CODPRO,cTipPre,nQtdPto})
   lEmValor := aRetCobLiq[1]
Endif

If BD6->(FieldPos("BD6_CONSFR")) > 0
   cFranquia := BD6->BD6_CONSFR
   If cFranquia == "1"
      nValCop   := BD6->BD6_VLRBPF
      nVlrTAXFr := BD6->BD6_VLRTAD
   Endif   
Endif          

For nInd := 1 To Len(aAux)       
    If AllTrim(aAux[nInd,1]) $ AllTrim(PLSCHMP())
       nQtdCH += aAux[nInd,9]
    Endif
Next      

For nAux := 1 To Len(aAux)

	If Len(aAux[nAux,5]) == 0 //Houve alguma falha na valorizacao deste subitem

		BD7->(DbSetOrder(1))
		cCodUnd		:= aAux[nAux,1]
		lFoundBD7	:= BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+cCodUnd)))                               

		If ! lFoundBD7                           

			aRetUnd := PLSA720UND(cCodUnd)
			For nForUnd := 1 To Len(aRetUnd)
				cCodUnd   := aRetUnd[nForUnd]
				lFoundBD7 := BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+cCodUnd+cKeyAux)))
				If lFoundBD7
					Exit
				Endif
			Next //nForUnd := 1 To Len(aRetUnd)

		Endif                                             

		If lFoundBD7
			BD7->(RecLock("BD7",.F.))
			BD7->BD7_DESERR := aAux[nAux,4]
			BD7->(MsUnLock())
		Endif   

	Endif      

	For nInd := 1 To Len(aAux[nAux,5])

		BD7->(DbSetOrder(1))
		cKeyAux := IF(alltrim(aAux[nAux,1])==GetNewPar("MV_PLSCAUX","AUX"),StrZero(aAux[nAux,5,nInd,3],2),"")
		cCodUnd := padr(aAux[nAux,1],3)                                                                     
		aadd(aUndLidas,cCodUnd)
		lFoundBD7 := BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+cCodUnd+cKeyAux)))                               

		If ! lFoundBD7           

			aRetUnd := PLSA720UND(cCodUnd)
			For nForUnd := 1 To Len(aRetUnd)
				cCodUnd := padr(aRetUnd[nForUnd],3)
				aadd(aUndLidas,cCodUnd)
				lFoundBD7 := BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+cCodUnd+cKeyAux)))
				If lFoundBD7
					Exit
				Endif
			Next //For nForUnd := 1 To Len(aRetUnd)

		Endif
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Define valores default para os parametros...                        Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If Empty(aAux[nAux,4])

			If lFoundBD7     

				BD7->(RecLock("BD7",.F.))
				If nValCop == 0
					nVlrBase := aAux[nAux,5,nInd,4]
				Else
					nVlrBase := nValCop
				Endif        

				nValorCheio := nVlrBase

				If BD6->BD6_PERCOP > 0
					If nValCop == 0 .Or. lEmValor .Or. lVlrACB
						If cFranquia <> "1"
							nVlrBase := (nVlrBase*BD6->BD6_PERCOP)/100
						Endif
					Endif   
				Endif

				nPerTad  := BD6->BD6_PERTAD

				If nValCop > 0    
					If lExiDis .and. !lUsPer
						nPercenEsp := BuscaPerc(aAux[nAux,1],aAux,nAux)
						nBase      := (nVlrBase*nPercenEsp)/100
						nValorCheio:= (nValorCheio*nPercenEsp)/100
						lExiDis    := .t.
					Elseif BD7->BD7_PERCEN == 0 .and. BD7->BD7_BLOPAG <> '1'.and. !lUsPer
						nPercenEsp := BuscaPerc(aAux[nAux,1],aAux,nAux)
						nBase      := (nVlrBase*nPercenEsp)/100
						nValorCheio:= (nValorCheio*nPercenEsp)/100
						lExiDis    := .t.
					Else
						nPercenEsp := BuscaPerc(aAux[nAux,1],aAux,nAux)
						nBase  := (nVlrBase*nPercenEsp)/100
						nValorCheio:= (nValorCheio*nPercenEsp)/100
						lUsPer := .t.
					Endif
				Else
					nPercenEsp := BD7->BD7_PERCEN
					nBase := nVlrBase                                   
				Endif   

				If nPerTad > 0
					If cFranquia <> "1"
						If cModCTX == "1"
							nVlrTAD  := (nBase*nPerTad)/100
						Else                              
							nVlrTAD  := (nValorCheio*nPerTad)/100
						Endif   
					Else
						nVlrTAD  := (nVlrTAXFr*nPercenEsp)/100
					Endif   
				Else
					nVlrTAD  := 0
				Endif   

				nVlrTOT := nBase+nVlrTAD

				If lBD7_CODUNC
					BD7->BD7_CODUNC	:= aAux[nAux,1]
					cCodUndNew		:= padr(aAux[nAux,1],3)
				Else         
					cCodUndNew := BD7->BD7_CODUNM
				Endif   
				BD7->BD7_PERPF  := BD6->BD6_PERCOP

				If lBD7_VLRBPF
					BD7->BD7_VLRBPF := round(nValorCheio,2)
				Endif   

				If BD6->BD6_VLRTAD == 0
					BD7->BD7_VLRTPF := round(nVlrTOT,2)
				Else                                      
					If lBD7_VLRTAD
						BD7->BD7_VLRTAD := round(nVlrTAD,2)
					Endif   
					BD7->BD7_VLRTPF := round(nVlrTot,2)
				Endif                   

				If AllTrim(cCodUndNew) $ GetNewPar("MV_PLSCPA","PA") 
					BD7->BD7_COEFPF := aAux[nAux,5,nInd,3]   
					BD7->BD7_TPCOPF := aAux[nAux,5,nInd,7]
				ElseIf AllTrim(cCodUndNew) $ GetNewPar("MV_PLSCAUX","AUX")              
					BD7->BD7_COEFPF := aAux[nAux,5,nInd,1]
					BD7->BD7_TPCOPF := aAux[nAux,5,nInd,7]
				Else                                          
					If nValCop == 0
						BD7->BD7_COEFPF := aAux[nAux,5,nInd,3]
						BD7->BD7_TPCOPF := aAux[nAux,5,nInd,7]
					Else
						BD7->BD7_COEFPF := nValCop
						BD7->BD7_TPCOPF := GetNewPar("MV_SIMB1","R$")
					Endif   
				Endif       

				If lBD7_RFTDEC
					If AllTrim(cCodUndNew) $ GetNewPar("MV_PLSCAUX","AUX")
						BD7->BD7_RFTDEC := BD7->BD7_COEFPF/100*(nQtdCH)
					ElseIf AllTrim(cCodUndNew) $ GetNewPar("MV_PLSCRCC","RCC")
						BD7->BD7_RFTDEC := aAux[nAux,9]
					ElseIf AllTrim(cCodUndNew) $ GetNewPar("MV_PLSCPA","PA")       
						BD7->BD7_RFTDEC := aAux[nAux,5,nInd,1]
					Else                                          
						BD7->BD7_RFTDEC := aAux[nAux,9]
					Endif
				Endif

				If lBD7_PRCHES
					BD7->BD7_PRCHES := nPrCbHEsp
				Endif   

				BD7->BD7_ALIPF  := aAux[nAux,5,nInd,2]
				BD7->BD7_FTMTPF := aAux[nAux,5,nInd,6]
				If lBD7_MAJORA
					BD7->BD7_MAJORA := BD6->BD6_MAJORA
				Endif
				BD7->(MsUnLock())          

			Else //If Empty(aAux[nAux,4])

				lDim := .T.
				If nValCop == 0
					nVlrBase := aAux[nAux,5,nInd,4]
				Else	
					nVlrBase := nValCop
				Endif        

				nValorCheio := nVlrBase

				If BD6->BD6_PERCOP > 0
					If nValCop == 0 .Or. lEmValor .Or. lVlrACB
						If cFranquia <> "1"
							nVlrBase := (nVlrBase*BD6->BD6_PERCOP)/100
						Endif
					Endif   
				Endif

				nPerTad  := BD6->BD6_PERTAD

				If nValCop > 0    
					nPercenEsp := BuscaPerc(aAux[nAux,1],aAux,nAux,.T.)
					nBase      := (nVlrBase*nPercenEsp)/100
					nValorCheio:= (nValorCheio*nPercenEsp)/100
					lExiDis    := .t.
				Else
					nPercenEsp := BuscaPerc(aAux[nAux,1],aAux,nAux,.T.)
					nBase 		:= nVlrBase                                   
				Endif   

				If nPerTad > 0
					If cFranquia <> "1"
						If cModCTX == "1"
							nVlrTAD  := (nBase*nPerTad)/100
						Else                              
							nVlrTAD  := (nValorCheio*nPerTad)/100
						Endif   
					Else
						nVlrTAD  := (nVlrTAXFr*nPercenEsp)/100
					Endif   
				Else
					nVlrTAD  := 0
				Endif   

				nVlrTOT := Round(nBase,2)+Round(nVlrTAD,2) // esse item foi adiconado pos estava ocorrendo varias criticas 540

				If aAux[nAux,1] == "DOP"
					lDim := .F.
					lDOP := .T.
				Endif   

				If lDim .and. !lEmValor //(!lEmValor, se a pessoa deletou o BD7, mas a base eh o total do ponto de entrada eu nao corrijo)
					BD6->(RecLock("BD6",.F.))
					BD6->BD6_VLRBPF := round(BD6->BD6_VLRBPF - nBase,2)
					BD6->BD6_VLRTAD := round(BD6->BD6_VLRTAD - nVlrTAD,2)
					BD6->BD6_VLRTPF := round(BD6->BD6_VLRTPF - nVlrTot,2)
					BD6->BD6_VLRPF  := round(BD6->BD6_VLRPF - nBase,2)
					If BD6->(BD6_VLRPF+BD6_VLRTAD) > BD6->BD6_VLRTPF
						BD6->BD6_VLRTPF := BD6->(BD6_VLRPF+BD6_VLRTAD)
					EndIf
					BD6->(MsUnLock())
					nTotalBD6 := round(nTotalBD6 - nVlrTot,2)
				Endif   

			Endif

		Endif

	Next //For nInd := 1 To Len(aAux[nAux,5])

Next //For nAux := 1 To Len(aAux)

nTotalTax	:= 0
nBaseBD7 	:= 0  
nLastBD7 	:= 0

BD7->(DbSetOrder(1))
If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))

   While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
                               xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

         If ! lDOP              
            If ascan(aUndLidas,BD7->BD7_CODUNM) > 0
               nTotalBD7 += BD7->BD7_VLRTPF             
               nTotalTax += BD7->BD7_VLRTAD
               nBaseBD7  += BD7->BD7_VLRBPF
            Endif   
         Else 
            BD7->(RecLock("BD7",.F.))
            BD7->BD7_VLRBPF := round(((BD7->BD7_VLRBPF*BD6->BD6_PRPRRL)/100),2)
            If BD7->BD7_VLRTAD > 0
               BD7->BD7_VLRTAD := round(((BD7->BD7_VLRTAD*BD6->BD6_PRPRRL)/100),2)
            Endif                                                       
            BD7->BD7_VLRTPF := round(((BD7->BD7_VLRTPF*BD6->BD6_PRPRRL)/100),2)
            BD7->(MsUnLock())
            nTotalBD7 += BD7->BD7_VLRTPF
            nTotalTax += BD7->BD7_VLRTAD
            nBaseBD7  += BD7->BD7_VLRBPF                   
         Endif   
         nLastBD7 := BD7->( Recno() )
         
   BD7->( DbSkip() )
   Enddo
   
Endif         

If ExistBlock("PLS720DOP")
	aRetDOP   := Execblock("PLS720DOP",.F.,.F.,{lDOP,nTotalBD7,nTotalTax,nBaseBD7})
	nTotalBD7 := aRetDOP[1]
	nTotalTax := aRetDOP[2]
	nBaseBD7  := aRetDOP[3]
Endif

If lDOP              
   	nTotalBD6 := nTotalBD7
	BD6->(RecLock("BD6",.F.))
		BD6->BD6_VLRBPF := nBaseBD7
		BD6->BD6_VLRTAD := nTotalTax
		BD6->BD6_VLRTPF := nTotalBD6
		BD6->BD6_VLRPF  := nTotalBD6-nTotalTax
	BD6->(MsUnLock())
Endif         
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё o correto esta sempre no BD6 ate um centavo eu corrijo
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд 
If (abs(nTotalBD7 - nTotalBD6) >= 0.01 .or. abs(nTotalBD7 - nTotalBD6) <= nPercDifa) .and. nLastBD7 <> 0 .and. nTotalBD6 <> nTotalBD7
	BD7->(DbGoTo(nLastBD7))
	If nTotalBD7 > nTotalBD6
		BD7->(RecLock("BD7",.F.))  
			BD7->BD7_VLRTPF -= (nTotalBD7 - nTotalBD6)
			BD7->BD7_VLRBPF -= (nTotalBD7 - nTotalBD6)
		BD7->(MsUnLock())
		nTotalBD7 := nTotalBD7 - (nTotalBD7 - nTotalBD6)
	Else
		BD7->(RecLock("BD7",.F.))                                                                
			BD7->BD7_VLRTPF += (nTotalBD6 - nTotalBD7)
			BD7->BD7_VLRBPF += (nTotalBD6 - nTotalBD7)
		BD7->(MsUnLock())                  
		nTotalBD6 := nTotalBD6 - (nTotalBD6 - nTotalBD7)
	Endif
Endif

If GetNewPar("MV_PLSUNI","0") == "1"
	PLSEQUGUI(BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO))
EndIf

If abs(nTotalBD7 - nTotalBD6) > nPercDifa           

   If  PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec) .And. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri032[1]} )
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Tenho que aumentar o valor do BD6 proporcionalmente
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд 
        If nTotalBD7 > nTotalBD6
          nPercAjus := ( (nTotalBD7-nTotalBD6) * 100 ) / nTotalBD6
          cTipoAjus := "+"
       Else
          nPercAjus := ( (nTotalBD6-nTotalBD7) * 100 ) / nTotalBD7
          cTipoAjus := "-"
       Endif   
       
       BD6->(RecLock("BD6",.F.))
	       If cTipoAjus == "+"
	          BD6->BD6_VLRBPF := Round(BD6->BD6_VLRBPF + ( ( BD6->BD6_VLRBPF * nPercAjus ) / 100 ),2)
	          BD6->BD6_VLRTAD := Round(BD6->BD6_VLRTAD + ( ( BD6->BD6_VLRTAD * nPercAjus ) / 100 ),2)
	          BD6->BD6_VLRTPF := Round(BD6->BD6_VLRTPF + ( ( BD6->BD6_VLRTPF * nPercAjus ) / 100 ),2)
	          BD6->BD6_VLRPF  := Round(BD6->BD6_VLRPF  + ( ( BD6->BD6_VLRPF  * nPercAjus ) / 100 ),2)
	       Else
	          BD6->BD6_VLRBPF := Round(BD6->BD6_VLRBPF - ( ( BD6->BD6_VLRBPF * nPercAjus ) / 100 ),2)
	          BD6->BD6_VLRTAD := Round(BD6->BD6_VLRTAD - ( ( BD6->BD6_VLRTAD * nPercAjus ) / 100 ),2)
	          BD6->BD6_VLRTPF := Round(BD6->BD6_VLRTPF - ( ( BD6->BD6_VLRTPF * nPercAjus ) / 100 ),2)
	          BD6->BD6_VLRPF  := Round(BD6->BD6_VLRPF  - ( ( BD6->BD6_VLRPF  * nPercAjus ) / 100 ),2)
	       Endif   
       BD6->(MsUnLock())

       If abs(nTotalBD7 - BD6->BD6_VLRTPF) > nPercDifa
          PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec,"0")
          aadd(aCri[2],{__aCdCri032[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
          aadd(aCri[2],{""   ,STR0079               ,"","","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Soma dos valores a cobrar dos subitens (BD7_VLRTPF) nao confere com valor do item (BD6_VLRTPF)"
          aadd(aCri[2],{""   ,STR0080               ,str(nTotalBD7,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Soma do BD7_VLRTPF"
          aadd(aCri[2],{""   ,STR0081               ,str(BD6->BD6_VLRTPF,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Soma do BD6_VLRTPF"
          lFlag := .T.
       Endif
       
       If PlQuatroCasas(aCampBD6,"BD6")
          PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec,"0")
          aadd(aCri[2],{__aCdCri032[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
          aadd(aCri[2],{""   ,STR0082,"","","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Campos do BD6 preenchidos com quatro casas decimais"
          lFlag := .T.
       Endif

   Endif
   
Endif

If BD6->(BD6_VLRPF+BD6_VLRTAD) <> BD6->BD6_VLRTPF

   PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec,"0")
   aadd(aCri[2],{__aCdCri032[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
   aadd(aCri[2],{""   ,STR0083,"","","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Soma dos valores de co-participaГЦo e taxa diferentes do total a ser cobrado"
   aadd(aCri[2],{""   ,STR0084,str(BD6->(BD6_VLRPF+BD6_VLRTAD),17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Co-Participacao + Taxa"
   aadd(aCri[2],{""   ,STR0085,str(BD6->BD6_VLRTPF,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Total da Co-Participacao"
   lFlag := .T.
   
Endif

If lFlag
   lRet := .F. //Houve pelo menos 1 critica...
Endif   
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fim da Rotina
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд 
Return({lRet,aCri[2]})
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA720IPDЁ Autor Ё Totvs		            Ё Data Ё 12.03.04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё XXX														  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720IPD(lConDel)
LOCAL cRet          
DEFAULT lConDel := .T.
If Type("oBrwBD6") == "O"
   cRet := PLSINCRE("BD6_SEQUEN",oBrwBD6,lConDel)
Else
   cRet := PLSINCRE("BD6_SEQUEN")
Endif   
Return(cRet)
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA720IP2Ё Autor Ё Totvs		            Ё Data Ё 12.03.04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё XXX														  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720IP2()
LOCAL cRet
If Type("oBrwBD6") == "O"
   cRet := oBrwBD6:FieldGet("BD6_SEQUEN")
Else        
   cRet := "001"
Endif       
Return(cRet)
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA720VPRЁ Autor Ё Totvs		            Ё Data Ё 12.03.04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё XXX														  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720VPR()
LOCAL lRet
LOCAL aVetTab
LOCAL aComEve
LOCAL cCodTab      
LOCAL cPLSREGANVE  := GetNewPar("MV_PLSRADP","1")
LOCAL dDatAnalise   		            
LOCAL cCodLoc      	:= ''
LOCAL cCodEsp      	:= ''
LOCAL cCodRda      	:= ''
local cTipoGuia		:= ''

If ExistBlock("PLSDATAN")
   cPLSREGANVE := ExecBlock("PLSDATAN",.F.,.F.,{BCL->BCL_TIPGUI,cPLSREGANVE})
Endif
                             
If Type('M->BE4_CODLOC')<> "U"
 	cCodLoc := M->BE4_CODLOC
Endif         
If Type('M->BD5_CODLOC')<> "U"
 	cCodLoc := M->BD5_CODLOC
Endif
If Type('M->BD5_CODRDA')<> "U"
 	cCodRda := M->BD5_CODRDA
Endif      
If Type('M->BD5_TIPGUI')<> "U"
 	cTipoGuia := M->BD5_TIPGUI
Endif

If Type('M->BE4_CODRDA')<> "U"
 	cCodRda := M->BE4_CODRDA
Endif      
If Type('M->BD5_CODESP')<> "U"
 	cCodEsp := M->BD5_CODESP
Endif      
If Type('M->BE4_CODESP')<> "U"
 	cCodEsp := M->BE4_CODESP
Endif
If Type('M->BE4_TIPGUI')<> "U"
 	cTipoGuia := M->BE4_TIPGUI
Endif

If cPLSREGANVE == "1" //data do evento
   If Type('M->BD6_DATPRO') == "D"          
       dDatAnalise := M->BD6_DATPRO
       If Empty(dDatAnalise)
       		IF Type('M->BD5_DATPRO') == "D"
        		dDatAnalise := M->BD5_DATPRO
        	ElseIf Type('M->BE4_DATPRO') == "D"
          		dDatAnalise := M->BE4_DATPRO
         	Endif
       Endif
   ElseIf Type('M->BD5_DATPRO') == "D"
          dDatAnalise := M->BD5_DATPRO
   ElseIf Type('M->BE4_DATPRO') == "D"
          dDatAnalise := M->BE4_DATPRO
   Else
          dDatAnalise := dDataBase
   Endif       
   If Empty(dDatAnalise)
      dDatAnalise := dDataBase
   Endif
Else //data da mudanca de fase/valorizacao
   dDatAnalise := dDataBase
Endif   

BR8->(DbSetOrder(1))
lRet := BR8->(MsSeek(xFilial("BR8")+M->BD6_CODPAD+M->BD6_CODPRO)) 

If lRet
   If BR8->BR8_ANASIN == "1"
      //procura para ver se existe composicao
      If lRet               
         aVetTab := PLSRETTAB(BR8->BR8_CODPAD,BR8->BR8_CODPSA,dDatAnalise,PLSINTPAD(),cCodRda,cCodEsp,"",cCodLoc,;
         				 			nil,nil,nil,nil,nil,nil,nil,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(cTipoGuia=='04'))
         
         lRet := aVetTab[1]
   
         If lRet
            cCodTab   := aVetTab[3]

            aComEve  := PLSCOMEVE(cCodTab,BR8->BR8_CODPAD,BR8->BR8_CODPSA,PLSINTPAD(),dDatAnalise)
         
            lRet := Len(aComEve) > 0
            If ! lRet
               Aviso( STR0086, ; //"Procedimento"
                       STR0087,; //"Procedimento informado invalido (parametros de pagamento na TDE ou Operadora Padrao)."
                       { "Ok" }, 2 ) 	                                                                    
            Endif 
         Else
            Aviso( STR0086, ; //"Procedimento"
                   STR0087,; //"Procedimento informado invalido (parametros de pagamento na TDE ou Operadora Padrao)."
                   { "Ok" }, 2 ) 	                                                                    
         Endif   
      Endif
   Else
      lRet := .F.
      Aviso( STR0086, ; //"Procedimento"
             STR0088,; //"O procedimento informado e sintetico. Nao pode ser digitado como movimento."
             { "Ok" }, 2 ) 	                                                                    
   Endif          
Else
   Help("",1,"REGNOIS")
Endif      

Return(lRet)
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA720IMPЁ Autor Ё Totvs		            Ё Data Ё 12.03.04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё XXX														  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720IMP()
LOCAL lRet    := .T.
//depois de um tempo retirar essa funcao.
//existe ainda por motivos de versao, p evitar NOFUNCW
lRet := PLSVLDNIMP(M->BD5_NUMIMP,M->BD5_CODRDA)
Return(lRet)        
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA720IPRЁ Autor Ё Totvs		            Ё Data Ё 12.03.04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё XXX														  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720IPR(lNew)                                                                               
LOCAL nOrdBD6   := BD6->(IndexOrd())
LOCAL cCodPadP  := Space(Len(BD6->BD6_CODPAD))
LOCAL cCodProP  := Space(Len(BD6->BD6_CODPRO))
LOCAL cPtoEnt	:= ""       
DEFAULT lNew	:= .F.
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona no item...                                                Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ! Inclui .And. BCI->BCI_TIPGUI == "01"
   BD6->(DbSetOrder(1))
   BD6->(MsSeek(xFilial("BD6")+BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV)))
   BD6->(DbSetOrder(nOrdBD6))                                                                  
   cCodPadP := BD6->BD6_CODPAD
   cCodProP := BD6->BD6_CODPRO
Endif              

If ExistBlock("PLS720PR")
   cPtoEnt := ExecBlock("PLS720PR",.F.,.F.)
   If ! Empty(cPtoEnt)
      cCodProP := cPtoEnt
   Endif   
Endif   

Return( Iif( lNew,{ cCodPadP,cCodProP },cCodProP ) )
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA720F3SЁ Autor Ё Totvs		            Ё Data Ё 12.03.04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё XXX														  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720F3S()
LOCAL aDados := {}
LOCAL aCabec := { {STR0128,"@C",40}, {STR0129,"@C",40} , {STR0130,"@C",200 } } //"Sequencia"###"Codigo"###"Descricao"
LOCAL nFor
LOCAL aRet
LOCAL lOK := .F.

For nFor := 1 To Len(oBrwBD6:aCols)
    If oBrwBD6:NotDel() .And. ;
       oBrwBD6:FieldGet("BD6_CODPAD",nFor)+oBrwBD6:FieldGet("BD6_CODPRO",nFor) <> M->BD6_CODPAD+M->BD6_CODPRO
       aadd(aDados,{oBrwBD6:FieldGet("BD6_SEQUEN",nFor),oBrwBD6:FieldGet("BD6_CODPRO",nFor),oBrwBD6:FieldGet("BD6_DESPRO",nFor)})
    Endif   
Next

If Len(aDados) == 0
   Help("",1,"PLSA720FE2")
   Return
Endif   

aRet := PLSCRIGEN(aDados,aCabec,STR0089,.F.) //"Selecione o Procedimento"

If aRet[1]
   BR8->(DbSetOrder(1))
   lOK := BR8->(MsSeek(xFilial("BR8")+M->BD6_CODPAD+aDados[aRet[2],2]))
Endif

If lOk .AND. BD6->(FieldPos("BD6_SEQREL")) > 0
	M->BD6_SEQREL := aDados[aRet[2],1]	
EndIf

Return(lOK)
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA720F3RЁ Autor Ё Totvs		            Ё Data Ё 12.03.04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё XXX														  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720F3R()
LOCAL nFor
LOCAL lRet := .F.

For nFor := 1 To Len(oBrwBD6:aCols)
    If oBrwBD6:NotDel() .And. ;
       ! Empty(oBrwBD6:FieldGet("BD6_CODPRO",nFor)) .And. ;
       oBrwBD6:FieldGet("BD6_CODPRO",nFor) == M->BD6_PROREL
       lRet := .T.
       Exit
    Endif   
Next

//Caso nao exista o procedimento na guia ele busca na tabela padrao
If ! lRet
	BR8->(DbSetOrder(1))
	lRet := BR8->(MsSeek(xFilial("BR8")+M->BD6_CODPAD+M->BD6_PROREL))
EndIf

If ! lRet
  Help("",1,"PLSA720FE3")   
Endif

Return(lRet)


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSA720B2  Ё Autor Ё Eduardo Motta     Ё Data Ё 30.11.2005 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Rotina que gera automaticamente o bloqueio nas getdados    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720B2()
Local cVar      := ReadVar()
Local cConteudo := &(SubSTr(cVar,1,6)+"_BLOPAG")  
Local cDesBlo   := &(SubSTr(cVar,1,6)+"_DESBPG")  
Local cMotBlo   := &(SubSTr(cVar,1,6)+"_MOTBPG")  
Local nFor

If cConteudo == "1"
   If ! Empty(cMotBlo)
      BCT->(DbSetOrder(1))
      BCT->(DbSeek(xFilial("BCT")+PLSINTPAD()+cMotBlo))
      cDesBlo := BCT->BCT_DESCRI
      &(SubStr(cVar,1,6)+"_DESBPG")  := cDesBlo
   Endif   
Else
   cDesBlo := Space(Len(cDesBlo)) 
   cMotBlo := Space(Len(cMotBlo)) 

   &(SubSTr(cVar,1,6)+"_DESBPG") := cDesBlo
   &(SubSTr(cVar,1,6)+"_MOTBPG") := cMotBlo
Endif                             

If Type("oBrwBD6") == "O"
   For nFor := 1 To Len(oBrwBD6:aCols)
      oBrwBD6:FieldPut("BD6_BLOPAG",cConteudo,nFor)
      oBrwBD6:FieldPut("BD6_DESBPG",cDesBlo,nFor)       
      oBrwBD6:FieldPut("BD6_MOTBPG",cMotBlo,nFor)       
   Next   
   oBrwBD6:Refresh()
EndIf

If Type("oBrwBD7") == "O"
   For nFor := 1 To Len(oBrwBD7:aCols)
      oBrwBD7:FieldPut("BD7_BLOPAG",cConteudo,nFor)
      oBrwBD7:FieldPut("BD7_DESBLO",cDesBlo,nFor)
      oBrwBD7:FieldPut("BD7_MOTBLO",cMotBlo,nFor)       
   Next   
   oBrwBD7:Refresh()
EndIf

Return .t.
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA720BPGЁ Autor Ё Totvs		            Ё Data Ё 12.03.04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё XXX														  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720BPG()
LOCAL lRet := .T.
Local nfor

If Type("oBrwBD7") == "O"
   For nFor := 1 To Len(oBrwBD7:aCols)
       If M->BD6_SEQUEN == oBrwBD7:FieldGet("BD7_SEQUEN",nFor)
          
          oBrwBD7:FieldPut("BD7_BLOPAG",M->BD6_BLOPAG,nFor)

          If M->BD6_BLOPAG == "0"
             oBrwBD7:FieldPut("BD7_DESBLO",Space(Len(M->BD6_DESBPG)),nFor)       
          Else
             oBrwBD7:FieldPut("BD7_DESBLO",M->BD6_DESBPG,nFor)
          Endif                                             
       
          If oBrwBD7:FieldPos("BD7_MOTBLO") > 0
             If M->BD6_BLOPAG == "0"
                oBrwBD7:FieldPut("BD7_MOTBLO",Space(Len(M->BD6_MOTBPG)),nFor)       
             Else
                oBrwBD7:FieldPut("BD7_MOTBLO",M->BD6_MOTBPG,nFor)
             Endif                                             
          Endif

       Endif   
   Next   
Endif   

Return(lRet)
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA720NF Ё Autor Ё Totvs		            Ё Data Ё 12.03.04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё XXX														  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720NF()   
LOCAL lRet := .F.
Local nfor

SD1->(DbSetOrder(1))
lRet := Vazio() .Or. SD1->(MsSeek(xFilial("SD1")+AllTrim(M->BD6_NF))) 

If lRet     
   M->BD6_VLRAPR := SD1->D1_CUSTO
   If Type("oBrwBD7") == "O"
      For nFor := 1 To Len(oBrwBD7:aCols)
          oBrwBD7:FieldPut("BD7_BLOPAG","1",nFor)
      Next
   Endif
Else
   Help("",1,"REGNOIS")
Endif

Return(lRet)
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSBD7RDA Ё Autor Ё Totvs		            Ё Data Ё 12.03.04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё XXX														  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSBD7RDA()
LOCAL cCodRdaOri := BCI->BCI_CODRDA
LOCAL cCodEspExe := BAX->BAX_CODESP
LOCAL aRetEspec           
LOCAL cCodRdaGuia := &(readvar())

If Type('M->BD7_CODESP') == "C"
   aRetEspec := PLSGTESPP(cCodRdaGUia)
   M->BD7_CODESP := aRetEspec[1]          
   M->BD7_DESESP := aRetEspec[2]
   lRefresh := .T.
Endif

Return(.T.)



/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSVLLCBD5Ё Autor Ё Tulio Cesar           Ё Data Ё 13.05.05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Validacao do local de atendimento...                       Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSVLLCBD5(cAlias)
LOCAL aRetFun 
LOCAL lRet := .T.
DEFAULT cAlias := "BD5"

If ! Empty( &('M->'+cAlias+'_LOCATE') )

   aRetFun := PLSVDLOCRD(&('M->'+cAlias+'_CODRDA'),&('M->'+cAlias+'_OPERDA'),&('M->'+cAlias+'_DATPRO'),Subs(&('M->'+cAlias+'_LOCATE'),1,3),"","")

   If ! aRetFun[1]
      lRet := .F.
      If Len(aRetFun) >= 2
         PLSMOVCRI("3",{},aRetFun[2])      
      Endif   
   Endif
Endif

Return(lRet)

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSVLESBD5Ё Autor Ё Tulio Cesar           Ё Data Ё 13.05.05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Validacao da especialidade...                              Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSVLESBD5()
LOCAL aRetFun 
LOCAL lRet := .T.
LOCAL nX

If ! Empty(M->BD5_CODESP)

   aRetFun := PLSVDESPRD(M->BD5_CODRDA,M->BD5_OPERDA,Subs(M->BD5_LOCATE,1,3),M->BD5_CODESP,M->BD5_DATPRO,"","")

   If ! aRetFun[1]
      lRet := .F.
      Help("",1,"PLSA090ESP")
   Endif
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualizando os campos de especialidade dos Eventos.Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддды
If Type("oBrwBD6") <> "U" .And. Type("oBrwBD7") <> "U" .And. lRet

	nCodBD6 := Ascan(oBrwBD6:aHeader,{|X| AllTrim(X[2]) == "BD6_CODESP"})
	nCodBD7	:= Ascan(oBrwBD7:aHeader,{|X| AllTrim(X[2]) == "BD7_CODESP"})
	nEspBD7	:= Ascan(oBrwBD7:aHeader,{|X| AllTrim(X[2]) == "BD7_DESESP"})
	
	If Len(oBrwBD6:aCols) > 0 .And. nCodBD6 > 0
		For nX:= 1 to Len(oBrwBD6:aCols)
			If Empty(oBrwBD6:aCols[nX,nCodBD6])
				oBrwBD6:aCols[nX,nCodBD6] := Iif(Type("M->BD5_CODESP") == "C",M->BD5_CODESP,Space(TamSX3("BD6_CODESP")[1]))
			Endif
		Next
	Endif
	
	If Len(oBrwBD7:aCols) > 0 .And. (nCodBD7 > 0 .And. nEspBD7 > 0)
		For nX:= 1 to Len(oBrwBD7:aCols)
			If Empty(oBrwBD7:aCols[nX,nCodBD7])
				oBrwBD7:aCols[nX,nCodBD7] := Iif(Type("M->BD5_CODESP") == "C",M->BD5_CODESP,Space(TamSX3("BD7_CODESP")[1]))
				oBrwBD7:aCols[nX,nEspBD7] := Iif(Type("M->BD5_CODESP") == "C",Posicione("BAQ",1,xFilial("BAQ")+BAX->BAX_CODINT+M->BD5_CODESP,"BAQ_DESCRI"),Space(TamSX3("BD7_DESESP")[1]))
			Endif
		Next
	Endif 
	
Endif

Return(lRet)
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA720VNDЁ Autor Ё Totvs		            Ё Data Ё 12.03.04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё XXX														  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720VND(cCodUnd)
LOCAL aConversao := {}
LOCAL nPos

//зддддддддддддддддддддддд©
//ЁTratamento de conversЦoЁ
//юддддддддддддддддддддддды

aConversao := { {"AUX","AUR"} , {"COP","COR"} , {"HM ","HMR"} , {"PA ","PAR"} , {"HM ","REA"}, {"HM ","PPM"}, {"FIL","FIL"},{"PA ","PAP"},{"PPM","REA"},{"DOP","DOP"},{"UCO","UCO"}  }


nPos := Ascan(aConversao,{|x| AllTrim(x[2]) == AllTrim(cCodUnd) })

If nPos > 0
   cCodUnd := aConversao[nPos,1]
Else
   nPos := Ascan(aConversao,{|x| AllTrim(x[1]) == AllTrim(cCodUnd) })   
   
   If nPos > 0                  
      cCodUnd := aConversao[nPos,2]
   Else
      ConOut(STR0090+cCodUnd+STR0091)        //"Nao foi possivel converter a unidade "###" favor entrar em contato com o Desenvolvimento."
   Endif   
Endif

Return(cCodUnd)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA720BOTЁ Autor Ё Tulio Cesar           Ё Data Ё 25.08.05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Exibe botoes para o tipo de guia consulta                  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
Executado via BCL_FUNBOT no layout configurador PLS contas medicas
/*/
Function PLSA720Bot(aBot)
LOCAL aButtons := {}   
LOCAL nOpc     
DEFAULT aBot := {}

If Len(aBot) >= 1
   nOpc := aBot[1]
Endif   

If Type('inclui') == "L" .And. ! Inclui
   aadd(aButtons,{"RELATORIO",{ || PLS720VITE("BD6",nOpc)  },STR0092}) //"Visualiza dados do evento"
   aadd(aButtons,{"RELATORIO",{ || PLS720VITE("BD7",nOpc)  },STR0093}) //"Visualiza dados da participacao do servico"
Endif   

Return(aButtons)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLS720VBD6Ё Autor Ё Tulio Cesar           Ё Data Ё 25.08.05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Visualiza dados do BD6/BD7 de uma guia de consulta         Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLS720VITE(cAlias,nOpc)
LOCAL aCfgLay    := {}
LOCAL cChave     := xFilial(cAlias)+BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV)
LOCAL oDlg
LOCAL bOk        := { || oDlg:End() }
LOCAL aCampos    := {}
LOCAL aHeader    := {}
LOCAL aCols      := {}  
LOCAL aVetTrab   := {}
LOCAL oBrwBrowse
Local nFor
Local nAux
LOCAL aButton	:= {}

DEFAULT nOpc := K_Alterar

&(cAlias)->(DbSetOrder(1))
If &(cAlias)->(DbSeek(cChave))

   aCfgLay := PLSA500FIL(PLSINTPAD(),"02","1")
   
   For nFor := 1 To Len(aCfgLay)
       If aCfgLay[nFor,1] == cAlias
          aCampos := aCfgLay[nFor,4]
       Endif          
   Next              

   SX3->(DbSetOrder(2))
   For nAux := 1 To Len(aCampos)
       SX3->(MsSeek(aCampos[nAux]))
           
       If PLSCHKNIV(.T.)
          aadd(aHeader,{X3TITULO(),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,;
                        SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,;
                        SX3->X3_ARQUIVO,SX3->X3_CONTEXT})
       Endif                 
   Next                  
   
   Store COLS cAlias TO aCols FROM aHeader VETTRAB aVetTrab ;
   While cChave == xFilial(cAlias)+&(cAlias+"->"+cAlias+"_CODOPE")+&(cAlias+"->"+cAlias+"_CODLDP")+&(cAlias+"->"+cAlias+"_CODPEG")+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV") 
   
   DEFINE MSDIALOG oDlg TITLE PLSRetTit(cAlias) FROM 008.0,010.3 TO 034.4,100.3
   
   
   	oBrwBrowse := TPLSBrw():New(015,005,350,195,nil,oDlg,nil,,nil,nil,nil,.T.,nil,.T.,nil,aHeader,aCols,;
                                .F.,cAlias,nOpc,PLSRetTit(cAlias),nil,nil,nil,aVetTrab,nil,nil)
                         
   ACTIVATE MSDIALOG oDlg ON INIT EnChoiceBar(oDlg,bOK,bOK,.F.)
   
   If nOpc == K_Alterar
      oBrwBrowse:Grava()
   Endif
	Else
   MsgStop(STR0094)    //"Nao foi encontrado o evento desta guia"
Endif

Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁAnalisabloЁ Autor Ё Tulio Cesar           Ё Data Ё 25.08.05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Analisa bloqueio                                           Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function AnalisaBlo(cTipo)
//cTipo "1" desbloquear bloquear apos fazer os calculos para enviar para conferencia
//cTipo "0" voltar  a bloquear ao retornar a fase...

If BD6->(FieldPos("BD6_ENVCON")) > 0
   If BD6->BD6_ENVCON == "1"  .and. !BD6->BD6_MOTBPG$"066/067/068"
      BD6->(RecLock("BD6",.F.))
      If cTipo == "1"
         BD6->BD6_BLOPAG := "0"
      Else
         BD6->BD6_BLOPAG := "1"
      Endif   
      BD6->(MsUnLock())
   Endif   
                
   BD7->(DbSetOrder(1))
   If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
      While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
                                  xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
                                      
            If BD6->BD6_ENVCON == "1" .and. !BD6->BD6_MOTBPG$"066/067/068"
               BD7->(RecLock("BD7",.F.))
               If cTipo == "1"         
                  BD7->BD7_BLOPAG := "0"
               Else
                  BD7->BD7_BLOPAG := "1"
               Endif   
               BD7->(MsUnLock())            
            Endif   
          
         
      BD7->(DbSkip())
      Enddo
   Endif                                
Endif   

Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁLimSEQPFGUЁ Autor Ё Tulio Cesar           Ё Data Ё 25.08.05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Limpa seqpf das guias...                                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function LimSEQPFGU(cAlias)

DbSelectArea(cAlias)
RecLock(cAlias,.F.)
&(cAlias+"->"+cAlias+"_SEQPF") := ""
MsUnLock()

BD6->(DbSetOrder(1))
If BD6->(MsSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))
   While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
                               xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))

         BD6->(RecLock("BD6",.F.))
         BD6->BD6_SEQPF := ""
         BD6->(MsUnLock())
     
   BD6->(DbSkip())
   Enddo
Endif   
          
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё PLS720GGLЁ Autor Ё Tulio Cesar           Ё Data Ё 13.10.05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Limpa seqpf das guias...                                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLS720GGL(cTipo)
LOCAL nRet       := 0
LOCAL nOrdBDX    := BDX->(IndexOrd())
LOCAL nOrdBD7    := BD7->(IndexOrd())
LOCAL lGloValor  := .F. 
LOCAL nPerGloVlr := 0
LOCAL nVlrGloVlr := 0
LOCAL nVlrPagTot := 0

If Type('cChaveACT') <> "C" //plsa500 nao atualizado, sair por seguranca... retirar apos um periodo
   If cTipo == "1"
      nRet := 100
   Else
      nRet := M->BDX_VLRMAN
   Endif       
   Return(nRet)
Endif

BDX->(DbSetOrder(1))
If BDX->(DbSeek(xFilial("BDX")+cChaveACT+M->BDX_CODPAD+M->BDX_CODPRO+M->BDX_SEQUEN))
   While ! BDX->(Eof()) .And. BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV+BDX_CODPAD+BDX_CODPRO+BDX_SEQUEN) == ;
                               xFilial("BDX")+cChaveACT+M->BDX_CODPAD+M->BDX_CODPRO+M->BDX_SEQUEN
                               
         If BDX->BDX_CODGLO == __aCdCri049[1]
            lGloValor := .T.
            Exit
         Endif   

   BDX->(DbSkip())
   Enddo
Endif           

If lGloValor
   BD7->(DbSetOrder(1))
   If BD7->(DbSeek(xFilial("BD7")+cChaveACT+M->BDX_SEQUEN))
      While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
                                  xFilial("BD7")+cChaveACT+M->BDX_SEQUEN

            If BD7->BD7_BLOPAG <> "1"
               nVlrPagTot += BD7->BD7_VLRPAG
               nVlrGloVlr += BD7->BD7_VLRGLO
            Endif   
            
      BD7->(DbSkip())
      Enddo
   Endif      
   
   nPerGloVlr := (nVlrGloVlr*100)/nVlrPagTot
Endif

If cTipo == "1"
   If ! lGloValor
      nRet := 100
   Else
      nRet := nPerGloVlr
   Endif   
Else
   If ! lGloValor
      nRet := M->BDX_VLRMAN
   Else
      nRet := nVlrGloVlr
   Endif   
Endif       

BDX->(DbSetOrder(nOrdBDX))
BDX->(DbGoTo(nOrdBDX))

BD7->(DbSetOrder(nOrdBD7))
BD7->(DbGoTo(nOrdBD7))


Return(nRet)

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё PLS720ZCBЁ Autor Ё Tulio Cesar           Ё Data Ё 13.10.05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Limpa a composicao de cobranca de uma guia                 Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLS720ZCB(cTipo,cChaveGui,cAlias,lPosBD6,lPosRec)
LOCAL lDoppler		:= .F.
LOCAL cTipoGuia		:= &(cAlias+"->"+cAlias+"_TIPGUI")
LOCAL nRegBD6		:= 0
LOCAL nOldOrdBD6	:= BD6->(IndexOrd())
LOCAL nOldRecBD6	:= BD6->(Recno())
LOCAL lBD6_VLTXPG	:= BD6->(FieldPos("BD6_VLTXPG")) > 0 
LOCAL lBD6_CNTCOP	:= BD6->(FieldPos("BD6_CNTCOP")) > 0 
LOCAL lBD6_CDTBRC	:= BD6->(FieldPos("BD6_CDTBRC")) > 0
LOCAL lBD6_PAGRDA	:= BD6->(FieldPos("BD6_PAGRDA")) > 0
LOCAL lBD6_VRPRDA	:= BD6->(FieldPos("BD6_VRPRDA")) > 0
LOCAL lBD6_CONSFR	:= BD6->(FieldPos("BD6_CONSFR")) > 0
LOCAL lBD6_F_VLPF	:= BD6->(FieldPos("BD6_F_VLPF")) > 0
LOCAL lBD7_VLTXPG	:= BD7->(FieldPos("BD7_VLTXPG")) > 0
LOCAL lBD7_VTXPCT	:= BD7->(FieldPos("BD7_VTXPCT")) > 0
LOCAL lBD7_PRTXPG	:= BD7->(FieldPos("BD7_PRTXPG")) > 0
LOCAL lBD7_PRCHES	:= BD7->(FieldPos("BD7_PRCHES")) > 0
LOCAL lBD7_VLRTAD	:= BD7->(FieldPos("BD7_VLRTAD")) > 0
LOCAL lBD7_CODUNC	:= BD7->(FieldPos("BD7_CODUNC")) > 0
LOCAL lBD7_RFTDEC	:= BD7->(FieldPos("BD7_RFTDEC")) > 0
LOCAL lBD7_VLRBPF	:= BD7->(FieldPos("BD7_VLRBPF")) > 0
Local cSequen	:=If(Len(Alltrim(cChaveGui))=25,"",BD6->BD6_SEQUEN)      // tratamento para que a analise de glosa seja mais rapida para os itens de mais 1500 procedimentos numa guia 
DEFAULT lPosBD6	:= .F.
DEFAULT lPosRec	:= .F.

If lPosBD6
   nRegBD6 := BD6->( Recno() )
Endif

If BCL->BCL_TIPGUI <> cTipoGuia
	BCL->( DbSetOrder(1) )
	BCL->( MsSeek(xFilial("BCL")+PLSINTPAD()+cTipoGuia) )
	If ! BCL->( Found() )
		Conout("SIGAPLS - "+STR0095+" ["+cChaveGui+"]") //"TipoGuia invalido Chave"
	Endif
EndIf

BD6->( DbSetOrder(1) )
If BD6->( MsSeek(xFilial("BD6")+cChaveGui) )

	While ! BD6->( Eof() ) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+Iif(!Empty(cSequen),BD6_SEQUEN,'')) == xFilial("BD6")+cChaveGui

		lDoppler := ProcDop(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB)
		If lDoppler .And. cTipo <> "3"
			BD6->(DbSkip())
			Loop
		Endif

		If lPosBD6 .And. nRegBD6 <> BD6->(Recno())
			BD6->(DbSkip())
			Loop
		Endif

		BD6->(RecLock("BD6",.F.))
		If cTipo $ "2,3" //Pagamento ou ambos...
			BD6->BD6_VLRPAG := 0
			BD6->BD6_VLRMAN := 0
			BD6->BD6_VLRGLO := 0
			BD6->BD6_VLRBPR := 0
			BD6->BD6_CODTAB := ""
			BD6->BD6_PERHES := 0 
			If lBD6_VLTXPG
				BD6->BD6_VLTXPG := 0
			Endif   
		Endif
		If cTipo $ "1,3" //Cobranca ou ambos...
			BD6->BD6_VLRTAD := 0
			BD6->BD6_VLRPF  := 0
			BD6->BD6_VLRBPF := 0
			BD6->BD6_PERTAD := 0
			BD6->BD6_VLRTPF  := 0
			BD6->BD6_ALIAPF := ""
			BD6->BD6_PERCOP := 0
			If lBD6_CNTCOP
				BD6->BD6_CNTCOP := ""
			Endif   
			BD6->BD6_TPPF   := ""
			If lBD6_CDTBRC
				BD6->BD6_CDTBRC := ""
			Endif   
			BD6->BD6_ALIATB := ""
			If lBD6_PAGRDA .And. lBD6_VRPRDA
				BD6->BD6_PAGRDA := ""
				BD6->BD6_VRPRDA := 0
			Endif   
			If lBD6_CONSFR
				If lBD6_F_VLPF
					BD6->BD6_F_VLPF := 0
				Endif
				BD6->BD6_CONSFR := "0"
				BD6->BD6_F_VLOR := 0
				BD6->BD6_F_VFRA := 0
				BD6->BD6_F_PPER := 0
				BD6->BD6_F_TXOR := 0
				BD6->BD6_F_TOOR := 0
				BD6->BD6_F_POTX := 0
			Endif                  
		Endif
		BD6->(MsUnLock())

		BD7->(DbSetOrder(1))
		If BD7->(MsSeek(xFilial("BD7")+cChaveGui+BD6->BD6_SEQUEN))

			While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == xFilial("BD7")+cChaveGui+BD6->BD6_SEQUEN

				If ! lDoppler

					BD7->(RecLock("BD7",.F.))
					If cTipo $ "2,3" //Pagamento ou ambos...
						BD7->BD7_VLRPAG := 0
						BD7->BD7_VLRMAN := 0
						BD7->BD7_VLRBPR := 0
						BD7->BD7_VLRGLO := 0
						BD7->BD7_COEFUT := 0
						BD7->BD7_PERCEN := 0
						BD7->BD7_PERHES := 0
						BD7->BD7_ALIAUS := ""                                       
						BD7->BD7_DESERR := ""
						If lBD7_VLTXPG
							BD7->BD7_VLTXPG := 0
						Endif
						If lBD7_VTXPCT
							BD7->BD7_VTXPCT := 0
						Endif
						If lBD7_PRTXPG
							BD7->BD7_PRTXPG := 0
						Endif             
					Endif

					If cTipo $ "1,3" //Cobranca ou ambos...
						BD7->BD7_VLRTPF := 0
						BD7->BD7_COEFPF := 0
						BD7->BD7_TPCOPF := ""
						BD7->BD7_PERPF  := 0
						If lBD7_PRCHES
							BD7->BD7_PRCHES := 0
						EndIf    
						BD7->BD7_ALIPF  := ""
						BD7->BD7_FTMTPF := 0 
						BD7->BD7_DESCRI := ""                              
						If lBD7_VLRTAD
							BD7->BD7_VLRTAD := 0
						Endif   
						If lBD7_CODUNC
							BD7->BD7_CODUNC := ""
						Endif   
						If lBD7_RFTDEC
							BD7->BD7_RFTDEC := 0
						Endif   
						If lBD7_VLRBPF
							BD7->BD7_VLRBPF := 0
						Endif   
					Endif

					BD7->(MsUnLock())

				Else
					BD7->(RecLock("BD7",.F.))
					BD7->(DbDelete())                 
					BD7->(MsUnLock())
				Endif  

				BD7->(DbSkip())

			Enddo//BD7

		Endif      

		If lDoppler

			PLS720IBD7(&(cAlias+"->"+cAlias+"_PACOTE"),BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
				BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",BD6->BD6_SEQUEN,;
				BCL->BCL_CDORIT,BCL->BCL_TIPGUI,BD6->BD6_DATPRO)

		Endif

		BD6->(DbSkip())

	Enddo       

Endif   

If lPosRec                   
	BD6->(DbGoTo(nOldRecBD6))
	BD6->(DbSetOrder(nOldOrdBD6))                                                                                                     
Endif

Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё BuscaPercЁ Autor Ё Daher			        Ё Data Ё 13.10.05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Busca o total de um subitem em uma guia                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function BuscaPerc(cCodUnd,aDadosCob,nAux,lVar)
LOCAL nVlrTotal := 0
LOCAL nValorUnd := 0
LOCAL nFor
LOCAL nInd           
LOCAL nRetPer := 100
LOCAL nRecBD7 := BD7->(Recno())
LOCAL nOrdBD7 := BD7->(IndexOrd())
LOCAL lFoundBD7 := .F.
LOCAL aRetUnd	:= {}
LOCAL cKeyAux   := ""
LOCAL nForUnd	:= 1
DEFAULT lVar    := .F.
For nFor := 1 To Len(aDadosCob)
   For nInd := 1 To Len(aDadosCob[nFor,5])
       
       BD7->(DbSetOrder(1))
       cKeyAux := IF(alltrim(aDadosCob[nFor,1])$GetNewPar("MV_PLSCAUX","AUX"),StrZero(aDadosCob[nFor,5,nInd,3],2),"")
        
       cCodUnd   := padr(aDadosCob[nFor,1],3)                                                                     
       lFoundBD7 := BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+;
                                               BD6_SEQUEN+cCodUnd+cKeyAux)))                               
       If ! lFoundBD7           
           aRetUnd := PLSA720UND(cCodUnd)
           For nForUnd := 1 To Len(aRetUnd)
               cCodUnd   := padr(aRetUnd[nForUnd],3)
               lFoundBD7 := BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+;
                                  BD6_SEQUEN+cCodUnd+cKeyAux)))
               If lFoundBD7
                  Exit
               Endif
           Next                         
       Endif
       If lFoundBD7 .or. lVar
       		nVlrTotal += aDadosCob[nFor,5,nInd,1]
       Endif
       If nFor == nAux
          nValorUnd := aDadosCob[nFor,5,nInd,1]
       Endif
   Next
Next           

If nVlrTotal > 0 .And. nValorUnd > 0
   nRetPer := (nValorUnd*100)/nVlrTotal
Endif

BD7->(DbGoTo(nRecBD7))
BD7->(DbSetOrder(nOrdBD7))
   
Return(nRetPer)

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё ProcDop  Ё Autor Ё Tulio			        Ё Data Ё 13.10.05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Indica se o procedimento eh do tipo doppler                Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function ProcDop(cCodPad,cCodPro,cCodTab)
LOCAL lRet    := .F.
LOCAL nOrdBD4 := BD4->(IndexOrd())
LOCAL nRecBD4 := BD4->(Recno())

If !Empty(cCodTab)
	BD4->(DbSetOrder(1))
	lRet :=  BD4->(DbSeek(xFilial("BD4")+PLSINTPAD()+cCodTab+cCodPad+cCodPro+"DOP"))
Endif

If !lRet .and. !Empty(BD6->BD6_PROREL)	
	aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,;
 						 BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,BD6->BD6_SUBESP,BD6->(BD6_CODLOC+BD6_LOCAL),;
     					 BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"1","1",nil,nil,nil,nil,(BD6->BD6_TIPGUI=='04'))
	If aCodTab[1] 
		lRet :=  BD4->(DbSeek(xFilial("BD4")+PLSINTPAD()+aCodTab[3]+cCodPad+cCodPro+"DOP"))
	Endif                
	
Endif

BD4->(DbGoTo(nRecBD4))
BD4->(DbSetOrder(nOrdBD4))

Return(lRet)



/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё PLSA720UND| Autor Ё Daher				 Ё Data Ё 03.07.05 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Indica as unidades equivalentes em tabelas diferentes      Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Function PLSA720UND(cCodUnd)
LOCAL aConversao := {}
LOCAL aRet := {}
LOCAL nFor

aConversao := { {"AUX","AUR"} , {"COP","COR"} , {"COP","UCO"}, {"HM ","HMR"} , {"PA ","PAR"} , {"HM ","REA"},;
                {"HM ","PPM"}, {"FIL","FIL"},{"PA ","PAP"}, {"PPM","REA" }, {"PPM","HMR"} }
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё PL720AUND permite o usuario manipular/adicionar novos De-Paras entre participacoes Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ExistBlock("PL720AUND")
	aConversao := ExecBlock("PL720AUND",.F.,.F.,{aConversao})
EndIf

For nFor := 1 To Len(aConversao)
    If Alltrim(aConversao[nFor,1]) == AllTrim(cCodUnd)
       aadd(aRet,aConversao[nFor,2])
    Endif   

    If Alltrim(aConversao[nFor,2]) == AllTrim(cCodUnd)
       aadd(aRet,aConversao[nFor,1])
    Endif                                 
Next

Return(aRet)


/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё PLCrProGen| Autor Ё Daher				 Ё Data Ё 03.07.05 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Dada uma guia crio o proc generico nela                    Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
//aChaUlGu - [1] - BE4 ou BD5 [2] - chave do BE4 ou BD5
//antes desta funcao tem que ter certeza que PLDADUSR fui carregado
function PLCrProGen(aChaUlGu,cCodPro,cAuxDat,cSequen,nVia,nRgGrImp,cLote,cNota,lConverProc,cUniOri)
LOCAL cAlias    := ""
LOCAL cChave    := ""
LOCAL nForCpo   := 1
LOCAL cMacro    := ""
LOCAL cCampoOri := ""
LOCAL aCposPad  := {}
LOCAL dDataPro  := stod("")
LOCAL cGrpEmpInt:= GetNewPar("MV_PLSGEIN","0050")	    		
LOCAL aCodTab   := {}
LOCAL lAjusBR8  := .F.
LOCAL aCpoNiv   := {}                           
LOCAL nFor		:= 1 
LOCAL aDadUsr   := PLSGETUSR() 
LOCAL cCodPla   := If(Len(aDadUsr)>=11,aDadUsr[11],BA3->BA3_CODPLA)
DEFAULT cCodPro := "" 
DEFAULT cAuxDat := "" 
DEFAULT cSequen := "" 
DEFAULT nVia    := 1 
DEFAULT nRgGrImp:= 1 
DEFAULT cLote   := "" 
DEFAULT cNota   := "" 
DEFAULT lConverProc := .F.
DEFAULT cUniOri := PlsIntPad()
if !Empty(cAuxDat)
	dDataPro := ctod(subs(cAuxDat,9,2)+"/"+subs(cAuxDat,6,2)+"/"+subs(cAuxDat,1,4))
Endif
If Len(aChaUlGu) >= 2
    
	lAjusBR8 := PLBusProTab(cCodPro,.T.,cAuxDat,dDataPro,lConverProc,cUniOri)

	cAlias   := aChaUlGu[1]
	cChave   := aChaUlGu[2]
	aCposPad := Eval( { || DbSelectArea(cAlias), DbStruct() })
	DbSetOrder(1)
	DbSeek(xFilial(cAlias)+cChave)
    
    aCpoNiv := PLSUpCpoNv(BR8->BR8_CODPAD,BR8->BR8_CODPSA,"BD6")
    
    For nFor := 1 To Len(aCpoNiv)
       &(aCpoNiv[nFor,1]) := (aCpoNiv[nFor,2])
    Next 
   
	BD6->(RecLock("BD6",.T.))                                             
   
		For nForCpo := 1 To Len(aCposPad)
		       cMacro := ("BD6->BD6_"+Subs(aCposPad[nForCpo,1],5,10))
		       If Type(cMacro) <> "U" 
		          cCampoOri := cAlias+"->"+cAlias+"_"+Subs(aCposPad[nForCpo,1],5,10)
		          &(cMacro) := &(cCampoOri)
		       Endif   
		Next     
	  
	   BD6->BD6_FILIAL := xFilial("BD6")
	   BD6->BD6_CODPLA := cCodPla
	   BD6->BD6_TPGRV  := "4"
	   BD6->BD6_CODPAD := BR8->BR8_CODPAD
	   BD6->BD6_CODPRO := BR8->BR8_CODPSA
   	   BD6->BD6_DESPRO := BR8->BR8_DESCRI
	   BD6->BD6_ORIMOV := &(cAlias+"->"+cAlias+"_ORIMOV")
	   BD6->BD6_NIVEL  := BR8->BR8_NIVEL         
	   BD6->BD6_STATUS := "1"
	   BD6->BD6_MODCOB := BA3->BA3_MODPAG
	   BD6->BD6_TIPUSR := If(BG9->BG9_TIPO=="1",BA3->BA3_TIPOUS,IF(BQC->BQC_ENTFIL=="1","3",BA3->BA3_TIPOUS))
	   BD6->BD6_INTERC := If(BA3->BA3_CODEMP==cGrpEmpInt,"1","0") 
	   BD6->BD6_TIPINT := If(BA3->BA3_CODEMP==cGrpEmpInt,BT5->BT5_TIPOIN,"0") 
	   BD6->BD6_OPEORI := BA1->BA1_OPEORI
	   BD6->BD6_CHVNIV := ""
	   BD6->BD6_NIVAUT := ""
	   BD6->BD6_SEQIMP := cSequen                      
	   BD6->BD6_SEQUEN := "001" //sempre soh tem 1 proc                  
	   BD6->BD6_BLOPAG := "1"   //nunca pago o proc generico
       
       aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,;
                        	BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,BD6->BD6_SUBESP,BD6->(BD6_CODLOC+BD6_LOCAL),;
     					    	BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"1","1",nil,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(BD6->BD6_TIPGUI=='04'))
	
	   If aCodTab[1]
	      BD6->BD6_CODTAB := aCodTab[3]
	      BD6->BD6_ALIATB := aCodTab[4]
	   Endif
   
	   BD6->BD6_DATPRO := dDataPro
	   BD6->BD6_VIA    := StrZero(Val(nVia),1)
	   
	   If BD6->BD6_VIA >= "1"
	      BGR->(DbSetOrder(2))
	      If BGR->(MsSeek(xFilial("BGR")+PLSINTPAD()+BD6->BD6_VIA))
	         BD6->BD6_PROCCI := "1" //Somente pelo fato de vir como via de acesso
	         BD6->BD6_PERVIA := BGR->BGR_PERC
	      Else
	         BGR->(DbSetOrder(1))
	         If BGR->(MsSeek(xFilial("BGR")+PLSINTPAD()+BD6->BD6_VIA))
	            BD6->BD6_PROCCI := "1" //Somente pelo fato de vir como via de acesso
	            BD6->BD6_PERVIA := BGR->BGR_PERC
	         Endif
	      Endif
	   Endif   
		   
	   If lAjusBR8
	      BD6->BD6_CODERR := cCodPro
	   Endif              
   
	   IF     nRgGrImp == 1
	          BD6->BD6_NUMIMP := Subs(cLote,4,5)+cNota
	   ElseIf nRgGrImp == 2
	          BD6->BD6_NUMIMP := cNota
	   ElseIf nRgGrImp == 3
	          BD6->BD6_NUMIMP := cUniOri+cNota
	   Endif   
	  
   BD6->(MsUnLock())     
    
   PLS720IBD7(&(cAlias+"->"+cAlias+"_PACOTE"),BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
              BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",BD6->BD6_SEQUEN,;
              &(cAlias+"->"+cAlias+"_ORIMOV"),BD6->BD6_TIPGUI,BD6->BD6_DATPRO,nil,nil,"1")
              
Endif

return          
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Funcao   ЁPLBusProTab Ё Autor Ё Tulio             Ё Data Ё 01.06.2005 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё de para procedimento cbhpm                                 Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
daher - generalizacao
/*/
Function PLBusProTab(cCodSer,lChkGen,cAuxDat,dDatPro,lConverProc,cUniOri,cCodProGen,cCodPadCon,cCodPad)
LOCAL lAjusBR8      := .F.
LOCAL lFoundBR8     := .F.                 
LOCAL lFindDePa     := .F.
DEFAULT cAuxDat     := ""  //PLSA500GCF("R504","DT_SERVICO")
DEFAULT dDatPro     := StoD(cAuxDat)
DEFAULT lConverProc := .F.
DEFAULT cCodPadCon  := ""                                                       
DEFAULT cUniOri     := PlsIntPad()                                             
DEFAULT cCodSer     := ""
DEFAULT cCodProGen  := cCodSer
DEFAULT cCodPad	  := ""

If ValType(cCodPadCon) <> "C"
   cCodPadCon := ""
Endif   

If ValType(cCodSer) <> "C"
   cCodSer := ""
Endif   

//lConverProc  se converte ou nao...
If lConverProc
   BW0->(DbSetOrder(1))
   If BW0->(DbSeek(xFilial("BW0")+cCodPadCon+cCodSer))
      cCodSer := Subs(Alltrim(BW0->BW0_CODPR2),1,8)
   Else
	  SIX->(DbSetOrder(1))
      If SIX->(DbSeek("BW02"))
         BW0->(DbSetOrder(2))
         If BW0->(DbSeek(xFilial("BW0")+cCodPadCon+cCodSer))
            cCodSer := Subs(Alltrim(BW0->BW0_CODPR1),1,8)
         Endif
      Else
         Conout("SIGAPLS - "+STR0096) //"Favor entrar em contato com o suporte para criar indice 2 do arquivo BW0."
      Endif
   Endif
Endif          

//Ponto de Entrada para troca do Procedimento
If ExistBlock("PLS500PSA")
	cCodSer := ExecBlock("PLS500PSA",.F.,.F.,{cCodSer,cUniOri,dDatPro,BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)})
Endif

If !Empty(cCodPad)
	BR8->(DbSetOrder(1))                           
	lFoundBR8 := BR8->(MsSeek(xFilial("BR8")+cCodPad+cCodSer))	
Endif

If ! lFoundBR8
	BR8->(DbSetOrder(3))                           
	lFoundBR8 := BR8->(MsSeek(xFilial("BR8")+cCodSer))
Endif

If ! lFoundBR8      
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Implementada opcao de vigencias para o De/Para Intercambio Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If PlsAliasExi("B1M")
		PLDeParINT(cCodPad,cCodSer,dDatPro,@lFindDePa,"R") 
		If lFindDePa
			BR8->(DbSetOrder(1))   
			lFoundBR8 := BR8->(MsSeek(xFilial("BR8")+B1M->(B1M_CODPAD+B1M_CODPSA)))		
		EndIf
	EndIf
	If !lFoundBR8
		BR8->(DbSetOrder(5))
		lFoundBR8 := BR8->(MsSeek(xFilial("BR8")+cCodSer))
	EndIf	
Endif

If ! lFoundBR8
   BR8->(DbSetOrder(3))                           
   lFoundBR8 := BR8->(MsSeek(xFilial("BR8")+cCodSer))
Endif   

If ExistBlock("PLS500PR")
   lFoundBR8 := ExecBlock("PLS500PR",.F.,.F.,{lFoundBR8,cCodSer})
Endif   

If lChkGen .And. ! lFoundBR8
   BR8->(DbSetOrder(3))
   lFoundBR8 := BR8->(MsSeek(xFilial("BR8")+cCodProGen))
   lAjusBR8  := .T.
Endif

Return(lAjusBR8)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Funcao   ЁPlPagNaRDA  Ё Autor Ё Daher	          Ё Data Ё 20.02.2006 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Trata pagamento na RDA		                              Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function PlPagNaRDA(lBD6_PAGRDA,lBD6_VRPRDA)
LOCAL nVlrTot   := 0
LOCAL nSomaPerc := 0
LOCAL lPagAlgum := .F.
LOCAL nRecBD7	:= 0
Default lBD6_PAGRDA := BD6->(FieldPos("BD6_PAGRDA")) > 0
Default lBD6_VRPRDA := BD6->(FieldPos("BD6_VRPRDA")) > 0
   
If lBD6_PAGRDA .And. lBD6_VRPRDA .And. BD6->BD6_PAGRDA == "1"
   nVlrTot := 0
   BD7->(DbSetOrder(1))
   If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
      While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
                                  xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

			If BD7->BD7_VLRPAG > 0
            BD7->(RecLock("BD7",.F.))
            BD7->BD7_VLRPAG := BD7->BD7_VLRPAG - round(( (BD6->BD6_VRPRDA*BD7->BD7_PERCEN)/100 ),2)
            BD7->BD7_VLRGLO += round(( (BD6->BD6_VRPRDA*BD7->BD7_PERCEN)/100 ),2)
            BD7->(MsUnLock())            
	        Endif
            nVlrTot += BD7->BD7_VLRPAG
      BD7->(DbSkip())
      Enddo
   Endif                                

   BD7->(DbSetOrder(1))
   nSomaPerc := 0
   lPagAlgum := .F.
   If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
      While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
                               xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
                                      
			BD7->(RecLock("BD7",.F.))
         
         	BD7->BD7_PERCEN := round((BD7->BD7_VLRPAG)*100/nVlrTot,2)
         	nSomaPerc += BD7->BD7_PERCEN
         
         	BD7->(MsUnLock())
         
         	If ! lPagAlgum .And. BD7->BD7_BLOPAG <> "1"
           		 lPagAlgum := .T.
         	Endif   
            nRecBD7 := BD7->(RecNo())
      		BD7->(DbSkip())
      Enddo
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Minha margem de erro eh no maximo 1 porcento, mais que isso eh erro |
      //Ё controlado															 |
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды              
      If nSomaPerc > 99 .and. nSomaPerc < 100
			BD7->(Dbgoto(nRecBD7))
		 	BD7->(Reclock("BD7",.F.))
		  		BD7->BD7_PERCEN += 100 - nSomaPerc
		    	nSomaPerc		+= 100 - nSomaPerc
		    BD7->(MsUnlock())
		Elseif nSomaPerc > 100 .and. nSomaPerc < 101
			BD7->(Dbgoto(nRecBD7))
		 	BD7->(Reclock("BD7",.F.))
		  		BD7->BD7_PERCEN -= nSomaPerc - 100
		    	nSomaPerc		-= nSomaPerc - 100
		    BD7->(MsUnlock())
		Endif          
         
   Endif
Endif 

Return {nVlrTot,nSomaPerc,lPagAlgum}


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё P720NewBDX Ё Autor Ё Daher	            | Data Ё 09.08.06 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Remonta a glosa a partir deum BDX(Glosas)                  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
/*/
Function P720NewBDX(aCri,cAlias)
LOCAL aItensGlo := {}
LOCAL cChaveProc:= BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_CODPAD+BD6_CODPRO+BD6_SEQUEN)         
LOCAL lFlag 	:= .F.
LOCAL nOrdBD6   :=  BD6->(IndexOrd())
LOCAL nRecBD6   :=  BD6->(Recno())
LOCAL bRest		:= { ||  BD6->(DbSetOrder(nOrdBD6)), BD6->(DbGoTo(nRecBD6)) }

BCL->(DbSetOrder(1))
BCL->(MsSeek(xfilial("BCL")+BD6->(BD6_CODOPE+BD6_TIPGUI) ))

BDX->(DbSetOrder(1))   
If BDX->(MsSeek(xFilial("BDX")+cChaveProc))
	While !BDX->(Eof()) .and. BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV+BDX_CODPAD+BDX_CODPRO+BDX_SEQUEN) == xFilial("BDX")+cChaveProc .and. !lFlag
		
		If aScan(aItensGlo,{|x| x[1] == BDX->BDX_SEQUEN .and. (x[2] <> BDX->BDX_VLRPAG .or. x[3] <> BDX->BDX_VLRGLO ) }) == 0
		    
			aadd(aItensGlo,{BDX->BDX_SEQUEN,;
							BDX->BDX_VLRPAG,;
				   			BDX->BDX_VLRGLO,;
				      		Iif(BDX->( FieldPos("BDX_GLTXPG") ) > 0,BDX->BDX_GLTXPG,"0"),;
				        	Iif(BDX->( FieldPos("BDX_VLRGTX") ) > 0,BDX->BDX_VLRGTX,0  ),;
				        	Iif(BDX->( FieldPos("BDX_VLRMAN") ) > 0,BDX->BDX_VLRMAN,0  ),;
				        	BDX->BDX_PERGLO,;
				        	BDX->BDX_ACAO,"",0,BDX->BDX_TIPREG})       
		
		Else
			aadd(aCri[2],{__aCdCri032[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
	        aadd(aCri[2],{""   ,STR0097  ,"","","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Divergencia entre campos de valor de um mesmo BDX"
	        aadd(aCri[2],{""   ,STR0098  ,"","","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Exclua pelo menos um BDX divergente"
	        aadd(aCri[2],{""   ,STR0099  ,"","","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})  //"Solicite uma atualizacao do PLSMCTMD,PLSA720 e PLSA500"
	        lFlag := .T.
  		Endif
  		
		BDX->(DbSkip())
	Enddo	       
	If !lFlag
		PLSXMUDFAS(cAlias,"3","",BCL->BCL_TIPGUI,ctod(""),.F.,&(cAlias+"->"+cAlias+"_FASE"),nil,nil,.T.,aItensGlo,nil,nil,nil,nil,.T.,BD6->(Recno()))     
	Endif
Endif 
Eval(bRest)
return	

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPlMonQtPer  Ё Autor Ё Daher	            | Data Ё 29.04.06 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Monta a quantidade X percentual no BD6                     Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠                	  
╠╠ЁAtualizadoЁ Luciano Aparecido    Data 26.11.07                         Ё╠╠
╠╠Ё          Ё Tratamento Porte(pegar o maior valor qdo CBHPM)            Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
/*/
Function PlMonQtPer(cCodSeq,cCodPad,cCodPro,nQtdPro,lMemory,cChaveGui,dDatPro,lValid,lAtend,oBrwPro,nPosBD6,cCodRda,cCodLoc)
LOCAL nQtdBD6 		:= 0
LOCAL nQtdBE2 		:= 0
LOCAL aNiveis 		:= PLSESPNIV(cCodPad)
LOCAL nNiveis 		:= (aNiveis[1])     
LOCAL nForBD6       := 0
LOCAL cCodAuBD6 	:= ""
LOCAL cCodAuBE2 	:= ""
LOCAL cChaveBD6 	:= ""
LOCAL cChaveBE2 	:= ""
LOCAL cCodAux   	:= ""
LOCAL cChave    	:= ""
LOCAL nProQtd 		:= 1
LOCAL aBL0			:= {}
LOCAL nFor          := 0
LOCAL nI            := 0
LOCAL nRecBD6 		:= BD6->(Recno())
LOCAL nOrdBD6 		:= BD6->(IndexOrd()) 
LOCAL nRecBR8 		:= BR8->(Recno())
LOCAL nOrdBR8 		:= BR8->(IndexOrd())
LOCAL aRet 	  		:= {}
LOCAL nForBE2       := 0 
Local cIntPad      	:= PLSINTPAD()  
Local lRet         	:= .F.
Local cPortePri    	:= "" //Porte Principal cCodPro   
Local cPorte       	:= "" //Porte do procedimento que estА sendo comprarado
Local lProcIgual   	:= .F.
Local lSeqProcIgual	:= .F.
Local cSeqPri      	:= ""
Local nQtdPri      	:= 0 
Local cBusca       	:= ""
Local cMacro       	:= ""
Local cMacro1      	:= ""
Local nForBD6Ate   	:= 0
Local nForBE2Ate   	:= 0
Local cAltPerc     	:= GetNewPar("MV_PLALPER","0")
Local lBR8QtdPer    := BR8->(FieldPos("BR8_QTDPER")) > 0
Local lBD6DatPro    := BD6->(FieldPos("BD6_DATPRO")) > 0
local lReembolso		:= (BD6->BD6_TIPGUI=='04')
Local aVetTab      	:= {} 
local cCodTab      	:= "" 
DEFAULT cChaveGui  	:= ""
DEFAULT dDatPro    	:= stod("")
DEFAULT lValid     	:= .F.               
DEFAULT lAtend     	:= .F.
DEFAULT nPosBD6   	:= 0
DEFAULT cCodRda     := ""
DEFAULT cCodLoc     := ""

If nOrdBR8 <> 1
	BR8->(DbSetOrder(1))
Endif 

BR8->(MsSeek(xFilial("BR8")+cCodPad+cCodPro))

aVetTab := PLSRETTAB(BR8->BR8_CODPAD,BR8->BR8_CODPSA,IIF(Empty(dDatPro),BD6->BD6_DATPRO,dDatPro),cIntPad,cCodRda,"","",cCodLoc,,,,,,,,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),,,lReembolso)

lRet := aVetTab[1]
If lRet
   cCodTab   := aVetTab[3]
Endif
//pega o porte procedimento principal para comparar com todos os outros
//se retornar vazio o procedimento nao tem porte
cPortePri:=PLRETPORTE(cCodPad,cCodPro,cIntPad,cCodTab,dDatPro)

If !SIX->(MsSeek("BL03")) 
	If  lBR8QtdPer .And. BR8->BR8_QTDPER == "1" 
		BL0->(DbSetOrder(1))
		If BL0->(MsSeek(xFilial("BL0")+cCodPad+cCodPro))
		   While ! BL0->(Eof()) .And. BL0->(BL0_FILIAL+BL0_CODPAD+BL0_CODPSA) == xFilial("BL0")+cCodPad+cCodPro
		   
		         If nQtdPro >= BL0->BL0_QTD
		            cMacro := ("M->BD6_QTD"+AllTrim(Str(BL0->BL0_QTD)))
		            &cMacro := BL0->BL0_QTD
		
		            cMacro := ("M->BD6_PERC"+AllTrim(Str(BL0->BL0_QTD)))
		            &cMacro := BL0->BL0_PERC              
		                    
		            BL0->(aadd(aRet,{BL0_TIPO,BL0_QTD,BL0_PERC}))
		         Endif   
		   BL0->(DbSkip())
		   Enddo
		Endif
	Endif
ElseIf lBR8QtdPer .And. BR8->BR8_QTDPER == "1"   	

	If lMemory .And. Type("oBrwBD6") <> "U"
		lBrw6DtPro := oBrwBD6:FieldPos("BD6_DATPRO") > 0
		lBrw6QtApr := oBrwBD6:FieldPos("BD6_QTDAPR") > 0
	EndIf

	For nFor := 1 To nNiveis

		If nFor == 1        
			cChave  := xFilial("BL0")+cCodPad+cCodPro
		Else
			cCodAux := Subs(cCodPro,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])
			cCodAux := cCodAux+Space(Len(BL0->BL0_CDNV01)-Len(cCodAux))+aNiveis[2,(nFor-1),3]
			cChave  := xFilial("BL0")+cCodPad+cCodAux
		Endif

		BL0->(DbSetOrder(nFor))                     
		If BL0->(MsSeek(cChave)) 

			If lMemory
				If ! lAtend
					If val(M->BD6_SEQUEN) >Len(oBrwBD6:aCols) .and. !Empty(cPortePri)
						nForBD6Ate:=Len(oBrwBD6:aCols)+1   // pega o da memoria
					Else
						nForBD6Ate:=Len(oBrwBD6:aCols)
					Endif	 

					For nForBD6:= 1 to nForBD6Ate

						If nForBD6Ate <> 1
							If  Empty(cPortePri) .OR. nForBD6 <> nForBD6Ate
								// se o campo QTDPER do BR8 nao estiver marcado como Sim
								If BR8->(MsSeek(xFilial("BR8")+oBrwBD6:FieldGet("BD6_CODPAD",nForBD6)+oBrwBD6:FieldGet("BD6_CODPRO",nForBD6))) .and.;
									BR8->BR8_QTDPER <> "1"  
									Loop
								EndIf
							Endif
						Endif

						If !Empty(cPortePri) .And. nForBD6 == nForBD6Ate

							lRet:=.F.
							aVetTab := PLSRETTAB(M->BD6_CODPAD,M->BD6_CODPRO,dDatPro,cIntPad,"","","","",,,,,,,,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),,,lReembolso)

							lRet := aVetTab[1]
							If lRet
								cCodTab   := aVetTab[3]
							Endif
							cPorte:=PLRETPORTE(M->BD6_CODPAD,M->BD6_CODPRO,cIntPad,cCodTab,dDatPro)

							If nFor == 1        
								cChaveBD6 := xFilial("BD6")+ M->BD6_CODPAD+M->BD6_CODPRO
							Else
								cCodAuBD6 := Subs(M->BD6_CODPRO,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])
								cCodAuBD6 := cCodAuBD6+Space(Len(BL0->BL0_CDNV01)-Len(cCodAuBD6))+aNiveis[2,(nFor-1),3]
								cChaveBD6 := xFilial("BD6")+M->BD6_CODPAD+cCodAuBD6
							Endif

							If lBD6DatPro
								//Quando for comparar com o conteudo da memoria
								If cChave+dtos(dDatPro) == cChaveBD6+dtos(M->BD6_DATPRO) 

									If !Empty(cPortePri) .and. !Empty(cPorte)

										If cPortePri <= cPorte

											If cCodPad+cCodPro+cCodSeq = M->BD6_CODPAD+M->BD6_CODPRO+M->BD6_SEQUEN 
												lSeqProcIgual  := .T.
												cSeqPri := M->BD6_SEQUEN
												If M->BD6_QTDAPR > 0 .and. M->BD6_QTDAPR < M->BD6_QTDPRO  
													nQtdPri := M->BD6_QTDAPR
												Else
													nQtdPri := M->BD6_QTDPRO
												Endif
											Else
												// se existir outro procedimento igual, mas sequencia diferente
												If cCodPad+cCodPro = M->BD6_CODPAD+M->BD6_CODPRO	 
													lProcIgual:= .T.
													If cCodSeq > M->BD6_SEQUEN
														If M->BD6_QTDAPR > 0 .and. M->BD6_QTDAPR < M->BD6_QTDPRO    
															nQtdBD6 += M->BD6_QTDAPR
														Else
															nQtdBD6 += M->BD6_QTDPRO
														Endif
													Endif
												Else
													If M->BD6_QTDAPR > 0 .and. M->BD6_QTDAPR < M->BD6_QTDPRO  
														nQtdBD6 += M->BD6_QTDAPR
													Else
														nQtdBD6 += M->BD6_QTDPRO
													Endif 
												Endif 
											Endif

										Endif//If cPortePri <= cPorte

									Else//If !Empty(cPortePri) .and. !Empty(cPorte)
									
										If cCodSeq > M->BD6_SEQUEN
											If M->BD6_QTDAPR > 0 .and. M->BD6_QTDAPR < M->BD6_QTDPRO    
												nQtdBD6 += M->BD6_QTDAPR
											Else
												nQtdBD6 += M->BD6_QTDPRO
											Endif
										Endif

									EndIf

								Endif//If cChave+dtos(dDatPro) == cChaveBD6+dtos(M->BD6_DATPRO) 

							Else// se NAO existir o DATPRO

								If cChave == cChaveBD6
		
									If !Empty(cPortePri) .and. !Empty(cPorte)

										If cPortePri <= cPorte

											If cCodPad+cCodPro+cCodSeq = M->BD6_CODPAD+M->BD6_CODPRO+M->BD6_SEQUEN 
												lSeqProcIgual  := .T.
												cSeqPri := M->BD6_SEQUEN
												If M->BD6_QTDAPR > 0 .and. M->BD6_QTDAPR < M->BD6_QTDPRO  
													nQtdPri := M->BD6_QTDAPR
												Else
													nQtdPri := M->BD6_QTDPRO
												Endif
											Else
												// se existir outro procedimento igual, mas sequencia diferente
												If cCodPad+cCodPro = M->BD6_CODPAD+M->BD6_CODPRO	 
													lProcIgual:= .T.
													If cCodSeq >= M->BD6_SEQUEN
														If M->BD6_QTDAPR > 0 .and. M->BD6_QTDAPR < M->BD6_QTDPRO    
															nQtdBD6 += M->BD6_QTDAPR
														Else
															nQtdBD6 += M->BD6_QTDPRO
														Endif
													Endif
												Else
													If M->BD6_QTDAPR > 0 .and. M->BD6_QTDAPR < M->BD6_QTDPRO  
														nQtdBD6 += M->BD6_QTDAPR
													Else
														nQtdBD6 += M->BD6_QTDPRO
													Endif 
												Endif 
											Endif

										Endif//If cPortePri <= cPorte

									Else//If !Empty(cPortePri) .and. !Empty(cPorte)

										If cCodSeq > M->BD6_SEQUEN
											If M->BD6_QTDAPR > 0 .and. M->BD6_QTDAPR < M->BD6_QTDPRO    
												nQtdBD6 += M->BD6_QTDAPR
											Else
												nQtdBD6 += M->BD6_QTDPRO
											Endif
										Endif

									EndIf////If !Empty(cPortePri) .and. !Empty(cPorte)

								Endif//If cChave == cChaveBD6							

							Endif //lBD6DatPro

						Else// trata a GET DADOS //If !Empty(cPortePri) .And. nForBD6 == nForBD6Ate

							//se o procedimento principal tem porte, pega o porte do procedimento a comparar
							If !Empty(cPortePri)
								lRet := .F.
								aVetTab := PLSRETTAB(oBrwBD6:FieldGet("BD6_CODPAD",nForBD6),oBrwBD6:FieldGet("BD6_CODPRO",nForBD6),dDatPro,cIntPad,"","","","",,,,,,,,,,,lReembolso)
								lRet := aVetTab[1]
								If lRet
									cCodTab   := aVetTab[3]
								Endif
								cPorte:=PLRETPORTE(oBrwBD6:FieldGet("BD6_CODPAD",nForBD6),oBrwBD6:FieldGet("BD6_CODPRO",nForBD6),cIntPad,cCodTab,dDatPro)
							Endif

							If nFor == 1
								cChaveBD6 := xFilial("BD6")+oBrwBD6:FieldGet("BD6_CODPAD",nForBD6)+oBrwBD6:FieldGet("BD6_CODPRO",nForBD6)
							Else
								cCodAuBD6 := Subs(oBrwBD6:FieldGet("BD6_CODPRO",nForBD6),aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])
								cCodAuBD6 := cCodAuBD6+Space(Len(BL0->BL0_CDNV01)-Len(cCodAuBD6))+aNiveis[2,(nFor-1),3]
								cChaveBD6 := xFilial("BD6")+oBrwBD6:FieldGet("BD6_CODPAD",nForBD6)+cCodAuBD6
							Endif

							If lBrw6DtPro
								If cChave+dtos(dDatPro) == cChaveBD6+dtos(oBrwBD6:FieldGet("BD6_DATPRO",nForBD6)) .and. !oBrwBD6:IsDeleted(nForBD6)
									// verifica se irА usar regra de Porte ( maior porte ) 
									// se o principal e o que irА comparar tem porte, usar regra
									If !Empty(cPortePri) .and. !Empty(cPorte)
										//compara os portes dos procedimentos 
										If cPortePri <= cPorte 
											// sempre tera pelo menos um procedimento e sequencias iguais, pois ele compara com ele mesmo
											If cCodPad+cCodPro+cCodSeq = oBrwBD6:FieldGet("BD6_CODPAD",nForBD6)+oBrwBD6:FieldGet("BD6_CODPRO",nForBD6)+oBrwBD6:FieldGet("BD6_SEQUEN",nForBD6) 
												lSeqProcIgual  := .T.
												cSeqPri := oBrwBD6:FieldGet("BD6_SEQUEN",nForBD6)
												If lBrw6QtApr
													If oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) > 0 .and. oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) < oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
														nQtdPri += oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6)
													Else
														nQtdPri += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
													Endif
												Else
													nQtdPri += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
												Endif 
											Else
												// se existir outro procedimento igual, mas sequencia diferente
												If cCodPad+cCodPro = oBrwBD6:FieldGet("BD6_CODPAD",nForBD6)+oBrwBD6:FieldGet("BD6_CODPRO",nForBD6) 
													lProcIgual:= .T.
													If cCodSeq >= oBrwBD6:FieldGet("BD6_SEQUEN",nForBD6)
														If lBrw6QtApr
															If oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) > 0 .and. oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) < oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
																nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6)
															Else
																nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
															Endif
														Else
															nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
														Endif
													Endif
												Else
													If lBrw6QtApr
														If oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) > 0 .and. oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) < oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
															nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6)
														Else
															nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
														Endif
													Else
														nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
													Endif
												Endif
											Endif

										Endif

									Else//verifica regra normal sem porte ( por sequencia de inclusЦo )
										If cCodSeq > oBrwBD6:FieldGet("BD6_SEQUEN",nForBD6)
											If lBrw6QtApr
												If oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) > 0 .and. oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) < oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
													nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6)
												Else
													nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
												Endif
											Else
												nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
											Endif 
										Endif
									EndIf				
								Endif
							// qdo nao existir o BD6_DATPRO
							Else
								If cChave == cChaveBD6 .and. !oBrwBD6:IsDeleted(nForBD6) 
									// verifica se irА usar regra de Porte ( maior porte ) 
									// se o principal e o que irА comparar tem porte, usar regra
									If !Empty(cPortePri) .and. !Empty(cPorte)
										//compara os portes dos procedimentos 
										If cPortePri <= cPorte 								   			
											// sempre tera pelo menos um procedimento e sequencias iguais, pois ele compara com ele mesmo
											If cCodPad+cCodPro+cCodSeq = oBrwBD6:FieldGet("BD6_CODPAD",nForBD6)+oBrwBD6:FieldGet("BD6_CODPRO",nForBD6)+oBrwBD6:FieldGet("BD6_SEQUEN",nForBD6) 
												lSeqProcIgual  := .T.
												cSeqPri := oBrwBD6:FieldGet("BD6_SEQUEN",nForBD6)
												If lBrw6QtApr
													If oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) > 0 .and. oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) < oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
														nQtdPri += oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6)
													Else
														nQtdPri += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
													Endif
												Else
													nQtdPri += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
												Endif
											Else
												// se existir outro procedimento igual, mas sequencia diferente
												If cCodPad+cCodPro = oBrwBD6:FieldGet("BD6_CODPAD",nForBD6)+oBrwBD6:FieldGet("BD6_CODPRO",nForBD6) 
													lProcIgual:= .T.
													If cCodSeq >= oBrwBD6:FieldGet("BD6_SEQUEN",nForBD6)
														If lBrw6QtApr
															If oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) > 0 .and. oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) < oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
																nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6)
															Else
																nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
															Endif
														Else
															nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
														Endif
													Endif
												Else
													If lBrw6QtApr
														If oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) > 0 .and. oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) < oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
															nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6)
														Else
															nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
														Endif
													Else
														nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
													Endif
												Endif
											Endif
										Endif
									//verifica regra normal sem porte ( por sequencia de inclusЦo )
									Else
										If cCodSeq > oBrwBD6:FieldGet("BD6_SEQUEN",nForBD6)
											If lBrw6QtApr
												If oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) > 0 .and. oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) < oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
													nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6)
												Else
													nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
												Endif
											Else
												nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
											Endif 
										Endif
									EndIf				
								Endif
							Endif

						Endif//If !Empty(cPortePri) .And. nForBD6 == nForBD6Ate

					Next//For nForBD6:= 1 to nForBD6Ate

					// Qdo porte trata os procedimentos iguais
					// Encontrou procedimentos iguais com sequencia iguais 
					If lSeqProcIgual
						If lProcIgual // Verifica se encontrou o procedimento novamente com sequencia diferente
							If cCodSeq >= cSeqPri 
								nQtdBD6 += nQtdPri
							Endif
						Else	
							nQtdBD6 += nQtdPri
						Endif
					Endif

				// se lAtend igual a True  ( verifica no atendimento )		    
				Else

					For nForBE2:= 1 to Len(oBrwPro:aCols)

						// se o campo QTDPER do BR8 nao estiver marcado como Sim
						If BR8->(MsSeek(xFilial("BR8")+oBrwPro:FieldGet("BE2_CODPAD",nForBE2)+oBrwPro:FieldGet("BE2_CODPRO",nForBE2))) .and.;
							BR8->BR8_QTDPER <> "1"  
							Loop
						EndIf

						//se o procedimento principal tem porte, pega o porte do procedimento a comparar
						If !Empty(cPortePri)
							lRet:=.F.
							aVetTab := PLSRETTAB(oBrwPro:FieldGet("BE2_CODPAD",nForBE2),oBrwPro:FieldGet("BE2_CODPRO",nForBE2),dDatPro,cIntPad,"","","","",,,,,,,,,,,lReembolso)
							lRet := aVetTab[1]
							If lRet
								cCodTab   := aVetTab[3]
							Endif
							cPorte:=PLRETPORTE(oBrwPro:FieldGet("BE2_CODPAD",nForBE2),oBrwPro:FieldGet("BE2_CODPRO",nForBE2),cIntPad,cCodTab,dDatPro)
						Endif

						If nFor == 1        
							cChaveBE2 := xFilial("BE2")+oBrwPro:FieldGet("BE2_CODPAD",nForBE2)+oBrwPro:FieldGet("BE2_CODPRO",nForBE2)
						Else
							cCodAuBE2 := Subs(oBrwPro:FieldGet("BE2_CODPRO",nForBE2),aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])
							cCodAuBE2 := cCodAuBE2+Space(Len(BL0->BL0_CDNV01)-Len(cCodAuBE2))+aNiveis[2,(nFor-1),3]
							cChaveBE2 := xFilial("BE2")+oBrwPro:FieldGet("BE2_CODPAD",nForBE2)+cCodAuBE2
						Endif
						If cChave == cChaveBE2 .and. !oBrwPro:IsDeleted(nForBE2) 
							// verifica se irА usar regra de Porte ( maior porte ) 
							// se o principal e o que irА comparar tem porte, usar regra
							If !Empty(cPortePri) .and. !Empty(cPorte)
								//compara os portes dos procedimentos 
								If cPortePri <= cPorte 								   			
									// sempre tera pelo menos um procedimento e sequencias iguais, pois ele compara com ele mesmo
									If cCodPad+cCodPro+cCodSeq = oBrwPro:FieldGet("BE2_CODPAD",nForBE2)+oBrwPro:FieldGet("BE2_CODPRO",nForBE2)+oBrwPro:FieldGet("BE2_SEQUEN",nForBE2) 
										lSeqProcIgual  := .T.
										cSeqPri := oBrwPro:FieldGet("BE2_SEQUEN",nForBE2)
										nQtdPri += oBrwPro:FieldGet("BE2_QTDPRO",nForBE2)
									Else
										// se existir outro procedimento igual, mas sequencia diferente
										If cCodPad+cCodPro = oBrwPro:FieldGet("BE2_CODPAD",nForBE2)+oBrwPro:FieldGet("BE2_CODPRO",nForBE2) 
											lProcIgual:= .T.
											If cCodSeq >= oBrwPro:FieldGet("BE2_SEQUEN",nForBE2)
												nQtdBE2 += oBrwPro:FieldGet("BE2_QTDPRO",nForBE2)
											Endif
										Else
											nQtdBE2 += oBrwPro:FieldGet("BE2_QTDPRO",nForBE2)
										endif
									Endif
								Endif
							//verifica regra normal sem porte ( por sequencia de inclusЦo )
							Else
								If cCodSeq > oBrwPro:FieldGet("BE2_SEQUEN",nForBE2)
									nQtdBE2 += oBrwPro:FieldGet("BE2_QTDPRO",nForBE2)
								Endif 
							EndIf				
						Endif

					Next //For nForBE2:= 1 to Len(oBrwPro:aCols)

					// Qdo porte trata os procedimentos iguais
					// Encontrou procedimentos iguais com sequencia iguais 
					If lSeqProcIgual
						If lProcIgual // Verifica se encontrou o procedimento novamente com sequencia diferente
							If cCodSeq >= cSeqPri 
								nQtdBE2 += nQtdPri
							Endif
						Else	
							nQtdBE2 += nQtdPri
						Endif
					Endif

				Endif		

			// se nao for em memoria
			Else //If lMemory 

				If !Empty(cChaveGui) 

					If BD6->(IndexOrd()) <> 1
						BD6->(DbSetOrder(1)) //BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO
					EndIf

					If BD6->(MsSeek(cChaveGui))

						While BD6->(!Eof()) .and. cChaveGui == BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)

							If BR8->(MsSeek(xFilial("BR8")+BD6->BD6_CODPAD+BD6->BD6_CODPRO)) .And. BR8->BR8_QTDPER <> "1"  
								BD6->(DbSkip())
								Loop
							EndIf

							//verifica se o procedimento principal (posicionado) tem porte
							If !Empty(cPortePri)
								lRet:=.F.
								aVetTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,dDatPro,cIntPad,"","","","",,,,,,,,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),,,lReembolso)
								lRet := aVetTab[1]
								If lRet
									cCodTab   := aVetTab[3]
								Endif
								//busca o porte do procedimento a comparar com o principal
								//se nЦo encontrar tras vazio
								cPorte:=PLRETPORTE(BD6->BD6_CODPAD,BD6->BD6_CODPRO,cIntPad,cCodTab,dDatPro)
							Endif

							If nFor == 1        
								cChaveBD6 := xFilial("BD6")+BD6->(BD6_CODPAD+BD6_CODPRO)
							Else
								cCodAuBD6 := Subs(BD6->BD6_CODPRO,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])
								cCodAuBD6 := cCodAuBD6+Space(Len(BL0->BL0_CDNV01)-Len(cCodAuBD6))+aNiveis[2,(nFor-1),3]
								cChaveBD6 := xFilial("BD6")+BD6->BD6_CODPAD+cCodAuBD6
							Endif

							If cChave+dtos(dDatPro) == cChaveBD6+dtos(BD6->BD6_DATPRO) 
								// verifica se irА usar regra de Porte ( maior porte ) 
								// se o principal e o que irА comparar tem porte, usar regra
								If !Empty(cPortePri) .and. !Empty(cPorte)
									//compara os portes dos procedimentos 
									If cPortePri <= cPorte
										// sempre tera pelo menos um procedimento e sequencias iguais, pois ele compara com ele mesmo
										If cCodPad+cCodPro+cCodSeq = BD6->(BD6_CODPAD+BD6_CODPRO+BD6_SEQUEN)
											lSeqProcIgual  := .T.
											cSeqPri := BD6->BD6_SEQUEN
											If BD6->BD6_QTDAPR > 0 .and. BD6->BD6_QTDAPR < BD6->BD6_QTDPRO  
												nQtdPri := BD6->BD6_QTDAPR
											Else
												nQtdPri := BD6->BD6_QTDPRO
											Endif
										Else
											// se existir outro procedimento igual, mas sequencia diferente
											If cCodPad+cCodPro = BD6->(BD6_CODPAD+BD6_CODPRO) 	 
												lProcIgual:= .T.
												If cCodSeq > BD6->BD6_SEQUEN
													If BD6->BD6_QTDAPR > 0 .and. BD6->BD6_QTDAPR < BD6->BD6_QTDPRO  
														nQtdBD6 += BD6->BD6_QTDAPR
													Else
														nQtdBD6 += BD6->BD6_QTDPRO
													Endif
												Endif
											Else
												If BD6->BD6_QTDAPR > 0 .and. BD6->BD6_QTDAPR < BD6->BD6_QTDPRO  
													nQtdBD6 += BD6->BD6_QTDAPR
												Else
													nQtdBD6 += BD6->BD6_QTDPRO
												Endif 
											Endif
										Endif
									Endif
								//verifica regra normal sem porte ( por sequencia de inclusЦo )
								Else 
									If cCodSeq > BD6->BD6_SEQUEN
										If BD6->BD6_QTDAPR > 0 .and. BD6->BD6_QTDAPR < BD6->BD6_QTDPRO  
											nQtdBD6 += BD6->BD6_QTDAPR
										Else
											nQtdBD6 += BD6->BD6_QTDPRO
										Endif
									Endif
								Endif	
							Endif

							BD6->(DbSkip())  

						EndDo //While BD6->(!Eof()) .and. cChaveGui == BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)

					EndIf //If BD6->(MsSeek(cChaveGui))

				EndIf //If !Empty(cChaveGui) 
				// Qdo porte trata os procedimentos iguais
				// Encontrou procedimentos iguais com sequencia iguais 
				If lSeqProcIgual
					If lProcIgual // Verifica se encontrou o procedimento novamente com sequencia diferente
						If cCodSeq >= cSeqPri 
							nQtdBD6 += nQtdPri
						Endif
					Else	
						nQtdBD6 += nQtdPri
					Endif
				EndIf

				BD6->(DbSetOrder(nOrdBD6))
				BD6->(DbGoTo(nRecBD6))

			EndIf//If lMemory 

			DbSelectArea("BL0")
			While ! Eof() .And. &(IndexKey()) == cChave
				aadd(aBL0,{BL0_TIPO,BL0_QTD,BL0_PERC})
				DbSkip()
			Enddo                                                   
			aBL0 := aSort(aBL0,,,{|x,y| x[1]+str(x[2]) < y[1]+str(y[2])})

			If lMemory

				If nPosBD6 <> 0

					For nI:=1 to Len(aBL0)

						If (nQtdBD6 == 0 .and. nQtdPro >= aBL0[nI][2]) .or. ((nFor == 1 .and. nQtdPro >= aBL0[nI][2]) .and. Empty(cPortePri))
							cMacro:="'BD6_QTD"+AllTrim(Str(aBL0[nI][2]))+"'"
							oBrwBD6:FieldPut(cMacro,aBL0[nI][2],nPosBD6)   
							cMacro1:="'BD6_PERC"+AllTrim(Str(aBL0[nI][2]))+"'"
							oBrwBD6:FieldPut(cMacro1,aBL0[nI][3],nPosBD6)
							If Type('aCols') = 'A'
								aCols[nPosBD6,PlRetPos(cMacro,oBrwBD6:aHeader)] := aBL0[nI][2]
								aCols[nPosBD6,PlRetPos(cMacro1,oBrwBD6:aHeader)] := aBL0[nI][3]
							EndIf
							aadd(aRet,{aBL0[nI][1],oBrwBD6:aCols[nPosBD6,oBrwBD6:FieldPos(&cMacro)],;
							oBrwBD6:aCols[nPosBD6,oBrwBD6:FieldPos(&cMacro1)]})
						Else
							If !Empty(cPortePri)
								If nQtdPro > 1
									cBusca:=nQtdBD6 >= aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
								Else
									cBusca:=nQtdBD6 <= aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
								Endif
							Else
								cBusca:=nQtdBD6 < aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
							Endif
							If cBusca
								cMacro:="'BD6_QTD"+AllTrim(Str(nProQtd))+"'"
								oBrwBD6:FieldPut(cMacro,nProQtd,nPosBD6)
								cMacro1:="'BD6_PERC"+AllTrim(Str(nProQtd))+"'"
								oBrwBD6:FieldPut(cMacro1,aBL0[nI][3],nPosBD6)
								If Type('aCols') = 'A'
									aCols[nPosBD6,PlRetPos(cMacro,oBrwBD6:aHeader)] := nProQtd
									aCols[nPosBD6,PlRetPos(cMacro1,oBrwBD6:aHeader)] := aBL0[nI][3]
								EndIf
								aadd(aRet,{aBL0[nI][1],oBrwBD6:aCols[nPosBD6,oBrwBD6:FieldPos(&cMacro)],;
								oBrwBD6:aCols[nPosBD6,oBrwBD6:FieldPos(&cMacro1)]})
								nProQtd++  
							Endif
							If nQtdBD6 > aBL0[nI][2]
								cMacro1:="'BD6_PERC"+AllTrim(Str(nProQtd))+"'"
								oBrwBD6:FieldPut(cMacro1,0,nPosBD6) 
								If Type('aCols') = 'A'
									aCols[nPosBD6,PlRetPos(cMacro1,oBrwBD6:aHeader)] := 0
								Endif
							Endif  
						Endif

					Next //For nI:=1 to Len(aBL0)

				Else//If nPosBD6 <> 0
					// pega o que estА na memИria						
					For nI:=1 to Len(aBL0)

						If ! lAtend

							If (nQtdBD6 == 0 .and. nQtdPro >= aBL0[nI][2]) .or. ((nFor == 1 .and. nQtdPro >= aBL0[nI][2]) .and. Empty(cPortePri))
								cMacro := ("M->BD6_QTD"+AllTrim(Str(aBL0[nI][2])))
								&cMacro := aBL0[nI][2]
								cMacro := ("M->BD6_PERC"+AllTrim(Str(aBL0[nI][2])))
								&cMacro := aBL0[nI][3]
								aadd(aRet,{aBL0[nI][1],&("M->BD6_QTD"+AllTrim(Str(aBL0[nI][2]))),&("M->BD6_PERC"+AllTrim(Str(aBL0[nI][2])))})
							Else
								If !Empty(cPortePri)
									If nQtdPro > 1
										cBusca:=nQtdBD6 >= aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
									Else
										cBusca:=nQtdBD6 <= aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
									Endif
								Else
									cBusca:=nQtdBD6 < aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
								Endif
								If cBusca
									cMacro := ("M->BD6_QTD"+alltrim(Str(nProQtd)))
									&cMacro := nProQtd
									cMacro := ("M->BD6_PERC"+alltrim(Str(nProQtd)))
									&cMacro := aBL0[nI][3]
									aadd(aRet,{aBL0[nI][1],&("M->BD6_QTD"+alltrim(Str(nProQtd))),&("M->BD6_PERC"+alltrim(Str(nProQtd)))})
									nProQtd++ 
								Endif 
							Endif

						Else //Quando lAtend estА True //! lAtend

							If (nQtdBE2 == 0 .and. nQtdPro >= aBL0[nI][2]) .or. ((nFor == 1 .and. nQtdPro >= aBL0[nI][2]).and.Empty(cPortePri))
								cMacro := ("M->BE2_QTD"+AllTrim(Str(aBL0[nI][2])))
								&cMacro := aBL0[nI][2]
								cMacro := ("M->BE2_PERC"+AllTrim(Str(aBL0[nI][2])))
								&cMacro := aBL0[nI][3]
								aadd(aRet,{aBL0[nI][1],&("M->BE2_QTD"+AllTrim(Str(aBL0[nI][2]))),&("M->BE2_PERC"+AllTrim(Str(aBL0[nI][2])))})
							Else
								If !Empty(cPortePri)
									If nQtdPro > 1
										cBusca:=nQtdBE2 >= aBL0[nI][2] .and. nQtdBE2 != 0  .and. nProQtd <= nQtdPro
									Else
										cBusca:=nQtdBE2 <= aBL0[nI][2] .and. nQtdBE2 != 0  .and. nProQtd <= nQtdPro
									Endif
								Else
									cBusca:=nQtdBE2 < aBL0[nI][2] .and. nQtdBE2 != 0  .and. nProQtd <= nQtdPro
								Endif
								If cBusca
									cMacro := ("M->BE2_QTD"+alltrim(Str(nProQtd)))
									&cMacro := nProQtd
									cMacro := ("M->BE2_PERC"+alltrim(Str(nProQtd)))
									&cMacro := aBL0[nI][3]
									aadd(aRet,{aBL0[nI][1],&("M->BE2_QTD"+alltrim(Str(nProQtd))),&("M->BE2_PERC"+alltrim(Str(nProQtd)))})
									nProQtd++  
								Endif
							Endif
						Endif

					Next //For nI:=1 to Len(aBL0)

				Endif//If nPosBD6 <> 0

			Else// quando nao e memoria //If ! lMemory

				If 	!BD6->( Eof() ) .And. !Empty(cChaveGui) 

					BD6->(RecLock("BD6",.F.))
					For nI:=1 to Len(aBL0)

						If cAltPerc = "1" 
							cMacro := ("BD6->BD6_QTD"+AllTrim(Str(aBL0[nI][2])))
							&cMacro := 0
							cMacro := ("BD6->BD6_PERC"+AllTrim(Str(aBL0[nI][2])))
							&cMacro := 0
						Endif
						If (nQtdBD6 == 0 .and. nQtdPro >= aBL0[nI][2]) .or. ((nFor == 1 .and. nQtdPro >= aBL0[nI][2]).and.Empty(cPortePri))
							cMacro := ("BD6->BD6_QTD"+AllTrim(Str(aBL0[nI][2])))
							If &cMacro == 0 .or. cAltPerc = "1" 
								&cMacro := aBL0[nI][2]
							Endif                     
							cMacro := ("BD6->BD6_PERC"+AllTrim(Str(aBL0[nI][2])))
							If &cMacro == 0 .or. cAltPerc = "1"
								&cMacro := aBL0[nI][3]
							Endif
							aadd(aRet,{aBL0[nI][1],&("BD6->BD6_QTD"+AllTrim(Str(aBL0[nI][2]))),&("BD6->BD6_PERC"+AllTrim(Str(aBL0[nI][2])))})
						Else
							If !Empty(cPortePri)
								If nQtdPro > 1
									cBusca:=nQtdBD6 >= aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
								Else
									cBusca:=nQtdBD6 <= aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
								Endif
							Else
								cBusca:=nQtdBD6 < aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
							Endif
							If cBusca
								cMacro := ("BD6->BD6_QTD"+alltrim(Str(nProQtd)))
								If &cMacro == 0 .or. cAltPerc = "1"
									&cMacro := nProQtd
								Endif
								cMacro := ("BD6->BD6_PERC"+alltrim(Str(nProQtd)))
								If &cMacro == 0 .or. cAltPerc = "1"
									&cMacro := aBL0[nI][3]
								Endif
								aadd(aRet,{aBL0[nI][1],&("BD6->BD6_QTD"+alltrim(Str(nProQtd))),&("BD6->BD6_PERC"+alltrim(Str(nProQtd)))})
								nProQtd++
							Endif
						Endif

					Next //For nI:=1 to Len(aBL0)

					BD6->( MsUnlock() )

				EndIf //If 	!BD6->( Eof() ) .And. !Empty(cChaveGui) 

			EndIf//If ! lMemory
					
			If !Empty(cPortePri) .And. lMemory .And. nPosBd6 = 0 .And. !lAtend
				If Len(oBrwBD6:aCols) <> 3  
					If val(M->BD6_SEQUEN) > Len(oBrwBD6:aCols)
						nForBD6Ate:=Len(oBrwBD6:aCols)-1   // tira o da memoria
					Else
						nForBD6Ate:=Len(oBrwBD6:aCols)
					Endif
				Else
					nForBD6Ate:=Len(oBrwBD6:aCols)
				Endif	 
					
				For nPosBD6:=1 to nForBD6Ate

					If !Empty(oBrwBD6:FieldGet("BD6_CODPRO",nPosBD6))

						PlMonQtPer( oBrwBD6:FieldGet("BD6_SEQUEN",nPosBD6),;
							oBrwBD6:FieldGet("BD6_CODPAD",nPosBD6),;
							oBrwBD6:FieldGet("BD6_CODPRO",nPosBD6),;
							oBrwBD6:FieldGet("BD6_QTDPRO",nPosBD6),;
							.T.,;
							NIL,;
							dDatPro,;
							NIL,;
							.F.,;
							NIL,;
							nPosBD6)   

					EndIf

				Next//For nPosBD6:=1 to nForBD6Ate

			EndIf

			Exit	      

		EndIf //If BL0->(MsSeek(cChave)) 

	Next //For nFor := 1 To nNiveis

EndIf

If ExistBlock("PLMQTPER")
   aRet := ExecBlock("PLMQTPER",.F.,.F.,{cCodSeq,cCodPad,cCodPro,nQtdPro,lMemory,cChaveGui,dDatPro,lValid,nPosBD6,aBL0,aRet})
Endif                                    

BR8->(DbSetOrder(nOrdBR8))
BR8->(DbGoTo(nRecBR8))
BD6->(DbSetOrder(nOrdBD6))
BD6->(DbGoTo(nRecBD6))

If lValid
	Return .T.
Else
	Return aRet
EndIf
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPlTrtTxPa   Ё Autor Ё Daher	            | Data Ё 29.04.06 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Trata a glosa automatica da taxa		                	  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
/*/

Function PlTrtTxPa(nPrTxPag,nVlrPagLiq,aDadUsr,nVlrTxPg,aCri,cLocalExec)

LOCAL nDias   := GetNewPar("MV_PLSDRNI",150)//quantidade maxima + dias prorrogaveis
LOCAL nDiasIn := GetNewPar("MV_PLSDRID",90) //quantidade maxima
LOCAL nOrdBAU := BAU->(IndexOrd())
LOCAL nRecBAU := BAU->(Recno())
LOCAL nOrdBRJ := BRJ->(IndexOrd())
LOCAL nRecBRJ := BRJ->(Recno())       
LOCAL nOrdBD7 := BD7->(IndexOrd())
LOCAL nRecBD7 := BD7->(Recno())       
LOCAL dData 
LOCAL cOpeOri := aDadUsr[45]
LOCAL bRest   :=  { ||  BRJ->(DbSetOrder(nOrdBRJ)), BRJ->(DbGoTo(nRecBRJ)),;
						 BD7->(DbSetOrder(nOrdBD7)), BD7->(DbGoTo(nRecBD7)),;
						 BAU->(DbSetOrder(nOrdBAU)), BAU->(DbGoTo(nRecBAU))}

BAU->(DbSetOrder(1))
If BAU->(MsSeek(xFilial("BAU")+BD6->BD6_CODRDA)) .And. PLSPOSGLO(PLSINTPAD(),__aCdCri097[1],__aCdCri097[2],cLocalExec) .And. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri097[1]} )                  
	If BD6->(FieldPos("BD6_SEQIMP")) > 0 .and. !Empty(BD6->BD6_SEQIMP)  .and. (BAU->BAU_TIPPRE == GetNewPar("MV_PLSTPIN","OPE") .or. cOpeOri <> PLSINTPAD() )
	   
		BRJ->(DbSetOrder(1))
		If BRJ->(MsSeek(xFilial("BRJ")+BD6->BD6_SEQIMP))      
		    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//| Se for guia de internacao, e analisado com a base na data de alta   |
		    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
            dData := BD6->BD6_DATPRO
		    If BD6->BD6_TIPGUI $ "03,05"
			    DbSelectArea("BE4")
			    DbSetOrder(1)//BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_SITUAC+BE4_FASE
			    If BE4->(DbSeek(xFilial("BE4")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_SITUAC+BD6_FASE)))
			        dData := BE4->BE4_DTALTA
			    EndIf
			EndIf
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//| mais que 180 dias jА eh tratado no PLSMVLD                          |
			//| aqui no 720 eu so trato entre 150 e 90								|
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды                    
			If ((BRJ->BRJ_DATA - dData) > nDiasIn) .and. ((BRJ->BRJ_DATA - dData) <= nDias) 
			
				If GetNewPar("MV_P500BD6","0")=="1" .And. BD6->(FieldPos("BD6_VLTXAP")) > 0 .And. BD6->BD6_VLTXAP==0
					Eval(bRest)
					Return
			  	EndIf
			                 
				aCri[1] := .F.                            		    
			    aadd(aCri[2],{__aCdCri097[1],__aCdCri097[2],"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO} )
		        aadd(aCri[2],{"",STR0100,dtoc(BRJ->BRJ_DATA),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})  //"Data da importacao do arquivo PTU"
		        aadd(aCri[2],{"",STR0101,dtoc(dData),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})  //"Data do atendimento"
		        aadd(aCri[2],{"",STR0102,str(BRJ->BRJ_DATA - dData,6),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})  //"Qtd. de dias ultrapassados"
				BD7->(DbSetOrder(1))
				If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
				     While ! BD7->(Eof()) .And. xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN) == ;
				                                 BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
						   
						   		BD7->(RecLock("BD7",.F.))
						   		
			        			If BD6->BD6_ENVCON == '1' 
				   				    BD7->BD7_VLRGLO += BD7->BD7_VLTXPG                  
				   				Else
									//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//| Como nao da para saber ainda se tem mais de uma critica 		        |
									//| pega o valor retirado para poder voltar caso existe mais de uma critica |
									//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды                    
				   				    AaDd(aVolBD7,{ BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV),BD7->( Recno() ),BD7->BD7_VLTXPG } )
									//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//| Ajusta																	|
									//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды                    
				        			BD7->BD7_VLRPAG := BD7->BD7_VLRPAG - BD7->BD7_VLTXPG
				   				    BD7->BD7_VLRGLO += BD7->BD7_VLTXPG                  
				   				    BD7->BD7_VLTXPG := 0
				   				EndIf                                                                       
			   				    BD7->(MsUnLock())
					 	   		BD7->(DbSkip())
					 Enddo   
			    Endif
			Endif
		Endif
	Endif
Endif      

Eval(bRest)
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPlRtCpoNGrv Ё Autor Ё Daher	            | Data Ё 29.04.06 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Retorna os campos que nao devem ser gravados           	  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
/*/

Function PlRtCpoNGrv(nOpc,cAlias,cTipoGuia)
Local cRet := "" 

If nOpc==K_Alterar
	cRet := "_NRAOPE,_NRAEMP,_SENHA ,_NOMEDI,_RDAEDI"
	cRet := StrTran(cRet, "_", cAlias+"_")
Endif

If nOpc == K_Incluir .And. cTipoGuia == "04"
	cRet := "_VLRBPR,_VLRMAN,_VLRPAG"
	cRet := StrTran(cRet, "_", cAlias+"_")
Endif

Return cRet

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSVLLCBD7Ё Autor Ё Regiane Rocha BarreiraЁ Data Ё 10.01.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Validacao do local de atendimento...                       Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSVLLCBD7()

LOCAL aRetFun 
LOCAL lRet := .T.
LOCAL cOPERDA	:= Iif(Type("M->BD5_OPERDA") == "C",M->BD5_OPERDA,M->BE4_OPERDA)
Local nI		:= aScan(oBrwBD6:aCols,{|x| x[PLRETPOS("BD6_SEQUEN",oBrwBD6:aHeader)] == M->BD7_SEQUEN })


If ! Empty(M->BD7_LOCATE)

   aRetFun := PLSVDLOCRD(M->BD7_CODRDA,cOPERDA,oBrwBD6:aCols[nI][PLRETPOS("BD6_DATPRO",oBrwBD6:aHeader)],Subs(M->BD7_LOCATE,1,3),"","")

   If ! aRetFun[1]
      lRet := .F.
      If Len(aRetFun) >= 2
         PLSMOVCRI("3",{},aRetFun[2])      
      Endif   
   Endif
Endif

Return(lRet)

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSVLESBD7Ё Autor Ё Regiane Rocha BarreiraЁ Data Ё 10.01.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Validacao da especialidade...                              Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSVLESBD7()

LOCAL aRetFun 
LOCAL lRet		:= .T.
LOCAL cOPERDA	:= Iif(Type("M->BD5_OPERDA") == "C",M->BD5_OPERDA,M->BE4_OPERDA)
Local nI		:= aScan(oBrwBD6:aCols,{|x| x[PLRETPOS("BD6_SEQUEN",oBrwBD6:aHeader)] == M->BD7_SEQUEN })

BB8->(DbSetOrder(1))	//BB8_FILIAL+BB8_CODIGO+BB8_CODINT+BB8_CODLOC+BB8_LOCAL
BB8->(MsSeek(xFilial("BB8")+M->BD7_CODRDA+cOPERDA+Subs(M->BD7_LOCATE,1,3)))

If ! Empty(M->BD7_CODESP)

   aRetFun := PLSVDESPRD(M->BD7_CODRDA,cOPERDA,Subs(M->BD7_LOCATE,1,3),M->BD7_CODESP,oBrwBD6:aCols[nI][PLRETPOS("BD6_DATPRO",oBrwBD6:aHeader)],"","")

   If ! aRetFun[1]
      lRet := .F.
      Help("",1,"PLSA090ESP")
   Endif
Endif

Return(lRet)


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA720LOCЁ Autor Ё Daher					Ё Data Ё 19.01.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Preenche olocal de atendimento no BD7					  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720LOC()
Local cAliasCab := BCL->BCL_ALIAS
Local cOpeRda	:= &("M->"+cAliasCab+"_OPERDA")
Local cCodRda	:= &("M->"+cAliasCab+"_CODRDA")
Local cLocAte	:= subs(&("M->"+cAliasCab+"_CODLOC"),1,3)+subs(&("M->"+cAliasCab+"_LOCAL"),1,3)
Local aRet		:= {} 
Local aAreaBD6	:= {}
Local cRet		:= ""
Local cCep		:= ""
Local cDatPro	:=	""
Local cCodPad	:=	""
Local cCodPro 	:=	""
Local nI		:= 0
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busco o CEP da RDA corrente											Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BB8->(DbSetOrder(1))                     
If BB8->(Msseek(xFilial("BB8")+cCodRda+cOpeRda+cLocAte))
	cCep := BB8->BB8_CEP
Endif           

If Type("oBrwBD6") == "O"
	nI		:= aScan(oBrwBD6:aCols,{|x| x[PLRETPOS("BD6_SEQUEN",oBrwBD6:aHeader)] == M->BD7_SEQUEN })
	cDatPro	:=	oBrwBD6:aCols[nI][PLRETPOS("BD6_DATPRO",oBrwBD6:aHeader)]
	cCodPad	:=	oBrwBD6:aCols[nI][PLRETPOS("BD6_CODPAD",oBrwBD6:aHeader)]
	cCodPro :=	oBrwBD6:aCols[nI][PLRETPOS("BD6_CODPRO",oBrwBD6:aHeader)]
Else
	aAreaBD6	:=	BD6->(GetArea())
    BD6->(DbSetOrder(1))//Conferir indice correto.
	If BD6->(DbSeek(xFilial("BD6")+BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)+M->BD7_SEQUEN))
		cDatPro	:=	BD6->BD6_DATPRO
		cCodPad	:=	BD6->BD6_CODPAD
		cCodPro :=	BD6->BD6_CODPRO
	EndIf
	BD6->(RestArea(aAreaBD6))
EndIf

aRet := PLSVDLOCRD(M->BD7_CODRDA,;
					cOpeRda,;
					cDatPro,;
					nil,;
					cCodPad,;
					cCodPro,;
					NIL,;
					cCep)
					
If aRet[1]
	cRet          := BB8->BB8_CODLOC+BB8->BB8_LOCAL                                            
	M->BD7_CODLOC := BB8->BB8_CODLOC
	M->BD7_LOCAL  := BB8->BB8_LOCAL                                            
	M->BD7_DESLOC := BB8->BB8_DESLOC	
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha Temporario... 						                        Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

Return(cRet)


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA720ESPЁ Autor Ё Daher					Ё Data Ё 19.01.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Preenche aespecialidade no BD7			                  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA720ESP()

Local cAliasCab := BCL->BCL_ALIAS
Local cOpeRda	:= &("M->"+cAliasCab+"_OPERDA")
Local aRet		:= {}
Local cRet		:= ""
Local cDatPro	:=	""
Local cCodPad	:=	""
Local cCodPro 	:=	""
Local nI		:= 0

If Type("oBrwBD6") == "O"
	nI		:= aScan(oBrwBD6:aCols,{|x| x[PLRETPOS("BD6_SEQUEN",oBrwBD6:aHeader)] == M->BD7_SEQUEN })
	cDatPro	:=	oBrwBD6:aCols[nI][PLRETPOS("BD6_DATPRO",oBrwBD6:aHeader)]
	cCodPad	:=	oBrwBD6:aCols[nI][PLRETPOS("BD6_CODPAD",oBrwBD6:aHeader)]
	cCodPro	:=	oBrwBD6:aCols[nI][PLRETPOS("BD6_CODPRO",oBrwBD6:aHeader)]
Else
   aAreaBD6	:=	BD6->(GetArea())
   BD6->(DbSetOrder(1))//Conferir indice correto.
	If BD6->(DbSeek(xFilial("BD6")+BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)+M->BD7_SEQUEN))
		cDatPro	:=	BD6->BD6_DATPRO
		cCodPad	:=	BD6->BD6_CODPAD
		cCodPro :=	BD6->BD6_CODPRO
	EndIf
	BD6->(RestArea(aAreaBD6))
EndIf

aRet := PLSVDESPRD(M->BD7_CODRDA,;
					cOpeRda,;
					BB8->BB8_CODLOC,;
					'',;
					cDatPro,;                                                 
					cCodPad,;
					cCodPro,;
					nil)
If aRet[1]
	cRet          := BAQ->BAQ_CODESP
	M->BD7_DESESP := BAQ->BAQ_DESCRI
EndIf

Return(cRet)


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPL720GLOC Ё Autor Ё Regiane Rocha BarreiraЁ Data Ё 18.01.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Gatilho do campo BD7_LOCATE				                  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PL720GLOC()

LOCAL aArea		:= GetArea()
LOCAL cOPERDA	:= Iif(Type("M->BD5_OPERDA") == "C",M->BD5_OPERDA,M->BE4_OPERDA)
LOCAL cDESLOC 	:= Space( TamSX3("BB8_DESLOC")[1] )

M->BD7_CODESP := Space( TamSX3("BD7_CODESP")[1] )
M->BD7_DESESP := Space( TamSX3("BD7_DESESP")[1] )

BB8->(DbSetOrder(1))	//BAX_FILIAL+BAX_CODIGO+BAX_CODINT+BAX_CODLOC+BAX_CODESP+BAX_CODSUB
If BB8->(MsSeek(xFilial("BB8")+M->BD7_CODRDA+cOPERDA+M->BD7_LOCATE))
	M->BD7_CODLOC := BB8->BB8_CODLOC
	M->BD7_LOCAL  := BB8->BB8_LOCAL                                            
	cDESLOC	:= BB8->BB8_DESLOC
EndIf

RestArea(aArea)

Return(cDESLOC)


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPL720GESP Ё Autor Ё Regiane Rocha BarreiraЁ Data Ё 18.01.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Gatilho do campo BD7_CODESP				                  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PL720GESP()

LOCAL aArea		:= GetArea()
LOCAL cOPERDA	:= Iif(Type("M->BD5_OPERDA") == "C",M->BD5_OPERDA,M->BE4_OPERDA)
LOCAL cDESESP 	:= Space( TamSX3("BAQ_DESCRI")[1] )

BAX->(DbSetOrder(1))	//BAX_FILIAL+BAX_CODIGO+BAX_CODINT+BAX_CODLOC+BAX_CODESP+BAX_CODSUB
If BAX->(MsSeek(xFilial("BAX")+M->BD7_CODRDA+cOPERDA+SUBS(M->BD7_LOCATE,1,3)+M->BD7_CODESP))
	cDESESP	:= Posicione("BAQ",1,xFilial("BAQ")+BAX->(BAX_CODINT+BAX_CODESP),"BAQ_DESCRI")
EndIf

RestArea(aArea)

Return(cDESESP)


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPL720IDESPЁ Autor Ё Regiane Rocha BarreiraЁ Data Ё 18.01.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Inicializador do campo BD7_DESESP 			              Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PL720IDESP()

LOCAL aArea		:= GetArea()
LOCAL cOPERDA	:= Iif(Type("M->BD5_OPERDA") == "C",M->BD5_OPERDA,M->BE4_OPERDA)
LOCAL cDESESP 	:= Space( TamSX3("BAQ_DESCRI")[1] )

BAX->(DbSetOrder(1))	//BAX_FILIAL+BAX_CODIGO+BAX_CODINT+BAX_CODLOC+BAX_CODESP+BAX_CODSUB
If BAX->(MsSeek(xFilial("BAX")+BD7->BD7_CODRDA+cOPERDA+SUBS(BD7->BD7_LOCATE,1,3)+BD7->BD7_CODESP))
	cDESESP	:= Posicione("BAQ",1,xFilial("BAQ")+BAX->(BAX_CODINT+BAX_CODESP),"BAQ_DESCRI")
EndIf

RestArea(aArea)

Return(cDESESP)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPlQuatroCasaЁ Autor Ё Daher	            | Data Ё 29.04.06 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Retorna os campos que nao devem ser gravados           	  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
/*/

Function PlQuatroCasas(aCamp,cAlias)
LOCAL lRet := .F.
LOCAL nI   := 1

DbSelectArea(cAlias)

For nI:=1 to Len(aCamp)            
	If FieldPos(aCamp[nI]) > 0 .and. round(&(aCamp[nI]),2) <> &(aCamp[nI])
		lRet := .T.
		exit
	Endif 
Next
            
return  lRet


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPlQuatroCasaЁ Autor Ё Daher	            | Data Ё 29.04.06 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Retorna um array com o pacote 							  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
/*/
Function PlRetPac(cCodInt,cCodRDA,cCodPad,cCodPro,cTipPreGui,dDatPro)
LOCAL aRet 		   := {}
LOCAL lFound 	   := .F.
LOCAL dVigDe 	   := ctod("")
LOCAL dVigAte	   := ctod("")
LOCAL nOrdBAU	   := BAU->(IndexOrd())
LOCAL nRecBAU	   := BAU->(Recno())
LOCAL nOrdBLY	   := BLY->(IndexOrd())
LOCAL nRecBLY	   := BLY->(Recno())
LOCAL nOrdB42	   := B42->(IndexOrd())
LOCAL nRecB42	   := B42->(Recno())
LOCAL bRest		   := {|| BAU->(DbSetOrder(nOrdBAU)),BAU->(DbGoto(nRecBAU)),;
					  	  BLY->(DbSetOrder(nOrdBLY)),BLY->(DbGoto(nRecBLY)),;
					  	  B42->(DbSetOrder(nOrdB42)),B42->(DbGoto(nRecB42))}
Local lBLYComPar   := BLY->(FieldPos("BLY_COMPAR")) > 0
DEFAULT cTipPreGui := ""
DEFAULT dDatPro	   := dDataBase

If Empty(cTipPreGui)
	BAU->(DbSetORder(1))
	If BAU->(MsSeek(xFilial("BAU")+cCodRDA))
		cTipPreGui := BAU->BAU_TIPPRE
	Endif
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Rda x Pacote
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If !lFound
	BLY->(DbSetOrder(1))	 
	If BLY->(MsSeek(xFilial("BLY")+cCodInt+cCodRDA+cCodPad+cCodPro))
	     While !BLY->(Eof()) .and. xFilial("BLY")+cCodInt+cCodRDA+cCodPad+Alltrim(cCodPro) == BLY->(BLY_FILIAL+BLY_CODINT+BLY_CODRDA+BLY_CODPAD)+Alltrim(BLY->BLY_CODPRO)
	              
	        dVigDe := BLY->BLY_VIGDE
			dVigAte:= BLY->BLY_VIGATE
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//| Indica se o eh intervalo valido											|
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		    If   !( ( !Empty(dVigDe) .and. !Empty(dVigAte) .and. ((dDatPro < dVigDe) .or. (dDatPro > dVigAte))) .or. ;
				  ( !Empty(dVigDe) .and. Empty(dVigAte) .and. dDatPro < dVigDe  ) .or.;
				  ( Empty(dVigDe) .and. !Empty(dVigAte) .and. dDatPro > dVigAte  ))  .and. BLY->BLY_ATIVO == '1'
			
				AaDd(aRet,{BLY->BLY_CPADOC,;//01
						   BLY->BLY_CODOPC,;//02
						   BLY->BLY_TIPO,;//03
						   BLY->BLY_VALCH,;//04
						   BLY->BLY_VALFIX,;//05
						   BLY->BLY_PRINCI,;//06
						   BLY->BLY_VIGDE,;//07
						   BLY->BLY_VIGATE,;//08
						   Iif(lBLYComPar,BLY->BLY_COMPAR,""),;//09
						   "BLY"})//10

				lFound	:= .T.
			Endif
	     	BLY->(DbSkip())
	     Enddo
	Endif
Endif      
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Classe de Pacote
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If !lFound	
	B42->(DbSetOrder(1))	 
	If B42->(MsSeek(xFilial("B42")+cCodInt+cTipPreGui+cCodPad+cCodPro))
		While !B42->(Eof()) .and. xFilial("B42")+cCodInt+cTipPreGui+cCodPad+AllTrim(cCodPro) == B42->(B42_FILIAL+B42_CODINT+B42_TIPPRE+B42_CODPAD)+AllTrim(B42->B42_CODPRO)
		                 
	        dVigDe := B42->B42_VIGDE
			dVigAte:= B42->B42_VIGATE
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//| Indica se o eh intervalo valido											|
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды                    	        			
		    If   !( ( !Empty(dVigDe) .and. !Empty(dVigAte) .and. ((dDatPro < dVigDe) .or. (dDatPro > dVigAte))) .or. ;
				  ( !Empty(dVigDe) .and. Empty(dVigAte) .and. dDatPro < dVigDe  ) .or.;
				  ( Empty(dVigDe) .and. !Empty(dVigAte) .and. dDatPro > dVigAte  )) .and. B42->B42_ATIVO == '1'
				
				AaDd(aRet,{B42->B42_CPADOC,;//01
							B42->B42_CODOPC,;//02
							B42->B42_TIPO,;//03
							B42->B42_VALCH,;//04
							B42->B42_VALFIX,;//05
							B42->B42_PRINCI,;//06
							B42->B42_VIGDE,;//07
							B42->B42_VIGATE,;//08
							Iif(B42->(FieldPos("B42_COMPAR")) > 0,B42->B42_COMPAR,""),;//09
							"B42"})//10
				
				lFound	:= .T.
			Endif
	    	B42->(DbSkip())
	    Enddo 
	Endif
Endif


//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Proceimento pacote   (BLD)
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If !lFound
	BLD->(DbSetOrder(1))	 
	BLE->(DbSetOrder(1))	 
	If BLD->(MsSeek(xFilial("BLD")+cCodInt+cCodPad+cCodPro))    
	
		If BLE->(MsSeek(xFilial("BLE")+cCodInt+cCodPad+cCodPro))
	
		     While !BLE->(Eof()) .and. xFilial("BLE")+cCodInt+cCodPad+cCodPro == BLE->(BLE_FILIAL+BLE_CODINT+BLE_CODPAD+BLE_CODPRO)
	              
	    	    dVigDe := BLE->BLE_VIGDE
				dVigAte:= BLE->BLE_VIGATE
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//| Indica se o eh intervalo valido											|
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			    If   !( ( !Empty(dVigDe) .and. !Empty(dVigAte) .and. ((dDatPro < dVigDe) .or. (dDatPro > dVigAte))) .or. ;
					  ( !Empty(dVigDe) .and. Empty(dVigAte) .and. dDatPro < dVigDe  ) .or.;
					  ( Empty(dVigDe) .and. !Empty(dVigAte) .and. dDatPro > dVigAte  ))  .and. BLE->BLE_ATIVO == '1'
				
					AaDd(aRet,{BLE->BLE_CPADOC,;//01
							   BLE->BLE_CODOPC,;//02
							   BLE->BLE_TIPO,;//03
							   BLE->BLE_VALCH,;//04
							   BLE->BLE_VALFIX,;//05
							   BLE->BLE_PRINCI,;//06
							   BLE->BLE_VIGDE,;//07
							   BLE->BLE_VIGATE,;//08
							   Iif(BLE->(FieldPos("BLE_COMPAR")) > 0,BLE->BLE_COMPAR,""),;//09
							   "BLE"})//10

					lFound	:= .T.
				Endif
		     	BLE->(DbSkip())
	     	Enddo
	    Endif 	
	Endif
Endif      

Eval(bRest)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fim da Rotina
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
Return aRet
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSRETPORTE Ё Autor ЁLuciano Aparecido    | Data Ё 09.10.07 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Retorna o Porte do Procedimento                      	  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
/*/

Function PLRETPORTE(cCodPad,cCodPro,cIntPad,cCodTab,dDatPro) 
Local cPorte	:= ""
Local cUnidMed  := GetNewPar("MV_PLUNPOR","PPM")//Define a unidade de medida para pesquisar Porte
Local cSQL      := ""
DEFAULT cCodPad := ""
DEFAULT cCodPro := ""
DEFAULT cIntPad := PLSINTPAD()
DEFAULT cCodTab := "" 
DEFAULT dDatPro := sTod("") 

cCodTab:=cIntPad+cCodTab
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Efetua busca...TDE                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSQL := "SELECT BD4_CODPRO,BD4_CODIGO,BD4_PORMED FROM " + RetSqlName("BD4")
cSQL += " WHERE BD4_FILIAL = '"+xFilial("BD4")+"' AND "
cSQL += "BD4_CODTAB = '"+cCodTab+"' AND BD4_CDPADP = '"+cCodPad+"'AND BD4_CODPRO = '"+cCodPro+"' AND "
cSQL += "BD4_CODIGO = '"+cUnidMed+"' AND ((BD4_VIGINI <> '' AND BD4_VIGFIM <> '' AND "
cSQL += "BD4_VIGINI <= '"+dToS(dDatPro)+"' AND BD4_VIGFIM >= '"+dToS(dDatPro)+"') OR BD4_VIGINI = '' AND "
cSQL += "BD4_VIGFIM = '') AND D_E_L_E_T_ <> '*' "

PLSQuery(cSQL,"TrbPORTE") 

If !TrbPORTE->(Eof())
    cPorte:= TrbPORTE->BD4_PORMED
Else
	cPorte:=""
Endif

If ExistBlock("PLRETPOR")
    cPorte := ExecBlock("PLRETPOR",.F.,.F.,{cCodPad,cCodPro,cIntPad,cCodTab,dDatPro,cPorte})
Endif

TrbPORTE->(DbCloseArea())

//Abrir uma area para evitar erro de area not exist
DbSelectArea("BR8")                         
      
Return (cPorte)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSPARCOP   Ё Autor ЁLuciano Aparecido    | Data Ё 02.01.08 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Parcelamento de Co-ParticipaГЦo                      	  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
/*/
Function PLSPARCOP(cTipo,cNextFase,cChaveGui,cMatricUsr)
LOCAL nI			:= 0
LOCAL cCodLanBSQ	:= "" 
LOCAL nVlrParcela	:= 0 
LOCAL cMesAux		:= ""
LOCAL cAnoAux		:= ""
LOCAL cCodSeq		:= ""
Local cSql			:= ""  
Local _nH
Local aNivel		:= {}
Local cAnoTel 		:= Space(TamSX3("BD5_ANOPAG")[1])	//Pega o tamanho do campo mes da tabela BD5
Local cMesTel 		:= Space(TamSX3("BD5_MESPAG")[1])	//Pega o tamanho do cmapo ano da tabela BD5
Local lGuiaTel		:= Iif(IsInCallStack("PLSA500FAS") .Or. IsInCallStack("PLSA500ACT"), .T., .F.)
                       
aNivel := PLSRETNCB(SubStr(cMatricUsr,1,4),SubStr(cMatricUsr,5,4),SubStr(cMatricUsr,9,6),Nil)         

// fase pronta 
If cNextFase == "3"
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pesquisa o codigo do tipo de deb/cred relacionado ao lanc. de       Ё
	//Ё faturamento de parcelamento de Co-ParticipaГЦo (181)...             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cSql := "SELECT BSP_CODSER FROM "+RetSqlName("BSP")+" WHERE BSP_FILIAL = '"+xFilial("BSQ")+"' "
	cSql += "AND BSP_CODLAN = '181' "
	cSql += "AND D_E_L_E_T_ = ' ' "
	PlsQuery(cSql, "TRBBSP")
	
	TRBBSP->( dbGotop() ) 
	cCodLanBSQ := TRBBSP->BSP_CODSER
			
   	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Fecha area de trabalho temporaria...                                Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
	TRBBSP->(dbClosearea())	
						   	
	If Existblock("PL720PCO")
		ExecBlock("PL720PCO",.F.,.F.)     
	EndIf

	nVlrParcela:= Round(BD5->BD5_VLRPF/BD5->BD5_NPARCE,2)  
	
	cAnoAux	:=	BD5->BD5_ANOPAG
    cMesAux	:=	BD5->BD5_MESPAG
	   
	_nH := PLSAbreSem("PL720DB.SMF")

	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁAbre janela para digitacao de mes e ano auxiliar,Ё
	//Ёapenas se for mudanca de fase da guia.           Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	cMesTel	:= BD5->BD5_MESPAG
	cAnoTel	:= BD5->BD5_ANOPAG

	If lGuiaTel
	    DEFINE MSDIALOG oDlgDT TITLE STR0120 FROM 0,0 TO 120,230 PIXEL	//"Data Inicial LanГamento"
			@ 010,002 Say STR0121 Size 030, 009 PIXEL COLOR CLR_BLUE				//"MЙs Auxiliar: "
			@ 010,055 MSGet oEdit1 var cMesTel Picture "@!" Size 008, 009 OF oDlgDT PIXEL COLOR CLR_BLACK
			@ 025,002 Say STR0122 Size 030, 009 PIXEL COLOR CLR_BLUE				//"Ano Auxiliar: "
			@ 025,055 MSGet oEdit2 var cAnoTel Picture "@!" Size 015, 009 OF oDlgDT PIXEL COLOR CLR_BLACK 
			oBtn1 := tButton():New(040,55,STR0123,,{|| lOk := PlsDTOK(cMesAux,cMesTel,cAnoAux,cAnoTel), Iif(lOk, oDlgDT:End(), MsgStop(STR0125))},048,014,,,,.T.)  //"Confirmar"###"Verifique as informaГУes digitadas."
		ACTIVATE MSDIALOG oDlgDT CENTERED
		
		cAnoAux := cAnoTel
		cMesAux := cMesTel
	EndIf
	
	For nI:= 1 to BD5->BD5_NPARCE 
	           
	   	cCodSeq := PLSA625Cd("BSQ_CODSEQ","BSQ",1,"D_E_L_E_T_"," ")
						
		BSQ->(Reclock("BSQ",.T.))		                               
						
		BSQ->BSQ_FILIAL := xFilial("BSQ")
		BSQ->BSQ_CODSEQ := cCodSeq  
		BSQ->BSQ_USUARI := cMatricUsr + Modulo11(cMatricUsr)
		BSQ->BSQ_CODINT := BD5->BD5_CODOPE
		BSQ->BSQ_CODEMP := BD5->BD5_CODEMP
		BSQ->BSQ_CONEMP := BD5->BD5_CONEMP
		BSQ->BSQ_VERCON := BD5->BD5_VERCON
		BSQ->BSQ_SUBCON := BD5->BD5_SUBCON
		BSQ->BSQ_VERSUB := BD5->BD5_VERSUB
		BSQ->BSQ_MATRIC := BD5->BD5_MATRIC
		BSQ->BSQ_TIPO   := Posicione("BSP",1,XFILIAL("BSP")+cCodLanBSQ,"BSP_TIPSER")
		BSQ->BSQ_CODLAN := cCodLanBSQ
		BSQ->BSQ_VALOR  := nVlrParcela
		BSQ->BSQ_GUIA   := cChaveGui
	   	BSQ->BSQ_ANO    := cAnoAux
		BSQ->BSQ_MES    := cMesAux
		BSQ->BSQ_NPARCE := alltrim(strzero(nI,2))
		BSQ->BSQ_COBNIV	:= IIf(aNivel[1],aNivel[5],"")
		BSQ->BSQ_AUTOMA	:= "1"
		BSQ->BSQ_OBS	:= STR0124
						
		BSQ->(MsUnlock())
						
		If cMesAux == "12"
			cMesAux := "01"
			cAnoAux := alltrim(Str(Val(cAnoAux)+1))
	    Else
	    	cMesAux := StrZero(Val(cMesAux)+1,2)
	    Endif
	    				   
	Next nI
	
	PLSFechaSem(_nH,"PL720DB.SMF")
					    			 			
	// para nЦo gerar co participaГЦo no BDH
	cSql := "UPDATE "+RETSQLNAME("BD6")+" SET BD6_BLOCPA = '1' WHERE "
	cSql += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
	cSql += "BD6_CODOPE = '"+BD5->BD5_CODOPE+"' AND "
	cSql += "BD6_CODLDP = '"+BD5->BD5_CODLDP+"' AND "
	cSql += "BD6_CODPEG = '"+BD5->BD5_CODPEG+"' AND "  
	cSql += "BD6_NUMERO = '"+BD5->BD5_NUMERO+"' AND "
	cSql += "BD6_ORIMOV = '"+BD5->BD5_ORIMOV+"' AND "
	cSql += "D_E_L_E_T_ = ' '"
	TCSQLExec(cSql)

// QUANDO FOR RETORNAR A FASE
ElseIf cTipo == "3" .and. cNextFase == "1" 
    //Deleta os debitos de parcelamento da guia criados no BSQ 
    cSql := "UPDATE "+RETSQLNAME("BSQ")+" SET D_E_L_E_T_ = '*' "
	cSql += "WHERE BSQ_FILIAL='"+xFilial("BSQ")+"' AND "
	cSql += "BSQ_GUIA = '"+cChaveGui+"' AND " 
    cSql += "D_E_L_E_T_ = ' '" 
    TCSQLEXEC(cSql)
	       	  
    // para gerar co participaГЦo no BDH
	cSql := "UPDATE "+RETSQLNAME("BD6")+" SET BD6_BLOCPA = '0' WHERE "
   	cSql += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
	cSql += "BD6_CODOPE = '"+BD5->BD5_CODOPE+"' AND "
	cSql += "BD6_CODLDP = '"+BD5->BD5_CODLDP+"' AND "
	cSql += "BD6_CODPEG = '"+BD5->BD5_CODPEG+"' AND "  
	cSql += "BD6_NUMERO = '"+BD5->BD5_NUMERO+"' AND "
	cSql += "BD6_ORIMOV = '"+BD5->BD5_ORIMOV+"' AND "
	cSql += "D_E_L_E_T_ = ' '"
	TCSQLExec(cSql)
Endif

Return  

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSVALPARC  Ё Autor ЁLuciano Aparecido    | Data Ё 02.01.08 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё ValidaГЦo de Parcelamento de Co-ParticipaГЦo            	  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
/*/

Function PLSVALPARC(aRetCom,lValido,cLocalExec)

Local nCount      := 0 
Local aDados      := {} 
Local cCodLanBSQ  := ""
Local cSql        := ""
Local nI          := 0 
Local nVlMinPar   := getnewpar("MV_PLVLMPA",10)   

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pesquisa o codigo do tipo de deb/cred relacionado ao lanc. de       Ё
//Ё faturamento de parcelamento de Co-ParticipaГЦo (181)...             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSql := "SELECT BSP_CODSER FROM "+RetSqlName("BSP")+" WHERE BSP_FILIAL = '"+xFilial("BSQ")+"' "
cSql += "AND BSP_CODLAN = '181' "
cSql += "AND D_E_L_E_T_ = ' ' "
PlsQuery(cSql, "TRBBSP")
			
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Conta os registros obtidos... permitido no maximo 1 registro...     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
TRBBSP->( dbEval({|| nCount ++ }) )
			
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se o retorno eh valido...                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nCount == 0
    PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec)
   	aadd(aRetCom,{{__aCdCri032[1],STR0103,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,"","","",""}}) //"NЦo existe cadastrado nenhum TIPO DE LANC. DE DиBITO relacionado ao cСdigo '181' referente DиBITO, para gerar o Parcelamento de Co-ParticipaГЦo."
   	lValido := .F.
ElseIf nCount > 1 
  	PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec)
   	aadd(aRetCom,{{__aCdCri032[1],STR0104,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,"","","",""}}) //"Existe mais de um TIPO DE LANC. DE DиBITO relacionado ao cСdigo '181'referente DиBITO, para gerar o Parcelamento de Co-ParticipaГЦo."
   	lValido := .F.
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha area de trabalho temporaria...                                Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
TRBBSP->(dbClosearea())	 

If Round(BD5->BD5_VLRPF/BD5->BD5_NPARCE,2) < nVlMinPar
  	PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec)
   	aadd(aRetCom,{{__aCdCri032[1],STR0105+"   "+ Alltrim(Str(nVlMinPar,17,2))+"   "+STR0106+"   "+Alltrim(Str(Round(BD5->BD5_VLRPF/BD5->BD5_NPARCE,2))),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,"","","",""}}) //"O Valor da parcela de Co-ParticipaГЦo gerada И inferior ao valor minino informado no parametro MV_PLVLMPA que indica"###"e o valor das parcelas И de"
   	lValido := .F.
Endif
//para evitar erro de Аrea jА em uso.
dbSelectArea("BD5")

Return (aRetCom)  

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSVLDPARC  Ё Autor ЁLuciano Aparecido    | Data Ё 08.01.08 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Valid Num Parcela de Co-ParticipaГЦo                 	  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
/*/

Function PLSVLDPARC(cNumParc)

Local lRet     := .T.
Local nMaxPar  := getnewpar("MV_PLNMADI",8)

If cNumParc > nMaxPar
   MsgStop(STR0107+"   "+Alltrim(Str(nMaxPar,2))+"   "+STR0108+"   "+Alltrim(Str(cNumParc))) //"A quantidade de parcela supera o limite informado no parametro MV_PLNMADI que indica"###"e o campo NЗmero de parcelas estА com"
   lRet := .F.
Endif  

Return(lRet)
  


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPL720BOk    Ё Autor ЁDaher			    | Data Ё 08.01.08 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё 										                 	  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
/*/
Function PL720BOk()
LOCAL lRet := .T.
LOCAL cAliIte := "BD6"

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁVerifica se tem dente a ser informado									 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Type("M->"+cAliIte+"_CODPAD") <> "U" .And. Type("M->"+cAliIte+"_CODPRO") <> "U" .And. Type("M->"+cAliIte+"_DENREG") <> "U"
	B05->( DbSetORder(1) )//B05_FILIAL + B05_CODPAD + B05_CODPSA + B05_CODIGO + B05_TIPO
	If B05->( MsSeek( xFilial("B05")+&("M->"+cAliIte+"_CODPAD")+&("M->"+cAliIte+"_CODPRO") ) ) .And. Empty( &("M->"+cAliIte+"_DENREG") )
		MsgStop(STR0115) //"SerА necessАrio informar o dente/regiЦo para este procedimento."		
		lRet := .F.
	EndIf
EndIf	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁVerifica se tem face a ser informado									 	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Type("M->"+cAliIte+"_CODPAD") <> "U" .And. Type("M->"+cAliIte+"_DENREG") <> "U" ;
		.And. Type("M->"+cAliIte+"_FADENT") <> "U"
	BYL->(DbSetOrder(1))
	If BYL->(MsSeek(xFilial("BYL")+&("M->"+cAliIte+"_CODPAD")+&("M->"+cAliIte+"_CODPRO")+&("M->"+cAliIte+"_DENREG"))) .and. Empty(&("M->"+cAliIte+"_FADENT"))
		MsgStop(STR0112)//"SerА necessАrio informar a(s) face(s) dentАria(s) para este procedimento."
		lRet := .F.
	Endif
Endif

Return lRet
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁLancFtCpo   Ё Autor ЁGeraldo			    | Data Ё 08.01.08 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё 										                 	  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
/*/
Function LancFtCpo(nFuncao)
/*
[1] = Nome do campo BDH
[2] = Codigo de lancamento de faturamento
[3] = Posicao da matriz de retorno do PLTIPATO.

Lancamentos de faturamento de Co-ParticipaГЦo:
116, 147, 148, 149, 150, 151, 152,153, 154, 155, 182, 183

Lancamentos de faturamento de Custo Operacional:
104, 127, 134, 137, 138, 139, 140, 141, 142, 143, 144, 145, 182, 183
*/                        

If nFuncao == 1  
	aRet := {{"BDH_VALOR","116",1},;
			{"BDH_VALOR1","147",4},;
			{"BDH_VALOR2","148",5},;
			{"BDH_VALOR3","149",6},;
			{"BDH_VALOR4","150",7},;
			{"BDH_VALOR5","151",8},;
			{"BDH_VALOR6","152",9},;
			{"BDH_VALOR7","153",10},;
			{"BDH_VALOR8","154",11},;
			{"BDH_VALOR9","155",12},;
			{"BDH_VLRTIM","182",13},;
			{"BDH_VLRPES","183",14}}
Elseif nFuncao == 2
	aRet := {{"BDH_VLRT21","168",1},;
			{"BDH_VLRT24","169",4},;
			{"BDH_VLRT25","170",5},;
			{"BDH_VLRT26","171",6},;
			{"BDH_VLRT27","172",7},;
			{"BDH_VLRT28","173",8},;
			{"BDH_VLRT29","174",9},;
			{"BDH_VLRT2A","175",10},;
			{"BDH_VLRT2B","176",11},;
			{"BDH_VLRT2C","177",12}}
Elseif nFuncao == 3
	aRet := {{"BDH_VLRCOP","104",1},;
			{"BDH_VLRCP2","127",2},;
			{"BDH_VLRCP3","134",3},;
			{"BDH_VLRCP4","137",4},;
			{"BDH_VLRCP5","138",5},;
			{"BDH_VLRCP6","139",6},;
			{"BDH_VLRCP7","140",7},;
			{"BDH_VLRCP8","141",8},;
			{"BDH_VLRCP9","142",9},;
			{"BDH_VLRCPA","143",10},;
			{"BDH_VLRCPB","144",11},;
			{"BDH_VLRCPC","145",12},;
			{"BDH_VLRTIM","182",13},;
			{"BDH_VLRPES","183",14}}
Elseif nFuncao == 4						
	aRet := {{"BDH_VLRT11","156",1},;
			{"BDH_VLRT12","157",2},;
			{"BDH_VLRT13","158",3},;
			{"BDH_VLRT14","159",4},;
			{"BDH_VLRT15","160",5},;
			{"BDH_VLRT16","161",6},;
			{"BDH_VLRT17","162",7},;
			{"BDH_VLRT18","163",8},;
			{"BDH_VLRT19","164",9},;
			{"BDH_VLRT1A","165",10},;
			{"BDH_VLRT1B","166",11},;
			{"BDH_VLRT1C","167",12},;
			{"BDH_VLRTIM","182",13},;
			{"BDH_VLRPES","183",14}}
Endif

Return(aRet)

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPlRtLBXZ    Ё Autor ЁDaher			    | Data Ё 08.01.08 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё 										                 	  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
/*/

Function PlRtLBXZ()
LOCAL cSQL     := ""
LOCAL cFilBXZ  := xFilial("BXZ")

//tratamento de performance                              
// o reccount nao faz acesso ao banco de dados.. 
__aLanBXZ := {}
If Len(__aLanBXZ) != BXZ->(Reccount())
    
	//propositalmente neste ponto nao trata a filial nem d_e_l_e_t_, para efeito de otimizacao
	//visto que o reccount() nao considera filial nem d_e_l_e_t_
	//o tratamento da filial e do d_e_l_e_t_ vai ser lah embaixo 
	cSQL := "SELECT BXZ_CODOPE,BXZ_CODLAN,BXZ_CODLOC,BXZ_CODPAD,"
	cSQL += "BXZ_CODPSA,BXZ_CODPRO,BXZ_VERPRO,BXZ_SUBCON,BXZ_TIPSER,"
	cSQL += "D_E_L_E_T_ del,BXZ_FILIAL fil FROM "+RetSqlName("BXZ")        
	cSQL := ChangeQuery(cSQL)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"PLSBUSBXZ",.F.,.T.)
	PLSBUSBXZ->(DBEval( { | | aadd(__aLanBXZ, {BXZ_CODOPE,BXZ_CODLAN,BXZ_CODLOC,;
												BXZ_CODPAD,BXZ_CODPSA,BXZ_CODPRO,;
												BXZ_VERPRO,BXZ_SUBCON,;
												del,fil,BXZ_TIPSER}) }))
	
	PLSBUSBXZ->(DBEval( { | | aadd(__aLanFil, {BXZ_CODOPE,BXZ_CODLAN,BXZ_CODLOC,;
												BXZ_CODPAD,BXZ_CODPSA,BXZ_CODPRO,;
												BXZ_VERPRO,BXZ_SUBCON,;
												del,fil,BXZ_TIPSER})}, {|| Empty(del) .and. fil == cFilBXZ} ))

	PLSBUSBXZ->(DbCloseArea())		
Endif         

Return __aLanFil
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSGRVHORE Ё Autor Ё Alexander Santos     Ё Data Ё 12.03.2010 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Atualiza e Grava dados do Resumo					 Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSGRVHORE(cNumPeg,cLocalExec,cTipoGrv,dDatPro,cHora,aItens,aUnMed,cOrimov,;
					cOpeMov,cMatric,cCodPSol,cCodPExe,cNumImp,cTipPre,cCodRda,cCodLDP,;
					cTipo,cCodLoc,cCodEsp,cTipGui,cCid,nQtNasV,nQtNasM,nQtNasP,nQtObtP,nQtObAR,cTipFat,;
					cCidObt,cNrdCob,cObtMul,cTipAlt,cNrdCnv,cLotGui,cArqImp,cNFSS,cNumLib,aTipPart)

LOCAL nFor			:= 0
LOCAL nPos			:= 0      
LOCAL nI			:= 1   
LOCAL nForCpo 		:= 1
LOCAL nForY 		:= 1
LOCAL cSeqMov 		:= ""
LOCAL cCodPad 		:= ""
LOCAL cCodPro 		:= ""
LOCAL cDescri		:= ""
LOCAL nQtdSol 		:= ""
LOCAL nQtdAut 		:= ""
LOCAL cHorIni 		:= ""
LOCAL cHorFim 		:= ""
LOCAL dDtProIte		:= ""
LOCAL nVlrApr		:= ""
LOCAL cDente  		:= ""
LOCAL cFace   		:= ""
LOCAL cAliasPLS		:= "BE4"
LOCAL lNCir	 		:= .F.
LOCAL lRet			:= .T.
DEFAULT dDatPro 	:= CToD('')
DEFAULT cHora       := ""
DEFAULT aUnMed      := PLSXBKC()   
                    
BE4->( DbsetOrder(1) ) 
If BE4->( MsSeek( xFilial(cAliasPLS)+cNumPeg ) )//pesquiso a solicitacao

	If alltrim(cTipFat) == 'P' //se for faturamento parcial eu crio uma nova gih vinculada a gih principal
	                
		 PLSICM(cOpeMov,cMatric,cTipoGrv,cLocalExec,cCodPSol,cCodPExe,dDatPro,cHora,cNumImp,cCodRda,;
				cCodLDP,cTipo,cCodLoc,cCodEsp,cTipGui,cCid,nQtNasV,nQtNasM,nQtNasP,nQtObtP,nQtObAR,cTipFat,;
				cCidObt,cNrdCob,cObtMul,cTipAlt,cNrdCnv,cLotGui,aItens,cArqImp,cNumLib,aTipPart,;
				"BE4",.F.,'2')
				
		 return lRet	
	Endif
    			
        
    //operadoras querem carregar todos eventos das internaГУes independente do que existe na solicitaГЦo
    If GetNewPar("MV_PDELBDS",'1') == '1'                                               
		cChaveGui := xFilial(cAliasPLS)+cNumPeg+cOrimov	    
		cSQL := "SELECT R_E_C_N_O_ REC FROM "+RetSqlName("BD6")+" WHERE "
		cSQL += "BD6_FILIAL = '"+xFilial(cAliasPLS)+"' AND "
		cSQL += "BD6_CODOPE = '"+&(cAliasPLS+"->"+cAliasPLS+"_CODOPE")+"' AND "
		cSQL += "BD6_CODLDP = '"+&(cAliasPLS+"->"+cAliasPLS+"_CODLDP")+"' AND "
		cSQL += "BD6_CODPEG = '"+&(cAliasPLS+"->"+cAliasPLS+"_CODPEG")+"' AND "
		cSQL += "BD6_NUMERO = '"+&(cAliasPLS+"->"+cAliasPLS+"_NUMERO")+"' AND "  
		cSQL += "BD6_ORIMOV = '"+&(cAliasPLS+"->"+cAliasPLS+"_ORIMOV")+"' AND "    
		cSQL += "D_E_L_E_T_ <> '*' "
		PLSQuery(cSQL,"Trb")
		    
		while ! Trb->(Eof()) 
		
		   BD6->(DbGoTo(Trb->(REC)))        
		   BD7->(DbSetOrder(1))
		   While BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN))) 
			    BD7->(Reclock("BD7",.F.))
			    BD7->(DbDelete())
			    BD7->(MsUnlock())
		   Enddo
		   BD6->(Reclock("BD6",.F.))
		   BD6->(DbDelete())
		   BD6->(MsUnlock())
				    
		   Trb->(DbSkip())
		Enddo
		Trb->(DbCloseArea())
	Endif	
		
	For nFor := 1 To Len(aItens)
			
			cSeqMov 	:= PLSRETDAD(aItens[nFor],"SEQMOV")
			cCodPad 	:= PLSRETDAD(aItens[nFor],"CODPAD")
			cCodPro 	:= PLSRETDAD(aItens[nFor],"CODPRO")
			cDescri		:= PLSRETDAD(aItens[nFor],"DESCRI","")
			nQtdSol 	:= PLSRETDAD(aItens[nFor],"QTD",0)
			nQtdAut 	:= PLSRETDAD(aItens[nFor],"QTDAUT",0)
			cHorIni 	:= PLSRETDAD(aItens[nFor],"HORINI",cHora)
			cHorFim 	:= PLSRETDAD(aItens[nFor],"HORFIM",cHora)
			dDtProIte	:= PLSRETDAD(aItens[nFor],"DATPRO",dDatPro)
			nVlrApr		:= PLSRETDAD(aItens[nFor],"VLRAPR",0)
			nVlrApr		:= PLSRETDAD(aItens[nFor],"VLRAPR",nVlrApr)
			aTpPIte		:= PLSRETDAD(aItens[nFor],"ATPPAR",{})
                		
			BR8->( DbSetOrder(1) )
			BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) )  
			aCpoNiv := PLSUpCpoNv(cCodPad,cCodPro,"BD6")
		
			BD6->( RecLock("BD6",.T.) )
		
				For nForY := 1 To Len(aCpoNiv)
					&(aCpoNiv[nForY,1]) := (aCpoNiv[nForY,2])
				Next
		
				BD6->BD6_FILIAL := xFilial("BD6")
				BD6->BD6_SEQUEN := cSeqMov
				BD6->BD6_CODPAD := cCodPad
				BD6->BD6_CODPRO := cCodPro
				BD6->BD6_DESPRO := cDescri       
				BD6->BD6_NIVEL  := BR8->BR8_NIVEL

				BD6->BD6_DATPRO := dDtProIte
				BD6->BD6_QTDPRO := nQtdAut
				BD6->BD6_QTDAPR := nQtdAut
				BD6->BD6_VLRAPR := nVlrApr
				BD6->BD6_OPEORI := BA1->BA1_OPEORI
				BD6->BD6_CODPLA := BA3->BA3_CODPLA
				BD6->BD6_MODCOB := BA3->BA3_MODPAG
				BD6->BD6_TIPUSR := BA3->BA3_TIPOUS
				BD6->BD6_INCAUT := "1"
				BD6->BD6_STATUS := "1"
				BD6->BD6_CHVNIV := ""
				BD6->BD6_NIVAUT := ""
				BD6->BD6_INTERC := '0'                                      
				BD6->BD6_NRAOPE := cNumLib
				

				cAlias	 := "BE4"
				aCposPad := (cAlias)->( DbStruct() )
				
				For nForCpo := 1 To Len(aCposPad)
					cMacro := ( "BD6->BD6_" + Subs( aCposPad[nForCpo,1],5,10 ) )
					
					If Type(cMacro) <> "U" .And. !(AllTrim("BD6_" + Subs(aCposPad[nForCpo,1],5,10) ) $ "BD6_DATPRO,BD6_HORPRO,BD6_CNPJED,BD6_VLRAPR,BD6_VLRPAG,BD6_VLRGLO,BD6_TPRDAE,BD6_QTDAPR,BD6_TIPUSR,BD6_RDAEDI,BD6_NOMEDI,BD6_TRDAED,BD6_RPEDI,BD6_ESPEDI,BD6_VLRMAN,BD6_VLRBPR")
						
						cCampoOri := (cAlias)->&( cAlias + "_" + Subs( aCposPad[nForCpo,1],5,10) )
						&(cMacro) := cCampoOri
					EndIf
				Next

				aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,;
									 BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,BD6->BD6_SUBESP,BD6->(BD6_CODLOC+BD6_LOCAL),;
									 BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"2","1",nil,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(BD6->BD6_TIPGUI=='04'))
									
				If aCodTab[1]
					BD6->BD6_CODTAB := aCodTab[3]
					BD6->BD6_ALIATB := aCodTab[4]
				EndIf
				If !Empty(cHorIni)
					BD6->BD6_HORPRO := cHorIni
				EndIf
				If !Empty(cHorFim)
					BD6->BD6_HORFIM := cHorFim
				EndIf
		        BD6->BD6_CONMUS := '0'//desconsidero a guia para tratamento de qtd x periodicidade
			BD6->( MsUnLock() )        

			PLS720IBD7('',BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
						BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",BD6->BD6_SEQUEN,;
						BD6->BD6_ORIMOV,BD6->BD6_TIPGUI,BD6->BD6_DATPRO,NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL)
		
	Next	
Endif

If lResInt   
	BD7->(DbSetOrder(1))//BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODUNM+BD7_NLANC       
	BD6->(DbSetOrder(1))//BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO
	BKC->(DbSetOrder(1))//BKC_FILIAL+BKC_CODIGO+BKC_CODOPE+BKC_CODPAR
	If BD7->(DbSeek(xFilial("BD7")+cNumPeg))  
		While BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO) == xFilial("BD7")+cNumPeg .And. !BD7->(Eof()) 
			BR8->(dbSetOrder(1))
			BR8->(dbSeek(xFilial("BR8")+BD7->(BD7_CODPAD+BD7_CODPRO)))
			If Empty(BD7->BD7_CODTPA) .And. BKC->(DbSeek(xFilial("BKC")+BD7->BD7_CODUNM+PlsIntPad())) .And. !BR8->BR8_TPPROC$"1/2"
				BD7->( RecLock("BD7",.F.) )
				BD7->BD7_CODTPA := BKC->BKC_CODPAR    
				BD7->BD7_BLOPAG := "1"                   
				BD7->BD7_MOTBLO := __aCdCri169[1]
				BD7->BD7_DESBLO := PLSBCTDESC() 
				BD7->( MsUnLock() )
			ElseIf BD7->BD7_BLOPAG <> "1" 
				BD7->( RecLock("BD7",.F.) )
            	BD7->BD7_MOTBLO := ""
				BD7->BD7_DESBLO := ""
				BD7->( MsUnLock() )
			Endif
			BD7->(DbSkip())
		EndDo
	Endif  
	        
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Limpa descricao e motivo de bloqueio BD6								 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If BD6->(DbSeek(xFilial("BD6")+cNumPeg))  
		While BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO) == xFilial("BD6")+cNumPeg .And. !BD6->(Eof())   
			If BD6->BD6_BLOCPA <> '1'  
			    BD6->( RecLock("BD6",.F.) )  
				BD6->BD6_MOTBPF := ""
				BD6->BD6_DESBPF := ""  
				BD6->( MsUnLock() )
			EndIf  
			If BD6->BD6_BLOPAG <> '1'    
				BD6->( RecLock("BD6",.F.) )  
				BD6->BD6_MOTBPG := ""
				BD6->BD6_DESBPG := "" 
				BD6->( MsUnLock() )
			EndIf 
			
			BD6->(DbSkip())
		EndDo	
	EndIf	
Endif	


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define participacao no bd7												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(lRet)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбддддддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSPARBD7  Ё Autor Ё Alexander Santos     Ё Data Ё 17.07.2008    Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддаддддддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Define participacao no bd7										Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSPARBD7(cChave,aUnMed,aTpPIte,cLocalExec,cTipoGrv,lNCir,lBloq,cNumGui) 
LOCAL nI 		:= 0
LOCAL cCodPar  	:= ""
LOCAL cCodRPar 	:= ""
LOCAL cNomRPar 	:= ""
LOCAL cCrmRPar 	:= ""
LOCAL cSlgRPar 	:= ""
LOCAL cEstRPar 	:= ""
LOCAL cNomEPar 	:= ""                      
DEFAULT lBloq	:= .F.
DEFAULT lNCir	:= .F.
DEFAULT cNumGui := .F.
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona no bd7														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BD7->( DbSetOrder(1) ) //BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_SEQUEN + BD7_CODUNM + BD7_NLANC
If BD7->( MsSeek( xFilial("BD7")+cChave ) )
	While !BD7->( Eof() ) .And. xFilial("BD7")+cChave == BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Monta informacao da rda, executante e participacao						 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If Len(aTpPIte) > 0
			For nI:=1 To Len(aTpPIte)
				If aTpPIte[nI,8] .Or. lNCir
					If Ascan( aUnMed,{ |x| x[1] == AllTrim(BD7->BD7_CODUNM)+AllTrim(aTpPIte[nI,1]) } ) > 0 .Or. (lNCir .And. !aTpPIte[nI,8])
						cCodPar  		:= AllTrim(aTpPIte[nI,1])
						cCodRPar 		:= aTpPIte[nI,2]
						cNomRPar 		:= aTpPIte[nI,3]
						cSlgRPar 		:= aTpPIte[nI,5]
						cCrmRPar 		:= aTpPIte[nI,4]
						cEstRPar 	  	:= aTpPIte[nI,6]
						cNomEPar 	  	:= aTpPIte[nI,7]
						aTpPIte[nI,8]	:= .F.
						Exit
					EndIf
				EndIf
			Next
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se tem participacao atualiza o bd7										 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If !Empty(cCodPar)
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Para definicao do pagamento do medico									 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If Empty(BD7->BD7_CODTPA) .Or. AllTrim(BD7->BD7_CODTPA) == "0"
				BD7->( RecLock("BD7",.F.) )
					BD7->BD7_CODTPA := cCodPar
					If !Empty(cCodRPar)
						BD7->BD7_CODRDA := cCodRPar
						BD7->BD7_NOMRDA := cNomRPar
						BD7->BD7_SIGLA  := cSlgRPar
						BD7->BD7_REGPRE := cCrmRPar
						BD7->BD7_ESTPRE := cEstRPar
						BD7->BD7_NOMPRE := cNomEPar    
					EndIf
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Bloqueia a composicao do procedimento que tem equipe mais nao teve a participacaio definida na equipe  Ё 
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If lBloq
						If Len(aTpPIte)>0 .And. cCodPar == "0" .And. PLSPOSGLO(PLSINTPAD(),__aCdCri169[1],__aCdCri169[2],cLocalExec,,cTipoGrv) .And. PLSCHKCRI( {'BAU',cCodRPar,__aCdCri169[1]} )
							BD7->BD7_BLOPAG := "1"                   
							BD7->BD7_MOTBLO := __aCdCri169[1]
							BD7->BD7_DESBLO := PLSBCTDESC()
						EndIf
					EndIf	
				BD7->( MsUnLock() )
			EndIf
		EndIf	
		cCodPar  := ""
		cCodRPar := ""
		cCrmRPar := ""
		cSlgRPar := ""
		cEstRPar := ""
		cNomRPar := ""
		cNomEPar := ""
		BD7->( DbSkip() )
	EndDo
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  ЁPlRetPerGl  Ё Autor Ё Totvs			     Ё Data Ё 29.06.2011 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Retorna o percentual proporcional ao sub-item                 Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PlRetPerGl(aItensGlo)
LOCAL aArea			:= GetArea()
LOCAL nI 			:= 0
LOCAL nPercGlo 		:= 0
DEFAULT aItensGlo 	:= {}       
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Pego a participacao 
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If Empty(BD7->BD7_CODTPA)
	cGrauPa := PLSGrauUM(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD7->BD7_CODUNM,BD6->BD6_DATPRO,"2")[2]
Else
	cGrauPa := BD7->BD7_CODTPA
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Analiso as glosas
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
For nI := 1 to Len(aItensGlo)                                                     
		
	If Len(aItensGlo[nI]) >= 9 .And. (aItensGlo[nI,3]+aItensGlo[nI,2] != 0) .And. aItensGlo[nI,11]=='1'
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Mesma sequencia e foi analisado pela critica
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		If aItensGlo[nI,1] == BD6->BD6_SEQUEN .And. aItensGlo[nI,8] == "2" .And. ( (aItensGlo[nI,9] == cGrauPa) .Or. Empty(aItensGlo[nI,9]) )
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			//Ё aItensGlo[nI,3] = Valor da Glosa
			//Ё aItensGlo[nI,2] = Valor da Pago
			//Ё aItensGlo[nI,9] = Participacao
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			If Empty(aItensGlo[nI,9])                  
				nPercGlo += (aItensGlo[nI,3]*100)/(aItensGlo[nI,2]+aItensGlo[nI,3])
			Else
				nPercGlo += (aItensGlo[nI,3]*100)/BD7->BD7_VLRMAN
			EndIf
		
			If nPercGlo >= 100
				nPercGlo := 100
				Exit
			EndIf
		EndIf
	EndIf
Next nI	

RestArea(aArea)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fim da Rotina
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
Return nPercGlo
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPlsDTOK   ╨Autor  ЁMicrosiga           ╨ Data Ё  12/07/10   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁFuncao criada para validar o mes e ano digitado para geracao╨╠╠
╠╠╨          Ёdo debito/credito com parcelamento de co-participacao.      ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё SIGAPLS                                                    ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function PlsDTOK(cMesAux,cMesTel,cAnoAux,cAnoTel)
Local lRet := .T.

If cMesTel < cMesAux .And. cAnoTel <= cAnoAux
	lRet := .F.
EndIf

If cAnoTel < cAnoAux
	lRet := .F.
EndIf

If !cMesTel $ ('01/02/03/04/05/06/07/08/09/10/11/12')
	lRet := .F.
EndIf

If Empty(cMesTel) .Or. Empty(cAnoTel)
	lRet := .F.
EndIf

Return(lRet)
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPLSB47BD7 ╨Autor  ЁMicrosiga           ╨ Data Ё  19/08/11   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁGrava BD7 em funcao da matriz								  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function PLSB47BD7(aHeadB47,aColsB47,cChvProc)
LOCAL nForCpo 	:= 1
LOCAL nForHea	:= 1
LOCAL cMacro	:= ""
Default cChvProc := ""
BD7->(dbSetOrder(2))//BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_CODPAD + BD7_CODPRO + BD7_CODUNM + BD7_NLANC
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Grava os BD7 com base nos B47
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
For nForCpo := 1 To Len(aColsB47)

	If !aColsB47[nForCpo][Len(aColsB47[nForCpo])] .And. !Empty(aColsB47[nForCpo,2]) .And. !BD7->(msSeek(BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_CODPAD+BD6_CODPRO+aColsB47[nForCpo,2])))
	
		If !Empty(cChvProc)

			nPosCodPad := aScan(aHeadB47,{|x| x[2] == "B47_CODPAD"})
			nPosCodPro := aScan(aHeadB47,{|x| x[2] == "B47_CODPRO"})

			If AllTrim(cChvProc) != AllTrim(aColsB47[nForCpo,nPosCodPad])+AllTrim(aColsB47[nForCpo,nPosCodPro])
				Loop
			EndIf

		EndIf

		BD7->( RecLock("BD7",.T.) )
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			//Ё Compatibiliza campos identicos da acols
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			For nForHea := 1 To Len(aHeadB47)                      
			
				cMacro  := StrTran("B47->"+aHeadB47[nForHea][2],"B47","BD7")
				
				If BD7->(FieldPos(StrTran(aHeadB47[nForHea][2],"B47","BD7"))) > 0
					&cMacro := aColsB47[nForCpo][nForHea]
				Endif
			Next         
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			//Ё Compatibiliza campos identicos do bd6
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			BD7->BD7_FILIAL := BD6->BD6_FILIAL
			BD7->BD7_CODOPE := BD6->BD6_CODOPE
			BD7->BD7_CODLDP := BD6->BD6_CODLDP
			BD7->BD7_CODPEG := BD6->BD6_CODPEG
			BD7->BD7_NUMERO := BD6->BD6_NUMERO
			BD7->BD7_ORIMOV := BD6->BD6_ORIMOV
			BD7->BD7_OPEUSR := BD6->BD6_OPEUSR
			BD7->BD7_CODEMP := BD6->BD6_CODEMP
			BD7->BD7_MATRIC := BD6->BD6_MATRIC
			BD7->BD7_TIPREG := BD6->BD6_TIPREG
			BD7->BD7_CODEMP := BD6->BD6_CODEMP
			BD7->BD7_CODPLA := BD6->BD6_CODPLA
			BD7->BD7_INTERC := BD6->BD6_INTERC
			BD7->BD7_TIPINT := BD6->BD6_TIPINT
			BD7->BD7_USUINT := BD6->BD6_USUINT
			BD7->BD7_TIPUSR := BD6->BD6_TIPUSR
			BD7->BD7_MODCOB := BA3->BA3_MODPAG
			BD7->BD7_CC     := BD6->BD6_CC
			BD7->BD7_SEQIMP := BD6->BD6_SEQIMP
			BD7->BD7_CLAINS := PLSCLAINS()
			BD7->BD7_NOMUSR := BD6->BD6_NOMUSR                                                      `
			BD7->BD7_CODLOC := BD6->BD6_CODLOC                                 
			BD7->BD7_LOCAL  := BD6->BD6_LOCAL
			BD7->BD7_DESLOC := BD6->BD6_DESLOC
			BD7->BD7_CODRDA := BD6->BD6_CODRDA
			BD7->BD7_NOMRDA := BD6->BD6_NOMRDA
			BD7->BD7_SIGLA  := BD6->BD6_SIGLA
			BD7->BD7_CODESP := BD6->BD6_CODESP
			BD7->BD7_DESESP := BAQ->(Posicione("BAQ",1,xFilial("BAQ")+BD6->(BD6_OPERDA+BD6_CODESP),"BAQ_DESCRI"))
			BD7->BD7_TIPGUI := BD6->BD6_TIPGUI
			BD7->BD7_CID    := BD6->BD6_CID
			BD7->BD7_FASE   := BD6->BD6_FASE
			BD7->BD7_SITUAC := BD6->BD6_SITUAC
			BD7->BD7_TPGRV  := BD6->BD6_TPGRV
			BD7->BD7_CODPLA := BD6->BD6_CODPLA
			BD7->BD7_ANOPAG := BD6->BD6_ANOPAG
			BD7->BD7_MESPAG := BD6->BD6_MESPAG
			BD7->BD7_DATPRO := BD6->BD6_DATPRO
			BD7->BD7_INTERC := BD6->BD6_INTERC
			BD7->BD7_MODCOB := BA3->BA3_MODPAG
			BD7->BD7_DATPRO := BD6->BD6_DATPRO
			BD7->BD7_NUMIMP := BD6->BD6_NUMIMP
			BD7->BD7_LOCATE := BD6->BD6_CODLOC+BD6->BD6_LOCAL
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Informacao do Profissional Executante								Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If !Empty(BD6->BD6_CDPFRE)
				BD7->BD7_SIGLA  := BD6->BD6_SIGEXE
				BD7->BD7_REGPRE := BD6->BD6_REGEXE
				BD7->BD7_ESTPRE := BD6->BD6_ESTEXE
				
				BD7->BD7_NOMPRE := BR8->( Posicione("BB0",1,xFilial("BB0")+BD6->BD6_CDPFRE,"BB0_NOME") )
			EndIf
			BD7->BD7_CDPFPR := BD6->BD6_CDPFRE
			BD7->( MsUnlock() )
			BD7->(ConfirmSX8())
	Endif
Next  
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fim da Rotina
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
Return
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPlRetAlias ╨Autor  ЁRomulo Ferrari     ╨ Data Ё  08/08/13   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁRetorna o Alias com base no tipo de guia					  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function PlRetAlias(cCodOpe,cTipGui)   
Local cAliasRet := ""          
Local aAreaBCL := BCL->(GetArea())
BCL->(DbSetOrder(1))
IF BCL->(MsSeek(xFilial("BCL")+cCodOpe+cTipGui))   
 cAliasRet := BCL->BCL_ALIAS
EndIF   
RestArea(aAreaBCL)
Return(cAliasRet)

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммямммммммммммммкмммммммямммммммммммммммммкммммммяммммммммммммммм╩╠╠
╠╠╨Programa  ЁpBusAuGui  ╨Autor  ЁDaher		         ╨ Data Ё  06/09/13     ╨╠╠
╠╠лммммммммммьмммммммммммммймммммммомммммммммммммммммйммммммоммммммммммммммм╧╠╠
╠╠╨Desc.     ЁBusca os honorarios de uma guia ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                   	    ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Function pBusAuGui(cAlias,lCirurgico,cTipGui)
LOCAL aRdaAux := {}
LOCAL cFilBAU := BAU->(xFilial("BAU"))
LOCAL nRecBD5 := 0
LOCAL nRecBE4 := 0
LOCAL nRecBD7 := 0
LOCAL nRecBAU := 0
LOCAL nRecBD6 := 0
LOCAL nOrdBD5 := 0
LOCAL nOrdBE4 := 0
LOCAL nOrdBD7 := 0
LOCAL nOrdBAU := 0
LOCAL nOrdBD6 := 0             
LOCAL lBD7_CONSFT := BD7->(FieldPos("BD7_CONSFT")) > 0
LOCAL lBD7_PERVIA := BD7->(FieldPos("BD7_PERVIA")) > 0
LOCAL cSql 	  := ''
LOCAL cGuiInt := ''

If cTipGui == '06' 
	cGuiInt := &(cAlias+"->"+cAlias+"_GUIINT")
Elseif cTipGui $ '02,10' 
	cGuiInt := &(cAlias+"->"+cAlias+"_NRLBOR")
Endif
	
cSql := "select BD7.R_E_C_N_O_ RECBD7, BD6.R_E_C_N_O_ RECBD6 from "+RetSqlName("BD7")+" BD7 ,"+RetSqlName("BD6")+" BD6 "
cSql += "where BD7_FILIAL = '"+xFilial("BD7")+"' AND "
cSql += " 	   BD7_OPEUSR = '"+BD6->BD6_OPEUSR+"' AND "
cSql += " 	   BD7_CODEMP = '"+BD6->BD6_CODEMP+"' AND "
cSql += " 	   BD7_MATRIC = '"+BD6->BD6_MATRIC+"' AND "
cSql += " 	   BD7_TIPREG = '"+BD6->BD6_TIPREG+"' AND "
cSql += " 	   BD7_CODPAD = '"+BD6->BD6_CODPAD+"' AND " 
cSql += " 	   BD7_CODPRO = '"+BD6->BD6_CODPRO+"' AND "
//senhores, esta alteracao aqui embaixo simplesmenteocasionou lentidao no processamento 
//em todo contas medicas. Devemos ter muito cuidado antes de efetuar qualquer alteracao aqui/
//para se ter uma ideia o sistema estava dando table scan em qualquer guia que entrasse nesse if
cSql += " 	   BD6_FILIAL = BD7_FILIAL AND "
cSql += " 	   BD6_CODOPE = BD7_CODOPE AND "
cSql += " 	   BD6_CODLDP = BD7_CODLDP AND "
cSql += " 	   BD6_CODPEG = BD7_CODPEG AND "
cSql += " 	   BD6_NUMERO = BD7_NUMERO AND "
cSql += " 	   BD6_ORIMOV = BD7_ORIMOV AND "
cSql += " 	   BD6_SEQUEN = BD7_SEQUEN AND "
cSql += " 	   BD6_CODPAD = BD7_CODPAD AND " 
cSql += " 	   BD6_CODPRO = BD7_CODPRO AND "    
cSql += " 	   BD6_DATPRO = '"+DTOS(BD6->BD6_DATPRO)+"' AND "   
cSql += " 	   BD6_HORPRO = '"+BD6->BD6_HORPRO+"' AND "

If cTipGui == '06' 
	cSql += " 	   BD6_NUMERO <> '"+BD6->BD6_NUMERO+"' AND "//so vou buscar em outras guias... 
Endif
cSql += " 	   BD6.R_E_C_N_O_ <> "+alltrim(str(BD6->(Recno())))+"   AND "
					
If BD7->BD7_CODUNM $ "AUX,AUR" //auxiliares
	cRet := strtran(GetNewPar("MV_PLSCHMP","HM,PPM,HMR"),",","','")							
	cSql += " 	   BD7_CODUNM IN ('"+cRet+"') AND "
ElseIf BD7->BD7_CODUNM == "AUA" //auxiliar do anestesista
	cRet := strtran(GetNewPar("MV_PLSCHMA","PA,PAP,PAR"),",","','")
	cSql += " 	   BD7_CODUNM IN ('"+cRet+"') AND "
Endif       
cSql += " 	   BD7.BD7_BLOPAG <> '1'  AND "			
cSql += " 	   BD7.D_E_L_E_T_ = ' '  AND "			
cSql += " 	   BD6.D_E_L_E_T_ = ' '  "
						
PLSQuery(cSql,"PGetBd7")
If  !PGetBd7->(Eof())
	nRecBD5 := BD5->(Recno());nRecBE4 := BE4->(Recno());nRecBD7 := BD7->(Recno());nRecBAU	:= BAU->(Recno());nRecBD6 := BD6->(Recno())
	nOrdBD5 := BD5->(IndexOrd());nOrdBE4 := BE4->(IndexOrd());nOrdBD7 := BD7->(IndexOrd());nOrdBAU := BAU->(IndexOrd());nOrdBD6 := BD6->(IndexOrd())
							
	BD5->(DbSetOrder(1))
	BE4->(DbSetOrder(1))							
								
	while !PGetBd7->(Eof())
		BD7->(DbGoTo(PGetBd7->RECBD7))     
		If  (cTipGui == '06' .and. ;
			((BD5->(MsSeek(BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO))) .and. alltrim(BD5->BD5_GUIINT) == alltrim(cGuiInt)) .or.;
			(BE4->(MsSeek(BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO))) .and. alltrim(BE4->BE4_GUIINT) == alltrim(cGuiInt)))) .or.;				
			(cTipGui == '02' .and. ;
			(BD5->(MsSeek(BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO))) .and. alltrim(BD5->BD5_NRLBOR) == alltrim(cGuiInt)))
									
			BAU->(DbSetOrder(1))
   			BAU->(MsSeek(cFilBAU+BD7->BD7_CODRDA))
			aadd(aRdaAux,{  BD7->BD7_CODUNM,;
							BD7->BD7_CODRDA,;
				   			BD6->BD6_CODLOC,;
				      		BD7->BD7_CODESP,;
				        	0,;
				         	BAU->BAU_TIPPRE,;
				          	BD7->BD7_VLRAPR,;
				           	If(lBD7_PERVIA .and. lCirurgico,BD7->BD7_PERVIA,0),;
				            BD7->BD7_NLANC,;
				            If(lBD7_CONSFT,BD7->BD7_CONSFT,"1")})
			exit 
		Endif		 
		PGetBd7->(DbSkip())					                       
	Enddo       
							          
	BD5->(DbSetOrder(nOrdBD5));BE4->(DbSetOrder(nOrdBE4));BD7->(DbSetOrder(nOrdBD7));BAU->(DbSetOrder(nOrdBAU));BD6->(DbSetOrder(nOrdBD6))
	BD5->(DbGoTo(nRecBD5));BD6->(DbGoTo(nRecBD6));	BE4->(DbGoTo(nRecBE4));BD7->(DbGoTo(nRecBD7));BAU->(DbGoTo(nRecBAU))
Endif
PGetBd7->(DbCloseArea())
						

return aRdaAux

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPLSEQUGUI ╨Autor  ЁMicrosiga           ╨ Data Ё  06/03/2014 ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁEqualiza alguns valores entre BD6 e BD7                     ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function PLSEQUGUI(cChvGui)//BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO)
Local aAreaBD6 := BD6->(GetArea())
Local aAreaBD7 := BD7->(GetArea())
Local nOrdBD6  := BD6->(IndexOrd())
Local nOrdBD7  := BD7->(IndexOrd())
Local nBD6VlrTad := 0
Local nBD6VlrPf  := 0
Local nBD6VlrTpf := 0
Local nBD7VlrTad := 0
Local nBD7VlrTpf := 0

BD6->(dbSetOrder(1))//BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO

If BD6->(dbSeek(xFilial("BD6")+cChvGui))
	
	While !BD6->(Eof()) .And. BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO) == cChvGui
		
		nBD6VlrTad := 0
		nBD6VlrPf  := 0
		nBD6VlrTpf := 0
		nBD7VlrTad := 0
		nBD7VlrTpf := 0
		
		BD7->(dbSetOrder(1))//BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODUNM+BD7_NLANC
		If BD7->(dbSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			
			While !BD7->(Eof()) .And. BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODPAD+BD7_CODPRO) == BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO)
				nBD7VlrTad := nBD7VlrTad + BD7->BD7_VLRTAD
				nBD7VlrTpf := nBD7VlrTpf + BD7->BD7_VLRTPF
				BD7->(dbSkip())
			EndDo//BD7
			
		EndIf
		
		nBD6VlrTad := BD6->BD6_VLRTAD
		nBD6VlrPf  := BD6->BD6_VLRPF
		nBD6VlrTpf := BD6->BD6_VLRTPF
		
		If (nBD7VlrTpf > nBD6VlrTpf) .Or. (nBD7VlrTad > nBD6VlrTad)
			
			BD6->(RecLock("BD6",.F.))
			If nBD7VlrTpf > nBD6VlrTpf//_VlrPf
				BD6->BD6_VLRTPF := nBD7VlrTpf
				nBD6VlrTpf      := nBD7VlrTpf
			EndIf
			BD6->(msUnLock())
			
		EndIf
		
		If (nBD7VlrTpf < nBD6VlrTpf) .Or. (nBD7VlrTad < nBD6VlrTad)
			
			BD7->(dbSetOrder(2))//BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_CODPAD+BD7_CODPRO+BD7_CODUNM+BD7_NLANC
			BD7->(msSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_CODPAD+BD6_CODPRO)))
			
			While !BD7->(Eof()) .And. BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODPAD+BD7_CODPRO) == BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO)
				
				BD7->(RecLock("BD7",.F.))
				If nBD7VlrTpf < nBD6VlrTpf//_VlrPf
					BD7->BD7_VLRTPF := nBD6VlrTpf * (BD7->BD7_PERCEN / 100)
				EndIf
				BD7->(msUnLock())
				BD7->(dbSkip())
				
			EndDo//BD7

		EndIf

		BD6->(dbSkip())
		
	EndDo//BD6
	
EndIf

BD6->(dbSetOrder(nOrdBD6))
BD7->(dbSetOrder(nOrdBD7))
RestArea(aAreaBD6)
RestArea(aAreaBD7)

Return Nil
/*эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  Ё CalcCoPInt   ╨Autor  ЁMicrosiga       ╨ Data Ё  12/12/13   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё FunГЦo para calcular o valor da coparticipaГao na alta     ╨╠╠
╠╠╨          Ё da internaГЦo.                                             ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё SEGMENTO SAUDE                                             ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Function CalcCoPInt(cCodOpe,cCodLDP,cCodPEG,cNumero,cMatric,cGuiInt,cTabCop,nVlrPagLiq,cTipoGuia,cCodEmp,cTipReg,dData,aSadt,cCodPad,cCodPro,nValCopF,cOriMov,lAnaGloCP)
Local nQtdProc 	 := 0
Local nValCop	 := 0
Local nCopPag	 := 0
Local nValPag	 := 0
Local nTotPag    := 0
Local nQdtProPag := 0
Local nPgto		 := 0
Local nDI		 := 0
Local nG		 := 0
Local nDadGlo	 := 0
Local nDadInt	 := 0
Local cSQL 		 := "" 
Local cCodigo	 := ""
Local cGuia 	 := ""
Local lMatric	 := .F.
Local lQuery     := .F.
Local aDadInt	 := {}
Local aDadGlo	 := {}
Local aAreaBRT	 := BRT->(GetArea())
Local aAreaBRU	 := BRU->(GetArea())
Local aAreaBD6	 := BD6->(GetArea()) 
Local aAreaBE4	 := BE4->(GetArea()) 
Local lGlosado   := GetNewPar("MV_PLGLOSA",.F.)  
Local cPegBDX    := ""
Local nQuant		:= 0
Local nDif			:= 0
Local nCents		:= 0 

Default cCodOpe 	:= ""
Default cCodLDP 	:= ""
Default cCodPEG 	:= ""
Default cNumero 	:= ""
Default cMatric 	:= ""
Default cGuiInt 	:= ""
Default cTabCop 	:= ""
Default cTipoGuia 	:= ""
Default cCodEmp 	:= ""
Default cTipReg 	:= ""
Default dData 		:= CTOD("")
Default aSadt 		:= {}
Default lAnaGloCP		:= .F.
If !lAnaGloCP
	nVlrPag +=  nVlrPagLiq
EndIf	

//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se for uma SADT pego todas as guias que estЦo    Ё
//Ё relacionadas com a internaГЦo e pego os valores  Ё
//Ё de coparticipaГЦo que jА foram calculados.       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
If lGlosa .And. lGlosado
	cSQL := "  SELECT BDX_CODOPE, BDX_CODLDP, BDX_CODPEG, BDX_NUMERO, BDX_ORIMOV, BDX_SEQUEN, BDX_CODPAD, BDX_CODPRO, BDX_ACAO  "
	cSQL += "  FROM " + RetSQLName("BDX")+" BDX "
	cSQL += "  INNER JOIN "+RetSQLName("BD6")+" BD6 "
	cSQL += "  ON BD6_FILIAL  = '"+xFilial("BD6")+"' "
	cSQL += "  AND BD6_OPEUSR  = '"+cCodOpe+"' "
	cSQL += "  AND BD6_CODLDP = '"+cCodLDP+"' "
	cSQL += "  AND BD6_CODPEG = '"+cCodPEG+"' "
	cSQL += "  AND BD6_NUMERO = '"+cNumero+"' "
	cSQL += "  AND BDX_CODOPE = BD6_CODOPE  "
	cSQL += "  AND BDX_CODLDP = BD6_CODLDP  "
	cSQL += "  AND BDX_CODPEG = BD6_CODPEG  "
	cSQL += "  AND BDX_NUMERO = BD6_NUMERO  "
	cSQL += "  AND BD6.D_E_L_E_T_ <> '*'    "
	cSQL += "  WHERE BDX_FILIAL = '"+xFilial("BDX")+"' "
	cSQL += "  AND BDX_CODOPE = '"+cCodOpe+"' "
	cSQL += "  AND BDX.D_E_L_E_T_ <> '*'  "
	cSQL += "  AND BDX_CODLDP = '"+cCodLDP+"' "
	cSQL += "  AND BDX_CODPEG = '"+cCodPEG+"' "
	cSQL += "  AND BDX_NUMERO = '"+cNumero+"' "
	cSQL += "  AND BDX_ORIMOV = '"+cOriMov+"' "
	cSQL += "  AND (BDX_ACAO = '1' "
	cSQL += "  OR BDX_ACAO = '3') "
	cSQL += "  GROUP BY BDX_CODOPE, BDX_CODLDP, BDX_CODPEG, BDX_NUMERO, BDX_ORIMOV, BDX_SEQUEN, "
	cSQL += "  BDX_CODPAD, BDX_CODPRO, BDX_ACAO "  
	
	If Select("PLSGLO") > 0
		PLSINT->(DbCloseArea())
	EndIf
		
	PLSQuery(cSQL,"PLSGLO") 
	
		PLSGLO->(dbGoTop())
		While !PLSGLO->(EOF())
			aadd(aDadGlo,{PLSGLO->BDX_CODOPE,;
			PLSGLO->BDX_CODLDP,;
			PLSGLO->BDX_CODPEG,;
			PLSGLO->BDX_NUMERO,;
			PLSGLO->BDX_ORIMOV,;
			PLSGLO->BDX_SEQUEN,;
			PLSGLO->BDX_CODPAD,;
			PLSGLO->BDX_CODPRO}) 		
			
			cPegBDX := PLSGLO->BDX_CODPEG
			
			PLSGLO->(dbSkip())  
	   EndDo                 
	
	nDadGlo := Len(aDadGlo)
	
	PLSGLO->(DbCloseArea())
EndIf	

//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se for uma SADT pego todas as guias que estЦo    Ё
//Ё relacionadas com a internaГЦo e pego os valores  Ё
//Ё de coparticipaГЦo que jА foram calculados.       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды

If aSadt <> NIL .And. Len(aSadt) > 0
		cSQL := " SELECT BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, "
		cSQL += " BD6_CODPAD, BD6_CODPRO, BD6_VLRPAG, BD6_VLRPF, BD6_FASE, BD6_DATPRO, BD6_MATRIC, BD6_BLOPAG "
		cSQL += " FROM " + RetSQLName("BD6")+" BD6 "
		
		cSQL += " INNER JOIN "+RetSQLName("BD5")+" BD5 "
		cSQL += " ON BD5_FILIAL  = '"+xFilial("BD5")+"' "
		cSQL += " AND BD5_OPEUSR = '"+aSadt[1][1]+"' "
		cSQL += " AND BD5_CODEMP = '"+aSadt[1][2]+"' "
		cSQL += " AND BD5_MATRIC = '"+aSadt[1][3]+"' "
		cSQL += " AND BD5_TIPREG = '"+aSadt[1][4]+"' "
		cSQL += " AND BD5_DIGITO = '"+aSadt[1][5]+"' "
		cSQL += " AND BD5_DATPRO >= '"+DTOS(aSadt[1][6])+"' "
		cSQL += " AND BD5_DATPRO <= '"+DTOS(dData)+"' "
		cSQL += " AND BD5_HORPRO >= '"+aSadt[1][11]+"' "
		cSQL += " AND BD5_OPEUSR = BD6_OPEUSR "
		cSQL += " AND BD5_CODEMP = BD6_CODEMP "
		cSQL += " AND BD5_MATRIC = BD6_MATRIC "
		cSQL += " AND BD5_TIPREG = BD6_TIPREG "
		cSQL += " AND BD5_DIGITO = BD6_DIGITO "
		cSQL += " AND BD5_DATPRO = BD6_DATPRO "
		cSQL += " AND BD5_HORPRO = BD6_HORPRO "
		cSQL += " AND BD5.D_E_L_E_T_ <> '*' "
		
		cSQL += " WHERE BD6_FILIAL = '" + xFilial("BD6") +"' "
		cSQL += " AND BD6_SITUAC = '1' " //ATIVA
		cSQL += " AND BD6_TIPGUI = '02' "
		cSQL += " AND BD6.D_E_L_E_T_ <> '*' "
		
		If nDadGlo > 0 
		   For nG := 1 To nDadGlo
			   cSQL += " AND BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO <> '"+aDadGlo[nG][1]+aDadGlo[nG][2]+aDadGlo[nG][3]+aDadGlo[nG][4]+aDadGlo[nG][5]+aDadGlo[nG][6]+aDadGlo[nG][7]+aDadGlo[nG][8]+"' "
	   		Next nG
		EndIf  
		cSQL += " GROUP BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, "
		cSQL += " BD6_CODPAD, BD6_CODPRO, BD6_VLRPAG, BD6_VLRPF, BD6_FASE, BD6_DATPRO, BD6_MATRIC, BD6_BLOPAG "
		
		If Select("PLSINT") > 0
			PLSINT->(DbCloseArea())
		EndIf
		
		PLSQuery(cSQL,"PLSINT")
		
		TcSetField("PLSINT","BD6_VLRPAG","N",17,2)
		TcSetField("PLSINT","BD6_VLRPF","N",17,2)
		
		PLSINT->(dbGoTop())
		While !PLSINT->(EOF())
			If PLSINT->BD6_BLOPAG == '0' .Or. Empty(PLSINT->BD6_BLOPAG)
					//1=Digitacao;2=Conferencia;3=Pronta;4=Faturada
				If PLSINT->BD6_FASE == '3' .And. PLSINT->BD6_CODPEG <> cPegBDX
					nPgto += PLSINT->BD6_VLRPF
					nValPag += PLSINT->BD6_VLRPAG
				EndIf
  			EndIf
			PLSINT->(dbSkip())
		EndDo
		PLSINT->(DbCloseArea())
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁBusco as guias de Resumo e de InternaГЦo para pegar os Ё
	//Ёvalores que jА foram calculados de coparticipaГЦo.     Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддды

	cSQL := " SELECT BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, "
	cSQL += " BD6_CODPAD, BD6_CODPRO, BD6_VLRPAG, BD6_VLRPF, BD6_FASE, BD6_DATPRO, BD6_MATRIC, "
	cSQL += " BD6_OPEUSR, BD6_CODEMP, BD6_TIPREG, BD6_BLOPAG "
	cSQL += " FROM " + RetSQLName("BD6")+" BD6 "
	cSQL += " INNER JOIN "+RetSQLName("BE4")+" BE4 "
	cSQL += " ON BE4_FILIAL  = '"+xFilial("BE4")+"' "
	cSQL += " AND BE4_CODOPE  = '"+cCodOpe+"' "
	cSQL += " AND BE4_CODEMP = '"+cCodEmp+"' "
	cSQL += " AND BE4_MATRIC = '"+cMatric+"' "
	cSQL += " AND BE4_TIPREG = '"+cTipReg+"' "
	cSQL += " AND (BE4_DATPRO >= '"+DTOS(aSadt[1][6])+"' "
	cSQL += " AND (BE4_TIPGUI = '03' OR BE4_TIPGUI = '05') " 

	If !Empty(aSadt[1][7]) .And. (aSadt[1][10]) == '03'//internaГao
		cSQL += " AND BE4_DATPRO <= '"+DTOS(aSadt[1][7])+"' "
		cSQL += " OR  BE4_DTALTA <= '"+DTOS(aSadt[1][7])+"' "
	EndIf
  	cSQL += " ) "
	cSQL += " AND BE4_CODOPE = BD6_CODOPE "
	cSQL += " AND BE4_CODLDP = BD6_CODLDP "
	cSQL += " AND BE4_CODPEG = BD6_CODPEG "
	cSQL += " AND BE4_NUMERO = BD6_NUMERO "
	cSQL += " AND BE4_MATRIC = BD6_MATRIC "
	cSQL += " AND BE4.D_E_L_E_T_ <> '*' "
	cSQL += " WHERE BD6_FILIAL = '" + xFilial("BD6") +"' "
	cSQL += " AND BD6_CODOPE = '"+cCodOpe+"' "
	cSQL += " AND BD6_SITUAC = '1' " //ATIVA
	cSQL += " AND BD6.D_E_L_E_T_ <> '*' "
	
	If Select("PLSINT") > 0
		PLSINT->(DbCloseArea())
	EndIf
	PLSQuery(cSQL,"PLSINT")
	
	TcSetField("PLSINT","BD6_VLRPAG","N",17,2)
	TcSetField("PLSINT","BD6_VLRPF","N",17,2)
	
	PLSINT->(dbGoTop()) 
	While !PLSINT->(EOF()) 
		lQuery := .T.
		If PLSINT->BD6_BLOPAG == '0' .Or. Empty(PLSINT->BD6_BLOPAG)
			If PLSINT->BD6_FASE == '3' //1=Digitacao;2=Conferencia;3=Pronta;4=Faturada
				nPgto += PLSINT->BD6_VLRPF
				nValPag += PLSINT->BD6_VLRPAG
			EndIf
  		EndIf
		PLSINT->(dbSkip())
	EndDo
	PLSINT->(DbCloseArea())
	
Else
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд ©
	//Ё Se a mudanГa de fase for de uma internaГao ou de um resumo,     Ё
	//Ё verifico se tem alguma SADT e pego os valores de coparticipaГЦo Ё
	//Ё jА calculados de SADT + Resumo ou + internaГЦo.                 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд ы
	
	cSQL := "SELECT BD6_CODOPE, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO, BD6_DATPRO, BD6_TIPGUI, "
	cSQL += " BD6_NUMERO, BD6_VLRPF, BD6_VLRPAG, BD6_FASE, BD6_CODLDP, BD6_CODPEG, BD6_ORIMOV, BD6_SEQUEN, "
	cSQL += " BD6_CODPAD, BD6_CODPRO, BD6_MATRIC, BD6_OPEUSR, BD6_CODEMP, BD6_TIPREG, BD6_BLOPAG "
	cSQL += " FROM "+RetSQLName("BD6")+" BD6 "
	cSQL += " INNER JOIN "+RetSQLName("BD5")+" BD5 "
	cSQL += " ON BD6_FILIAL = '"+xFilial("BD6")+"' AND
	cSQL += " BD6_CODOPE  = '"+cCodOpe+"' AND "
	cSQL += " BD6_CODEMP  = '"+cCodEmp+"' AND "
	cSQL += " BD6_MATRIC  = '"+cMatric+"' AND "
	cSQL += " BD6_TIPREG  = '"+cTipReg+"' AND "
	cSQL += " (BD6_DATPRO >= '"+dtos(dData)+"' OR "
	cSQL += " BD6_DATPRO  = '' ) AND "
	cSQL += " BD6_OPEUSR  = BD5_OPEUSR AND "
	cSQL += " BD6_CODEMP  = BD5_CODEMP AND "
//	cSQL += " BD6_MATRIC  = BD5_MATRIC AND "
	cSQL += " BD6_TIPREG  = BD5_TIPREG AND "
	cSQL += " BD6_DIGITO  = BD5_DIGITO AND "
	cSQL += " BD5.D_E_L_E_T_ = '' "
	cSQL += " WHERE "
	If cTipoGuia == '03'
		cSQL += " (BD6_TIPGUI  = '02' "
		cSQL += " OR BD6_TIPGUI  = '05') AND "
	ElseIf cTipoGuia == '05'
		cSQL += " (BD6_TIPGUI  = '02' "
		cSQL += " OR BD6_TIPGUI  = '03') AND "
	EndIf
	cSQL += " BD6.D_E_L_E_T_ = '' "
	cSQL += " GROUP BY BD6_CODOPE,BD6_CODEMP,BD6_MATRIC,BD6_TIPREG, BD6_DIGITO, BD6_DATPRO, BD6_TIPGUI, "
	cSQL += " BD6_NUMERO, BD6_VLRPF, BD6_VLRPAG, BD6_FASE,BD6_CODLDP, BD6_CODPEG, BD6_ORIMOV, BD6_SEQUEN, "
	cSQL += " BD6_CODPAD, BD6_CODPRO, BD6_MATRIC, BD6_OPEUSR, BD6_CODEMP, BD6_TIPREG, BD6_BLOPAG "
 
	If Select("PLSINT") > 0
		PLSINT->(DbCloseArea())
	EndIf
	
	PLSQuery(cSQL,"PLSINT")    //SADTS
	
	While !PLSINT->(EOF()) 
		If PLSINT->BD6_BLOPAG == '0' .Or. Empty(PLSINT->BD6_BLOPAG)
			If PLSINT->BD6_FASE == '3' //1=Digitacao;2=Conferencia;3=Pronta;4=Faturada
				nPgto += PLSINT->BD6_VLRPF
				nValPag += PLSINT->BD6_VLRPAG
			EndIf
  		EndIf
		PLSINT->(dbSkip())
	EndDo
	PLSINT->(dbGoTop()) 
	If cTipoGuia == '03'
		While !PLSINT->(EOF()) 
			aadd(aDadInt,{PLSINT->BD6_CODOPE,;
			PLSINT->BD6_CODLDP,;
			PLSINT->BD6_CODPEG,;
			PLSINT->BD6_NUMERO,;
			PLSINT->BD6_ORIMOV,;
			PLSINT->BD6_SEQUEN,;
			PLSINT->BD6_CODPAD,;
			PLSINT->BD6_CODPRO}) 		
			PLSINT->(dbSkip())
		EndDo 
	EndIf
	nDadInt := Len(aDadInt)
	PLSINT->(DbCloseArea())
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pego cada guia na hora da InclusЦo ou da MudanГa de Fase Ё
//Ё e vou aplicando a nova regra de coparticipaГЦo.          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

If (cTipoGuia == '02' .And. lQuery) .Or. cTipoGuia $ '03,05'
	cSQL := " SELECT BD6_FILIAL, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_CODPAD, BD6_CODPRO, "
	cSQL += " BD6_VLRPAG, BD6.BD6_VLRPF, BD6.BD6_FASE, BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DATPRO, BD6_HORPRO, " 
	cSQL += " BD6_BLOPAG, BD6_TIPGUI, BD6.R_E_C_N_O_ AS RECBD6  "
	
	If cTipoGuia $ "03,05" // InternaГЦo,Resumo
		cSQL += " , BE4_GUIINT, BE4_MATRIC, BE4_DTALTA, BE4_HRALTA, BE4_TIPALT "
	ElseIf cTipoGuia == "02" // InternaГЦo,Resumo
		cSQL += " , BD5_MATRIC "
	EndIf
	
	cSQL += " FROM " + RetSQLName("BD6")+" BD6 "
	
	If cTipoGuia == '02'//SADT
		cSQL += " INNER JOIN "+RetSQLName("BD5")+" BD5 "
		cSQL += " ON BD5_FILIAL = '"+xFilial("BD5")+"' "
		cSQL += " AND BD5_OPEUSR  = '"+cCodOpe+"' "
		cSQL += " AND BD5_CODLDP = '"+cCodLDP+"' "
		cSQL += " AND BD5_CODPEG = '"+cCodPEG+"' "
		cSQL += " AND BD5_NUMERO = '"+cNumero+"' "
		cSQL += " AND BD5_MATRIC = '"+cMatric+"' "
		cSQL += " AND BD5_OPEUSR = BD6_CODOPE "
		cSQL += " AND BD5_CODLDP = BD6_CODLDP "
		cSQL += " AND BD5_CODPEG = BD6_CODPEG "
		cSQL += " AND BD5_NUMERO = BD6_NUMERO "
		cSQL += " AND BD5_MATRIC = BD6_MATRIC "
		cSQL += " AND BD5.D_E_L_E_T_ <> '*' "
		
	Else
		cSQL += " INNER JOIN "+RetSQLName("BE4")+" BE4 "
		cSQL += " ON BD6_FILIAL = BE4_FILIAL " 
		cSQL += " AND BD6_CODOPE = BE4_CODOPE "
		cSQL += " AND BE4_MATRIC = BD6_MATRIC "
		cSQL += " AND BE4_FILIAL = '"+xFilial("BE4")+"' "
		cSQL += " AND BE4_CODOPE  = '"+cCodOpe+"' "
		cSQL += " AND BE4_MATRIC = '"+cMatric+"' "
		cSQL += " AND BE4_DTALTA <> '' "
		cSQL += " AND BE4_DATPRO <> '' "
		cSQL += " AND BE4_CODOPE = BD6_CODOPE "
		cSQL += " AND BE4_CODLDP = BD6_CODLDP "
		cSQL += " AND BE4_CODPEG = BD6_CODPEG "
		cSQL += " AND BE4_NUMERO = BD6_NUMERO "
		cSQL += " AND BE4_MATRIC = BD6_MATRIC "
		cSQL += " AND BE4.D_E_L_E_T_ <> '*' "
	EndIf
	
	If !Empty(cGuiInt)
		cSQL += " AND BE4_GUIINT = '"+cGuiInt+ "'"   //Se houver numero de solicitaГao, filtra por ele tambem para trazer os resumos de internaГao.
		cGuia := cGuiInt
	EndIf
	
	//cSQL += " WHERE BD6_FILIAL = '" + xFilial("BD6") +"' "
	//cSQL += " AND BD6_CODOPE = '"+cCodOpe+"' "
	
	cSQL += " WHERE BD6_SITUAC = '1' " //ATIVA
	cSQL += " AND BD6.D_E_L_E_T_ <> '*' "
	
	If Empty(cGuiInt) //se a mudanГa for de uma guia de internaГao filtra os dados desta condiГao
		If cTipoGuia $ "03,05" // InternaГЦo,Resumo
			cSQL += " AND (BE4_GUIINT = '"+cCodOpe+cCodLDP+cCodPEG+cNumero+ "'"
			cSQL += " OR BD6_CODLDP = '"+cCodLDP+"' "
			cSQL += " AND BD6_CODPEG = '"+cCodPEG+"') "
		Else
			cSQL += " AND BD6_CODLDP = '"+cCodLDP+"' "
			cSQL += " AND BD6_CODPEG = '"+cCodPEG+"' "
			If nDadGlo > 0 
				For nG := 1 To nDadGlo
					cSQL += " AND BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO <> '"+aDadGlo[nG][1]+aDadGlo[nG][2]+aDadGlo[nG][3]+aDadGlo[nG][4]+aDadGlo[nG][5]+aDadGlo[nG][6]+aDadGlo[nG][7]+aDadGlo[nG][8]+"' "
  		   		Next nG
			EndIf  
		EndIf
	EndIf
	cSQL += " ORDER BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_CODPAD, BD6_CODPRO "
EndIf

If Select("PLSBD6") > 0
	PLSBD6->(DbCloseArea())
EndIf
PLSQuery(cSQL,"PLSBD6")
TcSetField("PLSBD6","BD6_VLRPAG","N",17,2)
TcSetField("PLSBD6","BD6_VLRPF","N",17,2)

DbSelectArea("PLSBD6")
PLSBD6->(dbGoTop())

If !PLSBD6->(Eof()) .And. Empty(cGuia)
	cGuia := PLSBD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
EndIf

While !PLSBD6->(EOF())
	If cTipoGuia == '03'//INTERNAгAO
		If BD6->(MsSeek(xFilial("BD6")+PLSBD6->BD6_CODOPE+PLSBD6->BD6_CODLDP+PLSBD6->BD6_CODPEG+PLSBD6->BD6_NUMERO))
			If BD6->BD6_BLOPAG == '0' .Or. Empty(BD6->BD6_BLOPAG)
				If BD6->BD6_NUMERO == cNumero .And. BD6->BD6_CODPEG == cCodPEG
					nTotPag := BD6->BD6_VLRPAG
					nQtdProc ++
				EndIf	
  			EndIf
		EndIf
	ElseIf cTipoGuia == '05'//RESUMO
 		If PLSBD6->BD6_BLOPAG == '0' .Or. Empty(PLSBD6->BD6_BLOPAG)
 			If !lAnaGloCP .And. PLSBD6->BD6_VLRPF > 0
				If PLSBD6->BD6_FASE == '3' //.Or. PLSBD6->BD6_FASE == '2' //1=Digitacao;2=Conferencia;3=Pronta;4=Faturada
					nTotPag += PLSBD6->BD6_VLRPAG
					nCopPag += PLSBD6->BD6_VLRPF
				EndIf
			ElseIf lAnaGloCP
				nTotPag += PLSBD6->BD6_VLRPAG
			EndIf
			
			If PLSBD6->BD6_NUMERO == cNumero .And. PLSBD6->BD6_CODPEG == cCodPEG
				nQtdProc ++
			EndIf	
			
  		EndIf
	ElseIf cTipoGuia == '02'//SADT
		If BD6->(MsSeek(xFilial("BD6")+PLSBD6->BD6_CODOPE+PLSBD6->BD6_CODLDP+PLSBD6->BD6_CODPEG+PLSBD6->BD6_NUMERO+PLSBD6->BD6_ORIMOV+PLSBD6->BD6_SEQUEN+PLSBD6->BD6_CODPAD+PLSBD6->BD6_CODPRO))  
			If PLSBD6->BD6_BLOPAG == '0' .Or. Empty(PLSBD6->BD6_BLOPAG)
				If PLSBD6->BD6_VLRPF > 0
					If PLSBD6->BD6_FASE == '1' //1=Digitacao;2=Conferencia;3=Pronta;4=Faturada
						If PLSBD6->BD6_VLRPAG > 0
							nTotPag += PLSBD6->BD6_VLRPAG
							nCopPag += PLSBD6->BD6_VLRPF
							nQdtProPag ++     
						Else
							nQtdProc ++	
						EndIf	
					Else
						nQtdProc ++
					EndIf
				Else
					nQtdProc ++
				EndIf
	  		EndIf
		EndIf
	EndIf
	PLSBD6->(dbSkip())
EndDo

If nPgto > 0
	nCopPag := nPgto + nCopPag
EndIf

If nQtdProc == 0
	nQtdProc := nQdtProPag
	If nPgto == 0
		nCopPag := 0
	EndIf
EndIf

If nVlrPag == 0 .And. !lAnaGloCP
	nVlrPag := BD6->BD6_VLRPAG
ElseIf lAnaGloCP
	nVlrPag := 0   	   
EndIf

nValPag := nValPag + nVlrPag + nTotPag

PLSBD6->(dbGotop())

dbSelectArea("BRT")
dbSetOrder(1)//BRT_FILIAL, BRT_CODIGO, BRT_NOME, BRT_VIGINI, BRT_VIGFIM
If BRT->(MsSeek(xFilial("BRT")+cTabCop))
	cCodigo := BRT->BRT_CODIGO
	
	If dDataBase >= BRT->BRT_VIGINI .And. (dDataBase <= BRT->BRT_VIGFIM .Or. Empty(BRT->BRT_VIGFIM))
		dbSelectArea("BRU")
		dbSetOrder(1)//BRT_FILIAL, BRT_CODIGO, BRT_NOME, BRT_VIGINI, BRT_VIGFIM
		
		If BRU->(MsSeek(xFilial("BRU")+cCodigo))
			While !BRU->(EOF())
				If (xFilial("BRU")+BRU->BRU_CODIGO) == (xFilial("BRU")+cCodigo)
					If nValPag >= BRU->BRU_VLRINI .And. nValPag <= BRU->BRU_VLRFIM
						nValCop := NOROUND(BRU->BRU_VLRCOP - nCopPag,0) / nQtdProc //Pego o valor sem decimais
						nDif := NOROUND(BRU->BRU_VLRCOP - nCopPag,2) - NOROUND(BRU->BRU_VLRCOP - nCopPag,0) //Pego o valor apenas das decimais
						nCents := nValCop + nDif //Calculo o valor com decimais
						nValCopF := (BRU->BRU_VLRCOP - nCopPag)
						Exit
					EndIf
				EndIf
				BRU->(dbSkip())
			EndDo
		EndIf
	EndIf
EndIf

dbSelectArea("BD6")
dbSetOrder(1)//BD6_FILIAL, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_CODPAD, BD6_CODPRO

While !PLSBD6->(EOF())
	nQuant ++
	If BD6->(MsSeek(xFilial("BD6")+PLSBD6->BD6_CODOPE+PLSBD6->BD6_CODLDP+PLSBD6->BD6_CODPEG+PLSBD6->BD6_NUMERO+PLSBD6->BD6_ORIMOV+PLSBD6->BD6_SEQUEN+PLSBD6->BD6_CODPAD+PLSBD6->BD6_CODPRO))
		If (BD6->BD6_FASE == '1' .Or. lGlosa) .And. BD6->BD6_SITUAC == '1' .And. (BD6->BD6_BLOPAG == '0' .Or. Empty(BD6->BD6_BLOPAG))
			
			If cTipoGuia $ "03,05" // InternaГЦo,Resumo
				lMatric := BD6->BD6_MATRIC == PLSBD6->BE4_MATRIC
			ElseIf cTipoGuia == "02"
				lMatric := BD6->BD6_MATRIC == PLSBD6->BD5_MATRIC
			EndIf
			
			If lMatric
				BD6->(RecLock("BD6",.F.))
				If nValCop > 0
					If nQuant == nQtdProc
						nValCop := nCents //no ultimo registro gravo o valor com decimais
					BD6->BD6_VLRPF  := nValCop
					BD6->BD6_VLRTPF := nValCop
					BD6->BD6_CONSOL := '0' 
					BD6->BD6_TPPF   := "1"
					Else
						BD6->BD6_VLRPF  := nValCop
						BD6->BD6_VLRTPF := nValCop
						BD6->BD6_CONSOL := '0' 
						BD6->BD6_TPPF   := "1"
					EndIf		
				EndIf
				BD6->( MsUnlock() )
				
				dbSelectArea("BE4")
				BE4->(dbSetorder(1)) //BE4_FILIAL, BE4_CODOPE, BE4_CODLDP, BE4_CODPEG, BE4_NUMERO, BE4_SITUAC, BE4_FASE
				If BE4->(MsSeek(xFilial("BE4")+cGuia)) //POSIONO NA INTERNAгAO PARA SABER SE ESTA COM A ALTA FECHADA
					If (Empty(BE4->BE4_DTALTA) .Or. BE4->BE4_DTALTA <= ddataBase) .And. !Empty(BE4->BE4_HRALTA) .And. !Empty(BE4->BE4_TIPALT)
						BD6->(RecLock("BD6",.F.))
						BD6->BD6_CONSOL  := '1' 
						BD6->( MsUnlock() )
						
						dbSelectArea("BD6")
						dbSetOrder(1)//BD6_FILIAL, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_CODPAD, BD6_CODPRO
						
						For nDI := 1 To nDadInt 
							If BD6->(MsSeek(xFilial("BD6")+aDadInt[ndi][1]+aDadInt[ndi][2]+aDadInt[ndi][3]+aDadInt[ndi][4]+aDadInt[ndi][5]+aDadInt[ndi][6]+aDadInt[ndi][7]+aDadInt[ndi][8]))
       						BD6->(RecLock("BD6",.F.))
								BD6->BD6_CONSOL  := '1' 
								BD6->( MsUnlock() )
							EndIf	
						Next nDI
					EndIf
				Else
					BE4->(dbSetorder(4)) //BE4_FILIAL, BE4_OPEUSR, BE4_CODEMP, BE4_MATRIC, BE4_TIPREG, BE4_DATPRO, BE4_HORPRO
					If BE4->(MsSeek(xFilial("BE4")+PLSBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))
						If (Empty(BE4->BE4_DTALTA) .Or. BE4->BE4_DTALTA <= ddataBase) .And. !Empty(BE4->BE4_HRALTA) .And. !Empty(BE4->BE4_TIPALT)
							BD6->(RecLock("BD6",.F.))
							BD6->BD6_CONSOL  := '1'     
							BD6->( MsUnlock() )
							
							dbSelectArea("BD6")
							dbSetOrder(1)//BD6_FILIAL, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_CODPAD, BD6_CODPRO

							For nDI := 1 To nDadInt 
								If BD6->(MsSeek(xFilial("BD6")+aDadInt[ndi][1]+aDadInt[ndi][2]+aDadInt[ndi][3]+aDadInt[ndi][4]+aDadInt[ndi][5]+aDadInt[ndi][6]+aDadInt[ndi][7]+aDadInt[ndi][8]))
									BD6->(RecLock("BD6",.F.))
									BD6->BD6_CONSOL  := '1'    
									BD6->( MsUnlock() )
								EndIf	
							Next nDI
						EndIf
					EndIf
				EndIf
				RestArea(aAreaBE4)
			EndIf
		EndIf
	EndIf
	PLSBD6->(dbSkip())
EndDo

PLSBD6->(DbCloseArea())
RestArea(aAreaBRU)
RestArea(aAreaBRT)
RestArea(aAreaBD6)

Return

