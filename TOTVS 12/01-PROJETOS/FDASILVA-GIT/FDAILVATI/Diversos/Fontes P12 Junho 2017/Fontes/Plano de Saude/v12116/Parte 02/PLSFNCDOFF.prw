#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE 'MSOBJECT.CH'
#INCLUDE 'FWMVCDEF.CH'
#include "TOPCONN.CH"  
#include "TBICONN.CH"
#INCLUDE "fileio.ch"
#INCLUDE "PLSMGER.CH"
#INCLUDE "TOTVS.CH"

//--------------------------------------------------------------------
/*/{Protheus.doc} PLSSALLIB

Atualiza os status da BD5, BD6 e BD7 para cancelado quando chamada a função do Portal, do módulo de Digitação de Guias Off-Line

@author Roberto Arruda
@since 01/06/2016
@version P12
/*/
//-------------------------------------------------------------------
function PLSSALLIB(cIdenBD5, cNumLib)
	
	local nQtdPro := 0
	local cSequen := 0 
	local nQtdTotalLib := 0
	//Posiciona na guia de Liberação/Solicitação
    BEA->( DbGoTop() )
	BEA->( DbSetOrder(1) )//BEA_FILIAL + BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT + DTOS(BEA_DATPRO) + BEA_HORPRO
	
	If !BEA->( MsSeek( xFilial("BEA") + cNumLib ) )
		CoNout("BEA - Autorizacao nao encontrada - ["+cNumLib+"]")
		return
	EndIf
	//Atualiza stalib
	PLSATUCS("1")
	BD6->(DbSetOrder(1))
    If BD6->( MsSeek(xFilial("BD6") + cIdenBD5))//BD5->(BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_NUMERO + BD5_ORIMOV)) )
    	While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == xFilial("BD5") + cIdenBD5
                             //xFilial("BD5")+BD5->(BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_NUMERO + BD5_ORIMOV)
			//Quantidade do procedimento na execucao
			nQtdPro := BD6->BD6_QTDPRO
			cSequen := BD6->BD6_SEQUEN
			
			BE2->(DbSetOrder(6))
			cChvBE2Aux := BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT) + BD6->BD6_CODPAD + BD6->BD6_CODPRO
			
			Begin transaction
				If BE2->(MsSeek( xFilial("BE2") + cChvBE2Aux))
					While ! BE2->(Eof()) .And. xFilial("BE2") + BE2->(BE2_OPEMOV+BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT) + BD6->BD6_CODPAD + BD6->BD6_CODPRO == xFilial("BE2") + cChvBE2Aux
						nQtdTotalLib += BE2->BE2_QTDSOL
						
						BE2->( RecLock("BE2",.F.) )
							BE2->BE2_QTDPRO := BE2->BE2_QTDSOL
						BE2->( MsUnLock() )
				
						BE2->(DbSkip())    
					enddo
					
					if nQtdPro > nQtdTotalLib
						nQtdPro := nQtdTotalLib
					endif
					
				endif
			
				PLSATUSS(nil,.F.,nil,nil,"1",.F.,cNumLib + cSequen,1,nil,nil,nil,nQtdPro, BD6->BD6_CODPAD, BD6->BD6_CODPRO )
			
			end transaction
			
			BD6->(DbSkip())             
    	Enddo
    Endif    
return
//-------------------------------------------------------------------
/*/{Protheus.doc} PLSCNCGCOB

Atualiza os status da BD5, BD6 e BD7 para cancelado quando chamada a função do Portal, do módulo de Digitação de Guias Off-Line

@author Renan Martins
@since 01/06/2016
@version P12
/*/
//-------------------------------------------------------------------
function PLSCNCGCOB(cRecno, cSituac, cMotBloq)
LOCAL cChaveBDH := ""
LOCAL cRet		:= ""
Local nRecno		:= 0

Default cSituac	:= "2"
Default cMotBloq	:= ""

//Posiciono na BD5, conforme RECNO recebido
//Tratamento para converter letra em número e se número, manter, pois VAL dá erro se númerico
nRecno := IIF ( Valtype(cRecno) == "C", Val(cRecno), IIF(Valtype(cRecno) == "N", cRecno, "") )
BD5->( DbGoTo(nRecno) )

if !empty(alltrim(BD5->BD5_NRLBOR))
	PLSSALLIB(BD5->(BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_NUMERO + BD5_ORIMOV), BD5->BD5_NRLBOR)
endif

//Verifico se tem cobrança aberta por segurança
IF ( !PLSVERCCBG( (BD5->BD5_OPEUSR+BD5->BD5_CODEMP+BD5->BD5_MATRIC+BD5->BD5_TIPREG), (BD5->BD5_ANOPAG), (BD5->BD5_MESPAG), (BD5->BD5_SEQPF)) ) 
	cChaveBDH := BD5->BD5_OPEUSR + BD5->BD5_CODEMP + BD5->BD5_MATRIC + BD5->BD5_TIPREG + BD5->BD5_ANOPAG + BD5->BD5_MESPAG + BD5->BD5_SEQPF
	BDH->(DbSetOrder(3))
	If BDH->(DbSeek(xFilial("BDH")+cChaveBDH))  
        PLSM180Del() //Se esta consolidado exclui todos as ligacoes de eventos relativos a esta consolidacao
        BDH->(RecLock("BDH",.F.)) //Exclui a consolidacao referente a guia atual e a outras que estajam ligadas
        BDH->(DbDelete())
        BDH->(MsUnLock())
    Endif   
    
    //Atualização das tabelas, com referência ao status de cancelamento
    //Primeiro, Atualizo a BD5
	BD5->(RecLock("BD5",.F.))                             
		BD5->BD5_SITUAC := cSituac //Cancelado por Default
		BD5->BD5_MOTBLO := cMotBloq		
    BD5->(MsUnLock())

    //Segundo, atualizo a BD6 e seus itens relativos
    BD6->(DbSetOrder(1))
    If BD6->( MsSeek(xFilial("BD6") + BD5->(BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_NUMERO + BD5_ORIMOV)) )
    	While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
                             xFilial("BD5")+BD5->(BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_NUMERO + BD5_ORIMOV)
                             
        	BD6->(RecLock("BD6",.F.))
        		BD6->BD6_SITUAC := cSituac //Cancelado por Default
            BD6->(MsUnLock())          
            BD6->(DbSkip())
    	Enddo
    Endif         

    //Terceiro, atualizo a BD7 e suas participaçõe
    BD7->(DbSetOrder(1))
    If BD7->( MsSeek(xFilial("BD7") + BD5->(BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_NUMERO + BD5_ORIMOV)) )
    	While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV) == ;
                             xFilial("BD5")+BD5->(BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_NUMERO + BD5_ORIMOV)
        	BD7->(RecLock("BD7",.F.))
        		BD7->BD7_SITUAC := cSituac //Cancelado por Default
            BD7->(MsUnLock())    
            BD7->(DbSkip())
    	Enddo
    Endif         
ELSE
cRet := "Guia já cobrada e não pode ser cancelada"
ENDIF

Return (cRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} PLSVRPEGOF

Verifica se existe PEG aberta ou necessita de inclusão.

@author Renan Martins
@since 02/06/2016
@version P12
@obs Por convenção, quando se tratar de Guia Off-line, a PEG gerada ou editada sempre estará na Fase de Em Digitação, pois se trata
de PEG temporária, até que o prestador resolva gerar PEG pelo Portal, onde a Guia é transferida para outra PEG, conforme processo padrão.
Parâmetros:
cOrigem: Via Portal ou Remote / cTipoInc: Inclusão eletrônica ou manual / cNomeArq: nome do arquivo, caso venha por XML
cDatAte: data do atendimento, pois se não informar, caso seja inclusão de PEG, o sistema considera a data atual e desconsidera cAno e cMes
cDatRecP: data de recebimento da PEG / nQtdGuia: quantidade de guias a serem inseridas na PEG / nQtdItens: quantidade de procedimentos das guias inseridas
nVlrTot: valor total da guia / lDigoff: Se é inserção pelo Digitação Off-Line
/*/
//-------------------------------------------------------------------
function PLSVRPEGOF(cOpeMov, cOpeRDA, cCodRDA, cAno, cMes, cTipGuia, cSituac, cLotGui, cFase, cCodLdp, cOrigem,;
 					cTipoInc, cNomeArq, dDatAte, dDatRecP, nQtdGuia, nQtdItens, nVlrTot, lDigOff)
LOCAL aBCI			:= {}

LOCAL cChaveBCI		:= ""
LOCAL cCodLDD		:= IIF (lDigOff, GetNewPar("MV_PLSDIGP","7777"), IIF (!Empty(cCodLdp), cCodLdp, GetNewPar("MV_PLSPEGE","0000")) )
LOCAl cCodPeg		:= "" 
LOCAL cOriMov		:= ""

DEFAULT lDigOff 	:= .T. //Se vazio, irá tratar como guia de Digitação off-Line

DEFAULT cArq		:= IIF (!Empty(cNomeArq), cNomeArq, "") //Se vier por XML, necessita de nome do arquivo
DEFAULT cOpeMov		:= ""
DEFAULT cOpeRDA		:= ""
DEFAULT cCodRDA		:= ""
DEFAULT cAno		:= ""
DEFAULT cMes		:= ""
DEFAULT cTipGuia 	:= ""
DEFAULT cSituac		:= IIF (lDigOff, "1", cSituac) 	//1=Ativa
DEFAULT cLotGui		:= IIF (lDigOff, "" , cLotGui)	
DEFAULT cOrigem		:= IIF (lDigOff, "1", cOrigem) 	// 1- Via Portal 
DEFAULT cFase		:= IIF (lDigOff, "1", cFase) 	// Padrão "Em Digitação". Quando Off-Line, a PEG é apenas temporária, até geração do Protocolo de PEG.
DEFAULT cTipoInc 	:= IIF (lDigOff, "2", cTipoInc) //1-Pelo Remote / 2-Por via eletrônica
DEFAULT cDgOffL		:= IIF (lDigOff, "1", "0") //1 - Se inclusão de PEG pelo Digitação, preciso gravar no campo BCI_DIGOFF
DEFAULT cCodLDD		:= IIF (lDigOff, GetNewPar("MV_PLSDIGP","7777"), IIF (!Empty(cCodLdp), cCodLdp, GetNewPar("MV_PLSPEGE","0000")) )

DEFAULT dDtaPeg		:= IIF (!Empty(dDatAte), dDatAte, nil)		
DEFAULT dDatRecP	:= IIF (!Empty(dDatRecP), dDatRecP, dDatabase)

DEFAULT nQtdGuia	:= 1	//Quantidade de Guias que estão sendo inseridas na PEG.
DEFAULT nQtdItens	:= 0 	//Itens presentes nas guias (procedimentos)
DEFAULT nVlrTot		:= 0	//Valor total dos procedimentos da guia


//Localizo a guia na BCL, para recuperar o tipo de Movimento
BCL->( DbSetOrder(1) )
BCL->( MsSeek( xFilial("BCL") + cOpeMov + cTipGuia ) )
cOriMov := BCL->BCL_CDORIT // 1=Guias de Consultas/Servicos;2=Guia de Internacao;3=Outros;4=Autorizacao Odontologica. Grava na BD5, BD6 e BD7->_ORIMOV

//Monto a chave para pesquisa na BCI
cChaveBCI := cOpeRDA + cCodRDA + cAno + cMes + cTipoInc + cFase + cSituac + cTipGuia + (cCodLDD + Space( TamSX3("BCI_CODLDP")[1]-Len( AllTrim(cCodLDD))))

BCI->(dbSetOrder(4)) //BCI_FILIAL, BCI_OPERDA, BCI_CODRDA, BCI_ANO, BCI_MES, BCI_TIPO, BCI_FASE, BCI_SITUAC, BCI_TIPGUI, BCI_CODLDP
If !BCI->( MsSeek(xFilial("BCI")+upper(cChaveBCI)) ) .and. !BCI->( MsSeek(xFilial("BCI")+lower(cChaveBCI)) )
	//Se não encontrar, insiro nova PEG
	PLSIPP(cOpeMov, cCodLDD, cOpeRDA, cCodRDA, cMes, cAno , dDatRecP, cTipGuia, cLotGui, nil, cFase, cArq, nQtdItens, nQtdGuia, nVlrTot, cOrigem, cSituac, dDtaPeg, cDgOffL)
Else 
	//Atualizo a PEG localizada
	PLSATUPP(nQtdItens,nVlrTot, nQtdGuia, .F., cOpeMov, cCodLDD, BCI->BCI_CODPEG )
EndIf

//Retornar os dados da BCI para gravação
//Array: 1ª Código da PEG, 2ª Código Local de Digitação, 3ª Origem Movimento, 4ª Situação, 5ª Fase, 6ª Mês, 7ª Ano, 8ª RECNO BCI
aBCI := {BCI->BCI_CODPEG, cCodLDD, cOriMov, cSituac, cFase, cMes, cAno, BCI->(RECNO())}

Return (aBCI)


//-------------------------------------------------------------------
/*/{Protheus.doc} PLSMFMTOF

Muda Fase da guia quando o prestador seleciona a opção que deseja finalizar a edição da guia no Portal

@author Renan Martins
@since 03/06/2016
@version P12
@obs A rotina irá receber os parâmetros de Alias (que no digitação Off-Line será BD5) / RECNO do registro na BD5 (opcional) ou
a Chave (BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_NUMERO), para encontrar o registro / RECNO BCI pois o sistema necessita
cMulti se deseja que a mudança seja feita em Multithread ou não: "S"-Usar Multithread / "N"-Não usar MultiThread / "C"-Conforme cadastro BSO
cCodRDA: Se cMulti for S, cCodRDA é opcional.
/*/
//-------------------------------------------------------------------
Function PLSMFMTOF (cAlias, nReg, cChave, nRecBCI, cMulti, cCodRda)
LOCAL aDadosMF		:= {}
LOCAL aRETMF		:= {}

Local cRpcServer	:= GetNewPar("MV_PLSSRV", "")  //Server de conexão
Local nRPCPort 		:= GetNewPar("MV_PLSPRT", 0)	//Porta de Conexão
Local cRPCEnv 		:= GetNewPar("MV_PLSENV", GetEnvServer())	//Environment
LOCAL cEmpPls		:= GetNewPar("MV_EMPRPLS", "99")	// Pega a empresa de trabalho do PLS
LOCAL cFilPls		:= PADR(GetNewPar("MV_FILIPLS", "01"),FWSizeFilial())	// Pega a filial de trabalho do PLS

Local lMulCad		:= .F.

Local oServer		:= nil

DEFAULT cChave 		:= "" 
DEFAULT nReg		:= 0
DEFAULT cAlias		:= "BD5"
DEFAULT cMulti		:= "C"
DEFAULT cCodRDA		:= "XX"


//Verifico se nReg e cChave estão vazios. Se ambos estão vazios, não é possível localizar o registro, pois não estamos posicionados e saio da Função.
IF (Empty(cChave) .AND. nReg == 0)
	ConOut("Chaves de pesquisa estão vazias. Não é possível mudar a fase.")	
	Return
ELSEIF ( Empty(nRecBCI) )
	ConOut("Registro da BCI não informado!")	
	Return	
ENDIF

//Array para passar parâmetros: 1ª POSIÇÃO: cAlias / 2ª POSIÇÃO: número do registro (BD5) / 3ª POSIÇÃO: numero da guia 
aDadosMF := {cAlias, nReg, cChave, nRecBCI, cEmpPls, cFilPls }


//Verificar cadastro da RDA para Multithread Mudança de Fase
IF (cMulti == "C")
	BAU->( DbSetOrder(1))
	IF ( BAU->(MsSeek(xFilial("BAU")+cCodRDA)) )  
		lMulCad	:= IIF (BAU->BAU_MULTTH == "1", .T., .F.)
	ELSE
		lMulCad	:= .F.
	ENDIF	
ENDIF


//Verifico se o multitherads está ativo ou não, conforme configuração
IF ( cMulti == "N" .OR. (cMulti == "C" .AND. !lMulCad) ) 
	aRETMF := PLSMFDGOFF (aDadosMF, .F.)
	Return (aRETMF)
ENDIF

// Vai chamar a função inicial de posicionamento e depois a PLSA500FAS
If empty(cRpcServer)
	StartJob("PLSMFDGOFF",GetEnvServer(),.F.,aDadosMF, .T.)
Else
	oServer := TRPC():New( cRPCEnv )
	If oServer:Connect( cRpcServer, nRPCPort )
		oServer:StartJob("PLSMFDGOFF", .F., aDadosMF, .T.)
		oServer:Disconnect()
	Else
		ConOut("Conexao indisponivel com o servidor: " + cRPCServer)
	EndIf
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSMFDGOFF

Permite a mudança de fase em startjob (Multi Threads), para as guias off-line. Passa os parâmetros necessários para o posicionamento. 

@author Renan Martins
@since 03/06/2016
@version P12
@obs A rotina irá utilizar Multi Threads, pois algumas guias podem conter inúmeros procedimentos
cAlias: Alias da pesquisa (BD5) / nReg: RECNO do alias / cChave: Chave de Pesquisa , caso não tenha o RECNO do Registro
O retorno aRetM irá armazenar as informaç~eos da seguinte forma: 1ª POSIÇÃO: Mensagem de retorno (Sucesso ou Falha)
1ª 
/*/
//-------------------------------------------------------------------
Function PLSMFDGOFF (aDadosMF, lMulti) 
LOCAL aRetM		:= {}

LOCAL cAlias	:= aDadosMF[1]
LOCAL cCodOpe	:= ""
LOCAL cFase   	:= ""
LOCAL cMsg		:= ""
LOCAL cSituac 	:= ""
LOCAL cTipGui	:= ""

LOCAL dDatAlt	:= nil
LOCAL dDatPro 	:= nil

IF (lMulti)
	RpcSetType(3)
	rpcSetEnv(aDadosMF[5], aDadosMF[6],,,'PLS',, )
ENDIF

//Verifico se a BCI está posicionada no registro informado pelo Recno BCI. Se não estiver reposiciono.
IF ( BCI->(RECNO()) <> aDadosMF[4] )
	BCI->( DbGoTo(aDadosMF[4]) ) 
ENDIF


//Verifico se foi passado o nReg das BD5 - POSIÇÃO 2
IF ( !Empty(aDadosMF[2]) )
	(cAlias)->( DbGoTo(aDadosMF[2]) )
ELSE
	(cAlias)->( DbSetOrder(1)) //BD5_FILIAL + BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_NUMERO + BD5_SITUAC + BD5_FASE + dtos(BD5_DATPRO) + BD5_OPERDA + BD5_CODRDA
	IF !(cAlias)->( MsSeek(xFilial(cAlias) + aDadosMF[3]) )
		cMsg := "Ocorreu algum erro e não foi possível efetuar a Mudança de Fase da Guia"
		Return (ARetM := {.F., cMsg})
	ENDIF	
ENDIF

//Com registro posicionado pelo RECNO ou chave de pesquisa, pego a Fase, situação, data do procedimento, Código Operadora e Tipo de Guia.
cFase   	:= &(cAlias+"->"+cAlias+"_FASE")
cSituac 	:= &(cAlias+"->"+cAlias+"_SITUAC")
cCodOpe		:= &(cAlias+"->"+cAlias+"_CODOPE")
cTipGui		:= &(cAlias+"->"+cAlias+"_TIPGUI")
dDatPro 	:= &(cAlias+"->"+cAlias+"_DATPRO")


//Verifico se tem cobrança aberta por segurança
If PLSVERCCBG(&(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+;
                           &(cAlias+"->"+cAlias+"_TIPREG"),&(cAlias+"->"+cAlias+"_ANOPAG"),&(cAlias+"->"+cAlias+"_MESPAG"),&(cAlias+"->"+cAlias+"_SEQPF"))
	cMsg := "Guia já cobrada e não pode ser cancelada"
	Return (ARetM := {.F., cMsg})     
Endif              


//Verificamos se o registro posicionado pode ter sua fase mudada, se possui data de procedimento e caso Resumo de internação, se tem Data de Alta                 
If ! ( (cFase $ "1") .And. (cSituac == "1") )
	cMsg := "Guia não pode ter sua fase alterada! " 
	Return (ARetM := {.F., cMsg})

ELSEIF ( Empty(dDatPro) )
	cMsg := "Guia não pode ter sua fase alterada, pois está sem a data do procedimento!"
	
	Return (ARetM := {.F., cMsg}) 
	
Endif

// Execução da Mudança de Fase. Segundo parâmetro indica se tratatd e Mudança de fase apenas de guia "1" ou se é da PEG toda - "2". COmo é guia, 
// passamos o indetificador "1". A função está no fonte PLSMCTMD                       
aRet := PLSXMUDFAS(cAlias, "1", cCodOpe, cTipGUi, dDatPro, .F., nil, nil, nil, .F., nil,;
					nil, nil, .F., nil, nil, nil, nil, nil, nil, nil,;
					nil, nil, nil, nil, nil, nil, nil,.F.)
					   					   
If aRet[1]
	cMsg := "Sucesso, Guia Finalizada!" //"Mudanca de Fase concluida com sucesso !!!"
ELSE	
	cMsg := "Ocorreram algumas críticas com a guia:"
Endif

//Montagem do Array de resposta
aAdd(aRetM, aRet[1])
aAdd(aRetM, cMsg)
aAdd(aRetM, aRet[2]) // Array com as críticas

Return (aRetM)


//-------------------------------------------------------------------
/*/{Protheus.doc} PLSPGDRECN

Permite a mudança de fase em startjob (Multi Threads), para as guias off-line. Passa os parâmetros necessários para o posicionamento. 

@author Renan Martins
@since 03/06/2016
@version P12
@obs Recebo o array com os dados que são permitidos para alteração
1ª número da guia / 2º Tipo de atendimento / 3º Indicação de Acidente / 4º Tipo de Consulta
5º Tipo de Saída / 6º Valor Consulta
/*/
//-------------------------------------------------------------------
function PLSPGDRECN(aDados, aItens)
LOCAL cCodPeg	:= ""
LOCAL cNumero	:= ""
LOCAL cCodLdp	:= ""
LOCAL cCodOpe	:= ""
LOCAL cChave	:= ""
LOCAL lRet		:= .F.
LOCAL nOBS1		:= (TamSX3("BEA_MSG01")[1])

LOCAL nI		:= 0
LOCAl nRecBD5	:= 0
LOCAL nRecBCI	:= 0

BEGIN TRANSACTION
	//Posiciono nos índices
	BEA->( DbSetOrder(1) )
	BD5->( DbSetOrder(1) )
	BD6->( DbSetOrder(1) )
	BCI->( DbSetOrder(1) )
	
	//verifico se existe a chave na BEA
	IF ( BEA->( MsSeek(xFilial("BEA")+aDados[1]) ) ) 
		cCodPeg	:= BEA->BEA_CODPEG
		cNumero	:= BEA->BEA_NUMGUI
		cCodLdp	:= BEA->BEA_CODLDP
		cCodOpe := BEA->BEA_OPEMOV	
		
		//Atualizo as tabelas de atendimento
		BEA->(RecLock("BEA",.F.))
		FOR nI := 2 TO LEN (aDados) //Pois a primeira posição SEMPRE será o número da guia
			aSep := {}
			aSep := Separa(aDados[nI], ':', .F.)
			IF (!Empty(aSep[2]))
				cChave := Alltrim("BEA->BEA_"+aSep[1])

				IF ( !cChave $ ("BEA->BEA_OBSERV, BEA->BEA_CDPFRE") )  //Pois a observação grava em vários campos, não é memo.......................
					cPrep := PrepColTI(aSep[2], cChave)
					&(cChave) := Alltrim(cValtoChar(cPrep))
				ELSEIF (cChave == "BEA->BEA_CDPFRE" .AND. BEA->BEA_CDPFRE <> aSep[2] )
					PLSVRFPEC(aSep[2], "BEA")	
				ELSE	
					BEA->BEA_MSG01 := SubStr(AllTrim(aSep[2]),1, nOBS1)
					BEA->BEA_MSG02 := IIF (Len(aSep[2]) > nOBS1, SubStr(AllTrim(aSep[2]),nOBS1+1,Len( AllTrim(ASep[2]) ) ), "")  
				ENDIF	
			
			ENDIF	                                                                                                                                                                        
		NEXT
		BEA->(msUnLock())
		
		//Atualizo as tabelas de cobrança
		//BD5_FILIAL + BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_NUMERO + BD5_SITUAC + BD5_FASE + dtos(BD5_DATPRO) + BD5_OPERDA + BD5_CODRDA
		IF BD5->( MsSeek(xFilial("BD5") + cCodOpe + cCodLdp + cCodPeg + cNumero ) ) 
			nRecBD5 := BD5->(RECNO())
			BD5->(RecLock("BD5",.F.))
			FOR nI := 2 TO LEN (aDados) //Pois a primeira posição SEMPRE será o número da guia
				aSep := {}
				aSep := Separa(aDados[nI], ':', .F.)
				IF (!Empty(aSep[2]))
					cChave := Alltrim("BD5->BD5_"+aSep[1])
	
					IF ( !cChave $ ("BD5->BD5_OBSERV, BD5->BD5_CDPFRE") )  //Pois a observação não grava na BD5...............
						cPrep := PrepColTI(aSep[2], cChave)
						&(cChave) := Alltrim(cValtoChar(cPrep))
					ELSEIF (cChave == "BD5->BD5_CDPFRE" .AND. BD5->BD5_CDPFRE <> aSep[2] )
						PLSVRFPEC(aSep[2], "BD5")	
					ENDIF	
				
				ENDIF	                                                                                                                                                                        
			NEXT                                                                                                                                                               
			BD5->(msUnLock())
		ENDIF
		lRet := .T.
	ENDIF
	
	
	//Valor da consulta. Será gravado o valor nas tabelas BE2 e BD6 e depois, a Fase será retornada e mudada novamente, para que o sistema realize todos os cálculos
	IF (!Empty(aItens) .AND. nRecBD5 <> 0)
	
		//Vou retornar a Fase da Guia, devido a mudança de valor, para que o sistema recalcule os pagamentos
		IF (BCI->(MsSeek(xFilial("BCI")+cCodOpe+cCodLdp+cCodPeg)))
			nRecBCI := BCI->(RECNO())
		ENDIF
		
		//Retorno a Fase da Guia
		IF ( PLSA500RFS("BD5",nRecBD5,6,,.F.,.T.) )	
		
			//Se verdadeiro, conseguir retornar a fase para Digitação
			IF BE2->( MsSeek(xFilial("BE2")+aDados[1]) )
				BE2->(RecLock("BE2",.F.))
				FOR nI := 1 TO LEN (aItens) 
					aSep := {}
					aSep := Separa(aItens[nI], ':', .F.)
					IF (!Empty(aSep[2])) //Por enquanto, apenas valor 
						cChave := Alltrim("BE2->BE2_"+aSep[1])
						&(cChave) := Val(AllTrim(StrTran(aSep[2],",","")))
					ENDIF	                                                                                                                                                                        
				NEXT
				BE2->(msUnLock())	
			ENDIF
		
			//Atualizo as tabelas de cobrança BD6
			IF BD6->( MsSeek(xFilial("BD6") + cCodOpe + cCodLdp + cCodPeg + cNumero ) ) 
				nRecBD6 := BD6->(RECNO())
				BD6->(RecLock("BD6",.F.))
				FOR nI := 1 TO LEN (aItens) 
					aSep := {}
					aSep := Separa(aItens[nI], ':', .F.)
					IF (!Empty(aSep[2])) //Por enquanto, apenas valor 
						cChave := Alltrim("BD6->BD6_"+aSep[1])
						&(cChave) := Val(AllTrim(StrTran(aSep[2],",","")))
					ENDIF	                                                                                                                                                                        
				NEXT                                                                                                                                                               
				BD6->(msUnLock())
			ENDIF
		ELSE
			lRet := .F.  //Deixo retorno como falso
		ENDIF
	
	//Vou Mudar de Fase com Thread, utilizando a função do Portal, para revalorizar a guia e proceder com todas as alterações necessárias.
		IF lRet
			PLSMFMTOF ("BD5", nRecBD5, nil, nRecBCI)
		ENDIF
		
	ENDIF
END TRANSACTION

Return (lRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} PLSVRFPEC

Procurar executrantes no caso da guia de Consulta. 

@author Renan Martins
@since 03/06/2016
@version P12
@obs 
/*/
//-------------------------------------------------------------------
Function PLSVRFPEC(cCod, cAlias)
LOCAL cCod 	:= Alltrim(cCod)

BB0->( DbSetOrder(1) ) //BB0_FILIAL + BB0_CODIGO
IF ( BB0->( MsSeek(xFilial("BB0")+cCod )) ) 
	IF (cAlias == "BEA")
		BEA->BEA_SIGEXE := BB0->BB0_CODSIG   
		BEA->BEA_REGEXE := BB0->BB0_NUMCR
		BEA->BEA_ESTEXE := BB0->BB0_ESTADO
		BEA->BEA_NOMEXE := BB0->BB0_NOME
	ELSE
		BD5->BD5_SIGEXE := BB0->BB0_CODSIG   
		BD5->BD5_REGEXE := BB0->BB0_NUMCR
		BD5->BD5_ESTEXE := BB0->BB0_ESTADO
	ENDIF	
ENDIF	
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} PrepColTI

Realizar De/Para nos campos alterados utilizando PLSGETVINC
@author Renan Martins
@since 03/06/2016
@version P12
@obs 
/*/
//-------------------------------------------------------------------
Function PrepColTI(cCod, cChave)
LOCAL cCodRet := ""

//PLSGETVINC (cColuna, cAlias, lMsg, cCodTab , cVlrTiss, lPortal, aTabDup, cPadBkp )
Do Case
	Case cChave $ ("BEA->BEA_INDACI, BD5->BD5_INDACI")
		cCodRet := PLSGETVINC("BTU_CDTERM", "BEA", .F., "36",  cCod,.T.)
	
	Case cChave $ ("BEA->BEA_TIPCON, BD5->BD5_TIPCON")
		cCodRet := PLSGETVINC("BTU_CDTERM", "", .F., "52",  cCod,.T.)
	
	Case cChave $ ("BEA->BEA_TIPSAI, BD5->BD5_TIPSAI")
		cCodRet := PLSGETVINC("BTU_CDTERM", "BEA", .F., "39",  cCod,.T.)
	
	Case cChave $ ("BEA->BEA_TIPATE, BD5->BD5_TIPATE")
		cCodRet := PLSGETVINC("BTU_CDTERM", "", .F., "50",  cCod,.T.)

EndCase
Return( IIF(!Empty(cCodRet), cCodRet, cCod) )


//Retorna Dados dos Profissionais
Function PLSREBD7PRO (cRecno)
LOCAL aParticip := {}
LOCAL cSQL 		:= ""
LOCAL cCodLdp 	:= ""
LOCAL cCodPEG 	:= ""
LOCAL cNumero 	:= ""
LOCAL cOrimov 	:= ""
LOCAL cCodOpe 	:= ""
LOCAL cRec			:= IIF (Valtype(cRecno) == "N", cRecno, Val(cRecno))
LOCAL cCGC			:= ""
BB0->( DbSetOrder(1) ) //BB0_FILIAL + BB0_CODIGO - Para pegar apenas CNPJ/CPF 

IF ( BD5->( DbGoto(cRec) ) )
	cCodLdp 	:= BD5->BD5_CODLDP
	cCodPEG 	:= BD5->BD5_CODPEG
	cNumero 	:= BD5->BD5_NUMERO
	cOrimov 	:= BD5->BD5_ORIMOV
	cCodOpe 	:= BD5->BD5_CODOPE
	
	cSql := " SELECT DISTINCT BD7_CODRDA, BD7_REGPRE,BD7_NOMPRE, BD7_CDPFPR, BD7_SIGLA, BD7_ESTPRE, BD7_SEQUEN, BD7_CODTPA, BD7_ESPEXE, BD7_DESESP "
	cSql += iif(BD7->(fieldpos("BD7_CBOEXE"))>0, ", BD7_CBOEXE", ", '' AS BD7_CBOEXE" ) 
	cSql += " FROM " + RetSqlName("BD7") 
	cSql += " WHERE BD7_FILIAL = '" + xFilial("BD7") + "' AND BD7_CODOPE = '" + cCodOpe + "'"
	cSql += " AND BD7_CODLDP = '" + cCodLdp + "' AND BD7_CODPEG = '" + cCodPEG + "'"
	cSql += " AND BD7_NUMERO = '" + cNumero + "' AND BD7_ORIMOV = '" + cOrimov + "' AND D_E_L_E_T_ = ' ' "  

	cSQL := ChangeQuery(cSQL)
	TCQUERY cSQL NEW Alias "DADOSBD7"

	If !DADOSBD7->(Eof())
	
	    While !DADOSBD7->( Eof() )
	    
			If ( BB0->( MsSeek(xFilial("BB0") + DADOSBD7->BD7_CDPFPR)) )
			
				If empty(BB0->BB0_CGC)
				
					BAU->(dbSetOrder(5))
					
					If ( BAU->( MsSeek(xFilial("BAU") + DADOSBD7->BD7_CDPFPR)) )
					
						cCGC := BAU->BAU_CPFCGC
						
					EndIf
					
				Else
				
					cCGC := BB0->BB0_CGC
					
				EndIf
				
			 	aAdd (aParticip, {DADOSBD7->BD7_SEQUEN, DADOSBD7->BD7_CODTPA, cCGC, DADOSBD7->BD7_NOMPRE, DADOSBD7->BD7_SIGLA, DADOSBD7->BD7_REGPRE, DADOSBD7->BD7_ESTPRE, DADOSBD7->BD7_ESPEXE, DADOSBD7->BD7_CDPFPR, DADOSBD7->BD7_DESESP, DADOSBD7->BD7_CBOEXE})
			
			Else
			
				aAdd (aParticip, {DADOSBD7->BD7_SEQUEN, DADOSBD7->BD7_CODTPA, '000000000', DADOSBD7->BD7_NOMPRE, DADOSBD7->BD7_SIGLA, DADOSBD7->BD7_REGPRE, DADOSBD7->BD7_ESTPRE, DADOSBD7->BD7_ESPEXE, DADOSBD7->BD7_CDPFPR, DADOSBD7->BD7_DESESP,DADOSBD7->BD7_CBOEXE})
			
			EndIf
			
			DADOSBD7->( DbSkip() )	
			
		EndDo
		
	EndIf
	
EndIf

DADOSBD7->( DbCloseArea() )  
       
Return (aParticip)

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSMDFSGDIG

Realizar De/Para nos campos alterados utilizando PLSGETVINC
@author Renan Martins
@since 03/06/2016
@version P12
@obs 
/*/
//-------------------------------------------------------------------
Function PLSMDFSGDIG (cRecno, cTipo)
LOCAL aCriticas := {}
LOCAL nRecnoBCI := 0
LOCAL nRecBD5

If (Valtype(cRecno) <> "N")
	nRecBD5 = Val(cRecno)
ELSE
	nRecBD5 = cRecno
ENDIF	

IF (nRecBD5 != BD5->(recno()))
	BD5->(DbGoTo(nRecBD5))
Endif

cOpeMov		:= BD5->BD5_CODOPE
cCodRDA		:= BD5->BD5_CODRDA
cCodLDP		:= BD5->BD5_CODLDP
cCodPEG		:= BD5->BD5_CODPEG
//Monto a chave para pesquisa na BCI
cChaveBCI := cOpeMov + cCodLDP + cCodPeg

BCI->(DbSetOrder(1)) 
If BCI->( MsSeek(xFilial("BCI")+ cChaveBCI) )
  nRecnoBCI := BCI->(RECNO())
EndIf

aCriticas := PLSMFMTOF ("BD5", nRecBD5, "", nRecnoBCI, "C", cCodRda)

Return aCriticas



//-------------------------------------------------------------------
/*/{Protheus.doc} PLSMDFSGDIG

Realizar De/Para nos campos alterados utilizando PLSGETVINC
@author Renan Martins
@since 03/06/2016
@version P12
@obs 
/*/
//-------------------------------------------------------------------
Function PLSMFCRITP (cChave)
LOCAL nRecBD5
LOCAL aCrit 	:= {}
LOCAL cCodPro	:= ""
LOCAL cCodGlo := ""

BDX->(DbSetOrder(1))
BDX->(MsSeek(xFilial("BDX")+cChave))

While !BDX->(EOF()) .AND. BDX->(BDX_CODOPE + BDX_CODLDP + BDX_CODPEG + BDX_NUMERO + BDX_ORIMOV) == cChave
	IF (!Empty(BDX->BDX_NIVEL) .and. (cCodGlo <> BDX->BDX_CODGLO .or. cCodPro <> BDX->BDX_CODPAD + BDX->BDX_CODPRO))
		aAdd( aCrit, {BDX->BDX_CODPRO + " - " + BDX->BDX_DESPRO, PLSRETCRI (AllTrim(BDX->BDX_CODGLO))} )
		cCodPro := BDX->BDX_CODPAD + BDX->BDX_CODPRO
		cCodGlo := BDX->BDX_CODGLO
	ENDIF
	BDX->(DbSkip())
	
ENDDO

Return aCrit