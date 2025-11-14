#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "GPEM026.CH" 

Static lTemGC		:= fIsCorpManage( FWGrpCompany() ) // verifica se a empresa tem gestao corporativa

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณ GPEM026A ณ Autor ณ Christiane Vieira                           ณ Data ณ 13/11/2015 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Rotina de Envio de Eventos - Relacionados ao funcionแrio                           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ GPEM026A()                                                                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Generico                                                                           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ                ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAnalista     ณ Data     ณ FNC/Requisito  ณ Chamado ณ  Motivo da Alteracao                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณChristiane V.ณ01/12/2015|                ณTTTT69   ณIntegracao do registro S-2190 com o TAF    ณฑฑ
ฑฑณChristiane V.ณ08/12/2015|                ณTTTTA0   ณIntegracao do registro S-2200 com o TAF    ณฑฑ
ฑฑณMarcia Moura ณ23/06/2016|                ณTVKVQ0   ณIntegracao registro S2200 com o TAF 2.2.3  ณฑฑ
ฑฑณMarcia Moura ณ09/08/2016ณ                ณTVMRZU   ณGeracao do registro S2205 leiaute 2.2.3    ณฑฑ
ฑฑณMarcia Moura  ณ19/08/2016ณ               ณTVMRZU   ณUtilizacao do codigo unico do SRA para     ณฑฑ
ฑฑณ              ณ          ณ               ณ         ณidentificacao do funcionario no TAf        ณฑฑ
ฑฑณMarcia Moura  ณ26/08/2016ณ               ณTVMRZU   ณTratamento para o Novo Status da TafGetStatณฑฑ
ฑฑณ              ณ          ณ               ณ         ณ-1, que significa registro nใo encontrado  ณฑฑ
ฑฑณ              ณ          ณ               ณ         ณapenas para recompilar o fonte             ณฑฑ
ฑฑณMarcia Moura  ณ27/09/2016ณ               ณTVUUFA   ณInclusao do controle geracao S-2206        ณฑฑ
ฑฑณMarcia Mouraณ27/04/2017ณDRHESOCP-38     ณIntegracao do TAF - registro s2200					  ณฑฑ
ฑฑณMarcia Mouraณ08/05/2017ณDRHESOCP-40     ณIntegracao do TAF - registro s2205                    ณฑฑ
ฑฑณMarcos Cout ณ09/05/2017ณDRHESOCP-225     ณ          ณRealizar a gera็ใo do evento S-2300       ณฑฑ
ฑฑณ            ณ          ณ                 ณ          ณCompatibiliza็ใo do eSocial layout 2.2.01 ณฑฑ
ฑฑณMarcia Mouraณ10/05/2017ณDRHESOCP-985     ณ          ณRealizar a gera็ใo do evento S-2206       ณฑฑ
ฑฑณMarcos Cout.|11/05/2017|DRHESOCP-237     |          |Realizar a gera็ใo do evento S-2300       *ฑฑ
ฑฑณ            |          |                 |          |para o Cadastro de Dependentes (GPEA020)  ณฑฑ
ฑฑณMarcos Cout.|12/05/2017|DRHESOCP-249     |          |Realizar a gera็ใo do evento S-2306       *ฑฑ
ฑฑณ            |          |                 |          |para o Cad. Funcionario e Cad. Autonomo   ณฑฑ
ฑฑณEduardo Vic |12/05/2017|DRHESOCP-224     |          |Inclusใo de Chamada de Fun็ใo para buscade*ฑฑ
ฑฑณ            |          |                 |          |salario                                   ณฑฑ
ฑฑณMarcos Cout |29/05/2017|DRHESOCP-308     |          |Realizado ajustes para trazer os dados da *ฑฑ
ฑฑณ            |          |                 |          |variavel de memoria do sistema (S-2190)   ณฑฑ
ฑฑณMarcos Cout |12/06/2017|DRHESOCP-384	    |          |WAR ROOM (1a Semana) + Merge              ณฑฑ 
ฑฑณ            |          |                 |          |Realizado ajuste no TSV e TCV: Esta envi_ *ฑฑ
ฑฑณ            |          |                 |          |ando TAG de estrangeiro mesmo se for BR   ณฑฑ
ฑฑณ            |          |                 |          |Ajustado pesquisa do nPagoFixo e aPagoFixoณฑฑ
ฑฑณOswaldo L   |13/06/2017|DRHESOCP-400     |          |Evita msg de alerta no loop do GPEM036    ณฑฑ
ฑฑณOswaldo L   |13/06/2017|DRHESOCP-447     |          |Ajuste do teste da fun็ใo na pilha S1200  ณฑฑ
ฑฑณMarcos Cout |21/06/2017|DRHESOCP-458     |          |Realizar ajustes diversos na gera็ใo do   ณฑฑ
ฑฑณ            |          |                 |          |evento S2300 - Trab Sem Vinculo           ณฑฑ
ฑฑณMArcia Mouraณ23/06/2017ณDRHESOCP-470     ณ         ณInclusao de novos campos para temporario   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณfIncPreAd   บAutor  ณChristiane Vieira   บ Data ณ  02/12/15 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณ Registro Preliminar de Admissใo                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGPEM026-                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function fIncPreAd()
Local cXml 		:= ""
Local cFilEnv	:= ""
Local aRet		:= {}
Local aErros	:= {}
Local aFilInTaf := {}
Local aArrayFil := {}
Local lGravou	:= .T.

	aRet:= TafExisEsc('S2190')
	if aRet[2] <> '2.2'
		Aviso(OemToAnsi(STR0001), OemToAnsi(STR0037), {OemToAnsi(STR0038)}) //"Atencao"##"A versใo do TAF estแ desatualizada, nใo serแ possivel efetuar o envio dos eventos."##"Ok"
		Return()
	EndIf
	
	fGp23Cons(@aFilInTaf, @aArrayFil)
	cFilEnv         := aFilInTaf[1,2]

 	cXml += '<eSocial>'
 	cXml += '	<evtAdmPrelim>' 					 										
	cXml += '		<infoRegPrelim>'
	cXml += '			<cpfTrab>'    	+ M->RA_CIC				+ '</cpfTrab>'
	cXml += '			<dtNascto>' 	+ dTOS(M->RA_NASC)		+ '</dtNascto>'
	cXml += '			<dtAdm>'		+ dTOS(M->RA_ADMISSA)		+ '</dtAdm>' 
	cXml += '		</infoRegPrelim>'
 	cXml += '	</evtAdmPrelim>'						
 	cXml += '</eSocial>'
 	
 	
	//Enviar como parametro a filial do Protheus na posi็ใo 1 e o XML na posi็ใo 2			 							 	
 	aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S2190")
 	If Len( aErros ) > 0
 		MsgAlert(OemToAnsi(STR0035) + SRA->RA_MAT + OemToAnsi(STR0036) + aErros[1], OemToAnsi(STR0001) ) 			//  "Atencao"
 		lGravou := .F.
 	Endif
Return lGravou

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณfIntAdmiss  บAutor  ณChristiane Vieira   บ Data ณ  02/12/15 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณ Registro Preliminar de Admissใo                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGPEM026-                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function fIntAdmiss(cAliasSRA, lAltCad, nOpca,cReg,cTFilial,aDep,cCodUn)
Local aArea		 	:= GetArea()
Local aAreaRBW		:= RBW->(GetArea())
Local aAreaSR6 
Local cFilEnv    	:= ""
Local aErros 		:= {}
Local cEstCivi		:= "%'S','C','Q','D','V','M'%"
Local aEstCivi		:= {{'S','1'},{'C','2'},{'Q','3'},{'D','4'},{'V','5'},{'M','2'}}
Local nPosEC 		:= 0
Local aRacaCor		:= {{'2','1'},{'4','2'},{'8','3'},{'6','4'},{'1','5'},{'9','6'}}
Local nRacaCor 		:= 0 
Local aInstrucao	:= {{'10','01'},{'20','02'},{'25','03'},{'30','04'},{'35','05'},{'40','06'},{'45','07'},;
						{'50','08'},{'55','09'},{'65','11'},{'75','12'},{'85','10'},{'95','12'}}
Local nPosInstr		:= 0
Local aTpRegTrab	:= {{'30','3'}}
Local nTpRegTrab	:= 0
Local aPagoFixo		:= {{'H','1'},{'D','2'},{'S','3'},{'M','5'},{'T','6'},{'N','7'},{'P','5'},{'I','5'},{'J','5'},{'E','5'},{'A','5'}}
Local nPagoFixo		:= 0
Local aCatCNH		:= {{'1','A'},{'2','B'},{'3','C'},{'4','D'},{'5','E'},{'6','AB'},{'7','AC'},{'8','AD'},{'9','AE'}}
Local nPosCCNH		:= 0
Local aCargo		:= {}
Local nPosSQ3CC		:= 0
Local nPosSQ3sCC	:= 0
Local aDependent	:= {}
Local aVinculoT		:= {}
Local aEstagio		:= {}
Local aInstit		:= {}
Local aCoord		:= {}
Local aAgente		:= {}
Local aAso			:= {}
Local nI			:= 0
Local aSind			:= {}
Local aCC			:= {}
Local nPosLot		:= 0
Local nPosSind		:= 0
Local nTotVinc		:= 0
Local lDataDBF		:= .F.
Local dOpcao
Local dAdmissao
Local lGravaOpc		:= .T.
Local nPosEstb		:= 0
Local aEstb			:= {}
Local aRet			:= {}
Local aFilInTaf 	:= {}
Local aArrayFil 	:= {}
Local lMemo			:= .F.
Local aTurno		:= {}
Local nPosTurno		:= 0
Local cTpInscr		:= ""
Local cInscr		:= ""
Local cNomTrab		:= ""
Local cNomAux		:= ""
Local cXml			:= ""
Local cObsDef		:= ""
Local cObsVinc		:= ""
Local cFonePrinc	:= ""
Local cFoneAltern	:= ""
Local cMotSubs		:= ""
Local cCPFSubs		:= ""
Local cMatrSubs		:= ""
Local cCCSubs		:= ""
Local cDscJorn		:= ""
Local cTpJorn		:= ""
Local lFilFuncao 	:= .T. 
Local CodUnico		:= ""
Local dDataRefP 	:= ""
Local cDia 			:= ""
Local cSalario		:= ""
Local cIntegra		:= ""
Local aAreaRFS		:= RFS->(GetArea()) 
Local aAreaRA0		:= RA0->(GetArea()) 
Local aAreaQuery := ""
Local cCatEFD		:= ""
Local lGravou 			:= .T.


Default lAltCad		:= .F.
Default nOpca := 0
Default cReg := "S2200"
Default cTFilial := ""
Default aDep:={}
Default cCodUn := (cAliasSRA)->RA_CODUNIC

fGp23Cons(@aFilInTaf, @aArrayFil)
cFilEnv         := aFilInTaf[1,2]

dDataRefP := Date()

aRet:= TafExisEsc(cReg)
If aRet[2] <> '2.2'
	Aviso(OemToAnsi(STR0001), OemToAnsi(STR0037), {OemToAnsi(STR0038)}) //"Atencao"##"A versใo do TAF estแ desatualizada, nใo serแ possivel efetuar o envio dos eventos."##"Ok"
	Return()
EndIf


lFilFuncao	:= fGM23Func()
aSind	:= fGM23Sind() 
aCC		:= fGM23CTT()	
aEstb	:= fGM23SM0() 
						
lMemo		:= .F.
			
Begin Transaction

	//CATEGORIA DO FUNCIONARIO
	cCatEFD := M->RA_CATEFD

	//TRABALHADOR
	cNomAux  := IIF(!EMPTY(ALLTRIM(M->RA_NOMECMP)),SUBSTR(M->RA_NOMECMP,1,60),ALLTRIM(M->RA_NOME) )
	cNomTrab := FSubst(cNomAux)
	nPosEC	  := aScan(aEstCivi,{|x| Alltrim(x[1]) == M->RA_ESTCIVI})
	nPosInstr := aScan(aInstrucao,{|x| Alltrim(x[1]) == M->RA_GRINRAI})
	nPosRacaCor	  := aScan(aRacaCor,{|x| Alltrim(x[1]) == M->RA_RACACOR})
	
	//NASCIMENTO
	cPais	  := fM23Pais(ALLTRIM(M->RA_CPAISOR))
	
	//DOCUMENTOS
	nPosCCNH  := aScan(aCatCNH,{|x| Alltrim(x[1]) == M->RA_CATCNH})
	
	//INFO DEFICIสNCIA
	#IFNDEF TOP 
		If ALLTRIM(M->RA_OBSDEFI) <> ""
			lMemo 	:= .T. 
			cObsDef	:= M->RA_OBSDEFI
		EndIf
	#ENDIF	
		
	//DEPENDENTES
	aDependent:= {}
	if len(aDep) == 0 
		aDependent:= fGM23Dep(sra->RA_FILIAL, M->RA_MAT)
	else
		aDependent:= aDep
	Endif
	
	
	//CONTATO
	If !Empty(M->RA_DDDFONE)
		cFonePrinc := ALLTRIM(M->RA_DDDFONE) + SUBSTR(M->RA_TELEFON,1,11) 													
	Else
		cFonePrinc := SUBSTR(M->RA_TELEFON,1,13)
	EndIf
	cFonePrinc := "0"+AllTrim(StrTran(StrTran(cFonePrinc, "-",""), ".",""))
	
	If !Empty(M->RA_DDDCELU)
		cFoneAltern := ALLTRIM(M->RA_DDDCELU) + SUBSTR(M->RA_NUMCELU,1,11) 													
	Else
		cFoneAltern := SUBSTR(M->RA_NUMCELU,1,13)
	EndIf	
	cFoneAltern := "0"+ AllTrim(StrTran(StrTran(cFoneAltern, "-",""), ".",""))			

		
	//VINCULO
	dAdmissao   := M->RA_ADMISSA
	nTpRegTrab	:= aScan(aTpRegTrab,{|x| Alltrim(x[1]) == M->RA_VIEMRAI})
	aVinculoT 	:= fGM23Vinc((cAliasSra)->RA_FILIAL, M->RA_MAT)
	fGM23Estag((cAliasSra)->RA_FILIAL,(cAliasSra)->RA_MAT, dDataRefP, @aEstagio, @aInstit, @aAgente, @aCoord )
	nTotVinc 	:= LEN(aVinculoT)	
	
	//FGTS
	If !empty(M->RA_OPCAO)
		lGravaOpc := .T.
		dOpcao := M->RA_OPCAO
		
		If dAdmissao >= STOD('04/10/1988') .AND. (dAdmissao <> dOpcao)
			dOpcao := dAdmissao
			lGravaOpc := .T.
		EndIf
											
		If M->RA_CATEFD == '105' .AND. dOpcao < STOD('22/01/1998')
			lGravaOpc := .F.
		EndIf
		
		If M->RA_CATEFD == '104' .AND. dOpcao < STOD('01/03/2000')
			lGravaOpc := .F.
		EndIf
		
		If M->RA_CATEFD == '103' .AND. dOpcao < STOD('20/12/2000')
			lGravaOpc := .F.
		EndIf
		
		If dOpcao < STOD('01/01/1967')
			lGravaOpc := .F.
		EndIf
											
		//Optante pelo FGTS
		If 	dOpcao >= STOD('04/10/1988')
			nOptante:= '1'
		Else
			nOptante := IIf(M->RA_ALTOPC=='S','1','2')
		EndIf
	EndIf				
		
	
	//REMUNERACAO
	nPagoFixo := aScan(aPagoFixo,{|x| Alltrim(x[1]) == M->RA_CATFUNC})
		
	//LOCAL DE TRABALHO - conforme leiaute sempre levar do estabalecimento que esta vinculado
	//por isso retirado o controle por cento vamos sempre gerar pela Filial			
	cTpInscr	:= ""
	cInscr		:= ""
			
	If EMPTY(cTpInscr) .OR. EMPTY(cInscr)
		if empty(cTFilial) 
			nPosEstb 	:= aScan(aEstb, {|x| x[1] == ALLTRIM((cAliasSRA)->RA_FILIAL)})
		else
			nPosEstb 	:= aScan(aEstb, {|x| x[1] == ALLTRIM(cTFilial)})
		Endif
		If nPosEstb > 0
			cTpInscr	:= aEstb[nPosEstb,3]
			cInscr		:= aEstb[nPosEstb,2]
		EndIf
	EndIf				
		
	//TIPO DE JORNADA - HORมRIO CONTRATUAL
	aTurno	:= fGM23Tur("SRA")
	fGrvHorTAF("SRA",cFilEnv)
	
	//Procura Turno
	cTpJorn := ""
	cDscJorn := ""
	aAreaSR6		:= GetArea()
	dbSelectArea("SR6")
	SR6->(dbGoTop()) //Posiciona no inicio da tabela de regras
	IF empty(SR6->R6_FILIAL)
		cChaveSR6 := xFilial("SR6")+ M->RA_TNOTRAB
	Else
		cChaveSR6 := SR6->R6_FILIAL+ M->RA_TNOTRAB
	Endif
	if dbseek(cChaveSR6) // so gera se o turno for encontrado
		if val(SR6->R6_TPJORN) >1
			cTpJorn := "9"
		else
			cTpJorn := IIF(SR6->R6_TPJORN == "00", "1", "2")
		endif
		if SR6->R6_TPJORN == "02"
			cDscJorn := "ESCALA 12 X 36"
		endif 
	Endif	
	RestArea(aAreaSR6)
	
	
								
	//HORARIO CONTRATUAL
	nPosTurno := 0
	If M->RA_TPJORNA == "1" .AND. Len(aTurno) > 0 .AND. ;
		(!(EMPTY(M->RA_TNOTRAB)) .AND.  !(EMPTY(M->RA_REGRA)))
		
		nPosTurno := 1
	EndIf
		
		
//Inํcio da Gera็ใo do XML
	If !(EMPTY(cFilEnv))

		//Gera็ใo do registro S-2100 ou S-2200
		If (cCatEFD $ '101*102*103*104*105*106*301*302*303*306*307*309') 
			cXml += '<eSocial>'
			if cReg == 'S2200'
				cXml += '	<evtAdmissao>'
			Elseif cReg == 'S2205'
				cXml += '	<evtAltCadastral>'
			Elseif cReg == 'S2100
				cXml += '	<evtCadInicial>'
			Endif
			
			//TRABALHADOR 			 			 					 										
			if cReg == 'S2200' .OR. cReg == 'S2100'
				cXml += '<trabalhador>'
			elseif cReg == 'S2205'
				cXml += '<ideTrabalhador>'
			endif		
	     	cXml += '<cpfTrab>'    	+ ALLTRIM(M->RA_CIC)	+ '</cpfTrab>'
	
			if cReg == 'S2205'
				cXml += '</ideTrabalhador>'
			Endif
	       // Registro de alteracao contratual
	     	 
	       // Registro de alteracao cadastral
	     	if cReg == 'S2205' 
				cXml += '	<alteracao>' 
					cXml += ' <dtAlteracao>' + DTOS(dDataBase) + '</dtAlteracao>'
						cXml += '<dadosTrabalhador>'
			Endif
			
			if cReg == 'S2200' .OR. cReg == 'S2205' .OR. cReg == 'S2100'
			
				CodUnico := SRA->RA_CODUNIC		
			
		     	cXml += '<nisTrab>'+ ALLTRIM(M->RA_PIS)	+ '</nisTrab>'
		     	cXml += '<nmTrab>'+ cNomTrab   					+ '</nmTrab>'
		     	cXml += '<sexo>'		  	+ M->RA_SEXO	 		+ '</sexo>'
		     	cXml += '<racaCor>' 	 	+ IIf(nPosRacaCor> 0, aRacaCor[nPosRacaCor,2], "")    	+ '</racaCor>'
		     	cXml += '<estCiv>' 		+ IIf(nPosEC > 0, aEstCivi[nPosEC,2], "") + '</estCiv>'
		     	cXml += '<grauInstr>'	+ IIf(nPosInstr>0,aInstrucao[nPosInstr,2], "") + '</grauInstr>'
		     	cXml += '<nmSoc>'		+ ALLTRIM(M->RA_NSOCIAL) + '</nmSoc>'
		     	
	     	endif 
	     	
			if cReg == 'S2200' .or. cReg == 'S2100'
		     	if cReg == 'S2200'
		     		IF substr(M->RA_TIPOADM,2,1) == "A"
		     			cXml += '<indPriEmpr>'	+ "S" + '</indPriEmpr>'
		    		ELSE
		     			cXml += '<indPriEmpr>'	+ "N" + '</indPriEmpr>' 
					ENDIF
				Endif     	
				//NASCIMENTO				     							
				cXml += '<nascimento>' 
				cXml += '<dtNascto>'    	+ dTOS(M->RA_NASC)		+ '</dtNascto>'
				If M->RA_CPAISOR=="01058" .AND. M->RA_NATURAL != "EX"
					cXml += '<codMunic>'    	+ ALLTRIM(M->RA_CODMUNN)+ '</codMunic>'
					cXml += '<uf>' 			+ M->RA_NATURAL		+ '</uf>'
				Endif
				cXml += '<paisNascto>' 	+ cPais 	  					+ '</paisNascto>'
				cXml += '<paisNac>' 		+ fM23Pais(ALLTRIM(M->RA_NACIONC))+ '</paisNac>'
				cXml += '<nmMae>'		+ M->RA_MAE			+ '</nmMae>' 
		     	cXml += '<nmPai>'		+ M->RA_PAI			+ '</nmPai>'
		     	cXml += '</nascimento>'
		    Endif
		    if cReg == 'S2200' .OR. cReg == 'S2205'.OR. cReg == 'S2100'
				//DOCUMENTOS				     	
		     	cXml += '<documentos>' 
		     	cXml += '<CTPS>'
		     	cXml += '<nrCtps>'     + M->RA_NUMCP		+ '</nrCtps>'
		     	cXml += '<serieCtps>'  + M->RA_SERCP		+ '</serieCtps>'
		     	cXml += '<ufCtps>'     + M->RA_UFCP		+ '</ufCtps>'
		     	cXml += '</CTPS>'
		     	cXml += '<RIC>'
		     	cXml += '<nrRic>'   	  + M->RA_NUMRIC		 + '</nrRic>'
		     	cXml += '<orgaoEmissor>' + M->RA_EMISRIC    + '</orgaoEmissor>'
		     	cXml += '<dtExped>'    + DtoS(M->RA_DEXPRIC)+ '</dtExped>'
		     	cXml += '</RIC>'
		     	cXml += '<RG>'
		     	cXml += '<nrRg>'  	  + Substr(ALLTRIM(M->RA_RG),1,14) + '</nrRg>'
		     	cXml += '<orgaoEmissor>'+ M->RA_RGEXP		+ '</orgaoEmissor>'
		     	cXml += '<dtExped>'	  + DtoS(M->RA_DTRGEXP)+ '</dtExped>'
		     	cXml += '</RG>'
		     	cXml += '<RNE>'
		     	cXml += '<nrRne>'  	  + M->RA_RNE			+ '</nrRne>'
		     	cXml += '<orgaoEmissor>'+ M->RA_RNEORG		+ '</orgaoEmissor>'
		     	cXml += '<dtExped>'    + DtoS(M->RA_RNEDEXP)+ '</dtExped>'
		     	cXml += '</RNE>'
		     	cXml += '<OC>'
		     	cXml += '<nrOc>'       + M->RA_CODIGO  	+ '</nrOc>' 			 				 			 		
				cXml += '<orgaoEmissor>'+ M->RA_OCEMIS		+ '</orgaoEmissor>'
				cXml += '<dtExped>'    + DtoS(M->RA_OCDTEXP)+ '</dtExped>'
				cXml += '<dtValid>' 	  + DtoS(M->RA_OCDTVAL)		+ '</dtValid>'		 					 		
				cXml += '</OC>'
				cXml += '<CNH>'
				cXml += '<nrRegCnh>'		+ M->RA_HABILIT	+ '</nrRegCnh>'
				cXml += '<dtExped>'		+ DtoS(M->RA_DTEMCNH)	+ '</dtExped>'
				cXml += '<ufCnh>'		+ M->RA_UFCNH		+ '</ufCnh>'		 		
				cXml += '<dtValid>'		+ DtoS(M->RA_DTVCCNH) 	+ '</dtValid>'										 					 								 								 								 						 									 						 								 			 			 			 												
				cXml += '<dtPriHab>'		+ ""						+ '</dtPriHab>'										 					 								 								 								 						 									 						 								 			 			 			 												
				cXml += '<categoriaCnh>'	+ IIf(nPosCCNH>0, aCatCNH[nPosCCNH,2], "")+ '</categoriaCnh>'										 					 								 								 								 						 									 						 								 			 			 			 												
				cXml += '</CNH>'	
				cXml += '</documentos>'
		     	cXml += '<endereco>'
			//ENDEREวO				     	
		     	If EMPTY(M->RA_RESEXT) .OR. M->RA_RESEXT=='2'
			     	cXml += '<brasil>'
					cXml += '<tpLograd>'		+ M->RA_LOGRTP	+ '</tpLograd>'
					cXml += '<dscLograd>'	+ M->RA_LOGRDSC	+ '</dscLograd>'
					cXml += '<nrLograd>'		+ M->RA_LOGRNUM	+ '</nrLograd>'		 		
					cXml += '<complemento>'	+ M->RA_COMPLEM 	+ '</complemento>'										 					 								 								 								 						 									 						 								 			 			 			 												
					cXml += '<bairro>'		+ M->RA_BAIRRO	+ '</bairro>'										 					 								 								 								 						 									 						 								 			 			 			 												
					cXml += '<cep>'			+ M->RA_CEP		+ '</cep>'
					cXml += '<codMunic>'		+ AllTrim(M->RA_CODMUN)+ '</codMunic>'		 		
					cXml += '<uf>'			+ M->RA_ESTADO 	+ '</uf>'										     	
			     	cXml += '</brasil>'
		     	Else
			     	cXml += '<exterior>'
					cXml += '<paisResid>'	+ fM23Pais(ALLTRIM(M->RA_PAISEXT)) + '</paisResid>'
					cXml += '<dsLograd>'		+ M->RA_LOGRDSC	+ '</dscLograd>'
					cXml += '<nrLograd>'		+ Iif( !Empty( M->RA_LOGRNUM ), M->RA_LOGRNUM, "S/N")	+ '</nrLograd>'		 		
					cXml += '<complemento>'	+ M->RA_COMPLEM 	+ '</complemento>'										 					 								 								 								 						 									 						 								 			 			 			 												
					cXml += '<bairro>'		+ M->RA_BAIRRO	+ '</bairro>'										 					 								 								 								 						 									 						 								 			 			 			 												
					cXml += '<nmCid>'		+ M->RA_MUNICIP	+ '</nmCid>'
					cXml += '<codPostal>'	+ M->RA_CPOSTAL 	+ '</codPostal>'										     	
			     	cXml += '</exterior>'
		     	Endif 
		     	cXml += '</endereco>'
		     	
			//TRABALHADOR ESTRANGEIRO
			If( M->RA_CPAISOR <> "01058" .AND. !Empty( M->RA_CPAISOR ) )				     	
		     	cXml += '<trabEstrangeiro>'
		     	
				cXml += '<dtChegada>'	+ DtoS(M->RA_DATCHEG)   + '</dtChegada>'
				
				If Val(M->RA_CLASEST) == 0
					cXml += '<classTrabEstrang>'+ '' + '</classTrabEstrang>'
				Else						 
					cXml += '<classTrabEstrang>'+Alltrim(Str(Val(M->RA_CLASEST))) + '</classTrabEstrang>'
				Endif
				
				If( !Empty(M->RA_CASADBR) )
					cXml += '<casadoBr>'		+ M->RA_CASADBR	+ '</casadoBr>'		 		
				EndIf
				
				If( !Empty(M->RA_FILHOBR) )
					cXml += '<filhosBr>'		+ M->RA_FILHOBR 	+ '</filhosBr>'
				EndIf
								     	
		     	cXml += '</trabEstrangeiro>'
		    EndIf
		     	
			//INFO DEFICIสNCIA				     	
				If lMemo .OR. M->RA_PORTDEF <> "******" 
			     	cXml += '<infoDeficiencia>'
			     	cXml += '<defFisica>'		+ IIf (AT("1",M->RA_PORTDEF) > 0 , "S" , "N") + '</defFisica>'
			     	cXml += '<defVisual>'		+ IIf (AT("3",M->RA_PORTDEF) > 0 , "S" , "N")	+ '</defVisual>'
			     	cXml += '<defAuditiva>'		+ IIf (AT("2",M->RA_PORTDEF) > 0 , "S" , "N")	+ '</defAuditiva>'
			     	cXml += '<defMental>'		+ IIf (AT("4",M->RA_PORTDEF) > 0 , "S" , "N")	+ '</defMental>'
			     	cXml += '<defIntelectual>'	+ IIf (AT("5",M->RA_PORTDEF) > 0 , "S" , "N")	+ '</defIntelectual>'
			     	cXml += '<reabReadap>'		+ IIf (AT("6",M->RA_PORTDEF) > 0 , "S" , "N") + '</reabReadap>'
					cXml += '<infoCota>'		+ 	IIF(M->RA_CTPCD == '1','S','N')		 	+ '</infoCota>'
	 		     	cXml += '<observacao>'		+ cObsDef											 	+ '</observacao>'
			     	cXml += '</infoDeficiencia>'				     	 		
		     	Endif		
			//DEPENDENTES				     	    
		     	If Len(aDependent) > 0
		     		For nI:= 1 To Len(aDependent)
				     	cXml += '<dependente>'
				     	if val(aDependent[nI,1])<03 
					     	cXml += '<tpDep>'+aDependent[nI,1]+'</tpDep>'
				     	elseif val(aDependent[nI,1])>=03 .and. val(aDependent[nI,1]) <=05
					     	cXml += '<tpDep>03</tpDep>'
						elseif val(aDependent[nI,1])>=06 .and. val(aDependent[nI,1]) <=08							     	
					     	cXml += '<tpDep>04</tpDep>'
						elseif val(aDependent[nI,1])==09
					     	cXml += '<tpDep>05</tpDep>'
						elseif val(aDependent[nI,1])==10
					     	cXml += '<tpDep>06</tpDep>'
						elseif val(aDependent[nI,1])==11
					     	cXml += '<tpDep>07</tpDep>'
						elseif val(aDependent[nI,1])==12
					     	cXml += '<tpDep>99</tpDep>'
				     	Endif
				     	cXml += '<nmDep>'		+ aDependent[nI,2]	+ '</nmDep>'
				     	cXml += '<dtNascto>'		+ iif (valtype(aDependent[nI,3]) == "D",DTOS(aDependent[nI,3]),aDependent[nI,3]) 	+ '</dtNascto>'
				     	cXml += '<cpfDep>'		+ aDependent[nI,4]	+ '</cpfDep>'
				     	cXml += '<depIRRF>'		+ aDependent[nI,5]	+ '</depIRRF>'
				     	cXml += '<depSF>'	    + aDependent[nI,6]  + '</depSF>'
				     	cXml += '<depPlan>'		+ aDependent[nI,7]  + '</depPlan>'
				     	if val(aDependent[nI,1])==5 .or. val(aDependent[nI,1])==8 .or. val(aDependent[nI,1])== 11
					     	cXml += '<incTrab>S</incTrab>'
					    else
					     	cXml += '<incTrab>N</incTrab>'
						Endif						     	 
				     	cXml += '</dependente>'
				     Next nI				     	 
		     	Endif 	
			//APOSENTADORIA				     	
		     	cXml += '<aposentadoria>'
		     	cXml += '<trabAposent>'		+ IIf(M->RA_EAPOSEN=='1','S','N') + '</trabAposent>'
		     	cXml += '</aposentadoria>'
			//CONTATO				     																				 								 			
		     	cXml += '<contato>'
		     	cXml += '<fonePrinc>'		+ cFonePrinc				+ '</fonePrinc>'
		     	cXml += '<foneAlternat>'		+ cFoneAltern				+ '</foneAlternat>'
		     	cXml += '<emailPrinc>'		+ M->RA_EMAIL		+ '</emailPrinc>'
		     	cXml += '<emailAlternat>'	+ M->RA_EMAIL2 	+ '</emailAlternat>'
		     	cXml += '</contato>'
		    Endif
		    		
	     	if cReg == 'S2205'
				cXml += '</dadosTrabalhador>'
				cXml += '</alteracao>'
				cXml += '</evtAltCadastral>' 
			else
				if cReg == 'S2200' .or. cReg == 'S2100'
					cXml += '</trabalhador>'
				Endif
						//VINCULO						
						if cReg == 'S2200' .or. cReg == 'S2100'
							cXml += '<vinculo>'
				   			cXml += '<matricula>'    	+ cCodUn	+ '</matricula>'
				   		endif
				   		if cReg == 'S2206'
							cXml += '<vinculo>'
				   		Endif					 
				   		
						If nTpRegTrab > 0
							cXml += '<tpRegTrab>'    	+ aTpRegTrab[nTpRegTrab,2]		+ '</tpRegTrab>'
						Else
							cXml += '<tpRegTrab>'    	+ IIf(M->RA_VIEMRAI # '30|35','1',"")	+ '</tpRegTrab>'
						Endif				     	
				     	cXml += '<tpRegPrev>'     	+ M->RA_TPPREVI		+ '</tpRegPrev>'
						if cReg == 'S2200'
					     	cXml += '<nrRecInfPrelim>'   + ""							+ '</nrRecInfPrelim>' //chris - verificar
		 			    Endif
					    if cReg == 'S2206'
							cXml += '</vinculo>' 
				   		 Endif					 
					    
				//INFO REGIME TRABALHO
					     cXml += '<infoRegimeTrab>'
				//INFO CELETISTA
					    cXml += '<infoCeletista>'
						if cReg == 'S2200'.or. cReg == 'S2100'
						    cXml += '<dtAdm>' 	  + dTOS(M->RA_ADMISSA)		+ '</dtAdm>'
						    cXml += '<tpAdmissao>' + IIf(nTotVinc>0, aVinculoT[1,1],"1") + '</tpAdmissao>'
						    cXml += '<indAdmissao>'+ IIf(nTotVinc>0, aVinculoT[1,2],"1") + '</indAdmissao>'
						Endif
					    cXml += '<tpRegJor>'	  + M->RA_TPJORNA				+ '</tpRegJor>'
					    cXml += '<natAtividade>'+IIf(M->RA_VIEMRAI $ ('20|25|70|75'),'2','1') + '</natAtividade>'
						If !EMPTY(M->RA_SINDICA) .AND. LEN(aSind) > 0
							nPosSind := aScan(aSind,{|x| x[1] == FWxFilial("RCE",(cAliasSRA)->RA_FILIAL) .AND. x[2] ==M->RA_SINDICA})
						    cXml += '<dtBase>'	        + IIf (nPosSind > 0, aSind[nPosSind,4], "")	+ '</dtBase>'
						    cXml += '<cnpjSindCategProf>'+ IIf (nPosSind > 0, aSind[nPosSind,3], "")	+ '</cnpjSindCategProf>'
					    Endif
					    
						if cReg == 'S2200' .or. cReg == 'S2100'
							//FGTS
						    cXml += '<FGTS>'
						    cXml += '<opcFGTS>' 	  + nOptante					+ '</opcFGTS>'
						    cXml += '<dtOpcFGTS>'  + IIF(lGravaOpc, dTOS(dOpcao), "")	+ '</dtOpcFGTS>'
						    cXml += '</FGTS>'
					   EndIf
						if cReg == 'S2200' .or. cReg == 'S2100'     
							//TRABALHADOR TEMPORมRIO
						If (cAliasSRA)->RA_TPCONTR == '2' .AND. (cAliasSRA)->RA_CATEFD == '106'
							aAreaRBW := RBW->(GetArea())
							dbSelectArea("RBW")
							RBW->(dbSetOrder(1))
							if RBW->(dbSeek((cAliasSRA)->RA_FILIAL+(cAliasSRA)->RA_MAT))
							    cXml += '					<trabTemporario>'
																		
							    cXml += '						<hipLeg>' + RBW->RBW_MOTIVO				+ '</hipLeg>'
							    cXml += '						<justContr>' + RBW->RBW_JUST			+ '</justContr>'
							    cXml += '						<tpInclContr>' + RBW->RBW_TPCONT		+ '</tpInclContr>'
							    cXml += '						<ideTomadorServ>'
							    cXml += '							<tpInsc>' + RBW->RBW_TPINSC	+ '</tpInsc>'
							    cXml += '							<nrInsc>' + RBW->RBW_INSC	+ '</nrInsc>'
							    cXml += '						</ideTomadorServ>'
							    If RBW->RBW_MOTIVO == "1"
								    cXml += '						<ideTrabSubstituido>'
								    cXml += '							<cpfTrabSubst>' 	+ RBW->RBW_CPF	+ '</cpfTrabSubst>'
																				   
								    cXml += '						</ideTrabSubstituido>'						    
								Endif
							    cXml += '					</trabTemporario>'
						    EndIf
						    RestArea(aAreaRBW)	
						Endif
							
							//APRENDIZ
							If M->RA_CATEFD == '103'
		   
										cXml += '					<aprend>'
								    	cXml += '						<tpInsc>1</tpInsc>'
								    	nPosEstb 	:= aScan(aEstb, {|x| x[1] == ALLTRIM((cAliasSRA)->RA_FILIAL)})
								    	cXml += '						<nrInsc>'+aEstb[nPosEstb][1]+'</nrInsc>'
							    		cXml += '					</aprend>'
								
							Endif
							
						Endif					    	  	  
					    cXml += '</infoCeletista>'						 
				       cXml += '</infoRegimeTrab>'
				       
					//CONTRATO				     	
				     	cXml += '<infoContrato>'
				     	If lFilFuncao // tem filial no cad funcao
					     	cXml += '<codCargo>'  		+ SRJ->RJ_FILIAL+M->RA_CODFUNC + '</codCargo>' //No registro do cargo informamos a fun็ใo, conforme carga da tabela S-1030.
					    Else
					     	cXml += '<codCargo>'  		+ M->RA_CODFUNC + '</codCargo>' //No registro do cargo informamos a fun็ใo, conforme carga da tabela S-1030.
					    Endif
				     	cXml += '<codFuncao>'	+ ""						+ '</codFuncao>' //Nใo geramos o registro S-1040.
				     	cXml += '<codCateg>'  	+ M->RA_CATEFD	+ '</codCateg>'
				     	
					//REMUNERAวรO				     	
				     	cXml += '<remuneracao>'
				     	cSalario	:= transform(M->RA_SALARIO,"@E 999999999.99")
				     	cXml += '<vrSalFx>' 	+ cSalario	+ '</vrSalFx>'
				     	cXml += '<undSalFixo>'+ IIf(nPagoFixo>0,aPagoFixo[nPagoFixo,2],"")+ '</undSalFixo>'
				     	cXml += '<dscSalVar>'+ ""						+ '</dscSalVar>'
				     	cXml += '</remuneracao>'
				     	  
					//DURAวรO				     	
				     	cXml += '<duracao>'
				     	cXml += '<tpContr>' 	+ M->RA_TPCONTR	+ '</tpContr>'
				     	cXml += '<dtTerm>'	+ DtoS(M->RA_DTFIMCT)	+ '</dtTerm>'
				     	cXml += '</duracao>'
				     	
					//LOCAL DE TRABALHO				     	
				     	cXml += '<localTrabalho>'
					    cXml += '<localTrabGeral>'
				     	cXml += '<tpInsc>' 	+ cTpInscr					+ '</tpInsc>'
				     	cXml += '<nrInsc>'	+ cInscr					+ '</nrInsc>'
				     	cXml += '<dscComp>'	+ ""						+ '</dscComp>'
				     	cXml += '</localTrabGeral>'
				     	cXml += '</localTrabalho>'
				     	  		
					//HORมRIO CONTRATUAL				     	
				     	If M->RA_TPJORNA == "1" 
					     	cXml += '<horContratual>'
							cXml += '<qtdHrsSem>'+ Str(Int(M->RA_HRSEMAN)) + '</qtdHrsSem>'
					     	cXml += '<tpJornada>'+ cTpJorn					+ '</tpJornada>'
					     	cXml += '<dscTpJorn>'+ cDscJorn					+ '</dscTpJorn>'
					     	For nI := 1 to Len(aTurno)
						    	cXml += '<horario>'
				 			 	cDia := AllTrim(Str(Val(aTurno[nI,2])-1))
					     		cXml += '<dia>' 			+ cDia + '</dia>'
					     		cXml += '<codHorContrat>'+ aTurno[nI,1] + '</codHorContrat>'
					     		cXml += '</horario>'
					     	Next NI
					     	If M->RA_HOPARC == "1" 
					     		cXml += '<tmpParc>S</tmpParc>'
							else
					     		cXml += '<tmpParc>N</tmpParc>'
							endif
					     	cXml += '</horContratual>'
				     	Endif
				     	
					//ALVARA JUDICIAL				     	
				     	If !EMPTY(M->RA_NJUD14)
					     	cXml += '				<alvaraJudicial>'
					     	cXml += '					<nrProcJud>'+ M->RA_NJUD14	+ '</nrProcJud>'
					     	cXml += '				</alvaraJudicial>'
				     	Endif				     			     	  
			 	     	cXml += '			</infoContrato>'
	
				     	if cReg == 'S2200' .or. cReg == 'S2100'
		 				//SUCESSAO DE VINCULOS	
							If Len(aVinculoT) > 0 .And. aVinculot[1,1] != "1"     	
					     		cXml += '<sucessaoVinc>'
								cXml += '<cnpjEmpregAnt>'+ aVinculoT[1,4]	+ '</cnpjEmpregAnt>'
								cXml += '<matricAnt>'+ aVinculoT[1,5]	+ '</matricAnt>'
								cXml += '<dtIniVinculo>'	+ dtos(aVinculoT[1,6])	+ '</dtIniVinculo>'
								cObsVinc := fSubst(aVinculoT[1,7])
								cXml += '<observacao>'+ cObsVinc+ '</observacao>'				     	
					     		cXml += '</sucessaoVinc>'
				    	 	Endif
				    	Endif
					//ASO  
				     	If Len(aASO) > 0
					     	cXml += '<infoASO>'
					     	cXml += '<dtAsoAdm>'+ aAso[1,1]	+ '</dtAsoAdm>'
					     	cXml += '<nrCRM>'	+ aAso[1,3]+ '</nrCRM>'
					     	cXml += '<ufCRM>'	+ aAso[1,2] + '</ufCRM>'
					     	cXml += '</infoASO>'
					    Endif
				
					   	if cReg == 'S2205'  
							cXml += '</dadosTrabalhador>'
							cXml += '</alteracao>' 
							cXml += '</evtAltCadastral>' 
						elseif cReg == 'S2200' 
							cXml += '</vinculo>' 
							cXml += '</evtAdmissao>'
						elseif cReg == 'S2100' 
							cXml += '</vinculo>' 
							cXml += '</evtCadInicial>'
						Endif
	 		endif						
	 		cXml += '</eSocial>'
	 	Else
	 		lGravou := .F.
	 		MsgAlert(OemToAnsi("Categoria nใo pode ser branca"), OemToAnsi(STR0001) ) 			//  "Atencao"
	 	EndIf
//Fim do XML 
		
		//GrvTxtArq(alltrim(cXml)) // teste taf
					
		//Enviar como parametro a filial do Protheus na posi็ใo 1 e o XML na posi็ใo 2			 							 	
		aErros := TafPrepInt( cEmpAnt, cFilEnv, encodeUTF8(cXml), , "1", cReg)
		If Len( aErros ) > 0
			MsgAlert(OemToAnsi(STR0035) + SRA->RA_MAT + OemToAnsi(STR0036) + aErros[1], OemToAnsi(STR0001) ) 			//  "Atencao"
			lGravou := .F.
   	EndIf			 			
	EndIf
                                                                       
End Transaction

RestArea(aArea)
Return lGravou

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณfInt2300 บAutor  ณMarcos Coutinho Araujo บ Data ณ  09/05/17 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณ Registro Admissao Trab sem Vinculo                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGPEM026-                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function fInt2300(cAliasSRA, lAltCad, nOpca,cReg,cTFilial,aDadosXml)
Local aArea		 	:= GetArea()
Local aAreaRBW		:= RBW->(GetArea())
Local aAreaSR6 
Local cFilEnv    	:= ""
Local aErros 		:= {}
Local cEstCivi		:= "%'S','C','Q','D','V','M'%"
Local aEstCivi		:= {{'S','1'},{'C','2'},{'Q','3'},{'D','4'},{'V','5'},{'M','2'}}
Local nPosEC 		:= 0
Local aRacaCor		:= {{'2','1'},{'4','2'},{'8','3'},{'6','4'},{'1','5'},{'9','6'}}
Local nRacaCor 		:= 0 
Local aInstrucao	:= {{'10','01'},{'20','02'},{'25','03'},{'30','04'},{'35','05'},{'40','06'},{'45','07'},;
						{'50','08'},{'55','09'},{'65','11'},{'75','12'},{'85','10'},{'95','12'}}
Local nPosInstr		:= 0
Local aTpRegTrab	:= {{'30','3'}}
Local nTpRegTrab	:= 0
Local aPagoFixo		:= {{'H','1'},{'D','2'},{'S','3'},{'M','5'},{'T','6'},{'N','7'}}
Local nPagoFixo		:= 0
Local aCatCNH		:= {{'1','A'},{'2','B'},{'3','C'},{'4','D'},{'5','E'},{'6','AB'},{'7','AC'},{'8','AD'},{'9','AE'}}
Local nPosCCNH		:= 0
Local aCargo		:= {}
Local nPosSQ3CC		:= 0
Local nPosSQ3sCC	:= 0
Local aDependent	:= {}
Local aVinculoT		:= {}
Local aEstagio		:= {}
Local aInstit		:= {}
Local aCoord		:= {}
Local aAgente		:= {}
Local aAso			:= {}
Local nI			:= 0
Local aSind			:= {}
Local aCC			:= {}
Local nPosLot		:= 0
Local nPosSind		:= 0
Local nTotVinc		:= 0
Local lDataDBF		:= .F.
Local dOpcao
Local dAdmissao
Local lGravaOpc		:= .T.
Local nPosEstb		:= 0
Local aEstb			:= {}
Local aRet			:= {}
Local aFilInTaf 	:= {}
Local aArrayFil 	:= {}
Local lMemo			:= .F.
Local aTurno		:= {}
Local nPosTurno		:= 0
Local cTpInscr		:= ""
Local cInscr		:= ""
Local cNomTrab		:= ""
Local cNomAux		:= ""
Local cXml			:= ""
Local cObsDef		:= ""
Local cObsVinc		:= ""
Local cFonePrinc	:= ""
Local cFoneAltern	:= ""
Local cMotSubs		:= ""
Local cCPFSubs		:= ""
Local cMatrSubs		:= ""
Local cCCSubs		:= ""
Local cDscJorn		:= ""
Local cTpJorn		:= ""
Local lFilFuncao 	:= .T. 
Local CodUnico		:= ""
Local dDataRefP 	:= ""
Local cDia 			:= ""
Local cSalario		:= ""
Local cIntegra		:= ""
Local aAreaRFS		:= RFS->(GetArea()) 
Local aAreaRA0		:= RA0->(GetArea())
Local aAreaCUU		:= CUU->(GetArea()) 
Local aAreaQuery := ""
Local cCatEFD		:= ""
Local lGravou 			:= .T.


Default lAltCad  := .F.
Default nOpca    := 0
Default cReg     := "S2300"
Default cTFilial := ""
Default aDadosXml:= {}

fGp23Cons(@aFilInTaf, @aArrayFil)
cFilEnv         := aFilInTaf[1,2]

dDataRefP := Date()

aRet:= TafExisEsc(cReg)
If aRet[2] <> '2.2'
 	If !IsInCallStack("FEFD1200")
 		Aviso(OemToAnsi(STR0001), OemToAnsi(STR0037), {OemToAnsi(STR0038)}) //"Atencao"##"A versใo do TAF estแ desatualizada, nใo serแ possivel efetuar o envio dos eventos."##"Ok"
	EndIf
	Return()
EndIf

lFilFuncao	:= fGM23Func()
aSind	:= fGM23Sind() 
aCC		:= fGM23CTT()	
aEstb	:= fGM23SM0() 
						
lMemo		:= .F.
			
Begin Transaction

	//Atribui os registro do Funcionario/Autonomo a variavel de memoria
	If(FunName() == "GPEA020")   .or.  IsInCallStack("FEFD1200") 
		RegToMemory("SRA")	
	EndIf

	//CATEGORIA DO FUNCIONARIO
	cCatEFD := M->RA_CATEFD

	//TRABALHADOR
	cNomAux  := IIF(!EMPTY(ALLTRIM(M->RA_NOMECMP)),SUBSTR(M->RA_NOMECMP,1,60),ALLTRIM(M->RA_NOME) )
	cNomTrab := FSubst(cNomAux)
	nPosEC	  := aScan(aEstCivi,{|x| Alltrim(x[1]) == M->RA_ESTCIVI})
	nPosInstr := aScan(aInstrucao,{|x| Alltrim(x[1]) == M->RA_GRINRAI})
	nPosRacaCor	  := aScan(aRacaCor,{|x| Alltrim(x[1]) == M->RA_RACACOR})
	
	//NASCIMENTO
	cPais	  := fM23Pais(ALLTRIM(M->RA_CPAISOR))
	
	//DOCUMENTOS
	nPosCCNH  := aScan(aCatCNH,{|x| Alltrim(x[1]) == M->RA_CATCNH})
	
	//INFO DEFICIสNCIA
	#IFNDEF TOP 
		If ALLTRIM(M->RA_OBSDEFI) <> ""
			lMemo 	:= .T. 
			cObsDef	:= M->RA_OBSDEFI
		EndIf
	#ENDIF
		
	//DEPENDENTES
	aDependent:= {}
	If(FunName() == "GPEA020")
		aDependent := aDadosXml
	Else
		aDependent:= fGM23Dep(SRA->RA_FILIAL, M->RA_MAT)
	EndIf
	
	//CONTATO
	If !Empty(M->RA_DDDFONE)
		cFonePrinc := ALLTRIM(M->RA_DDDFONE) + SUBSTR(M->RA_TELEFON,1,11) 													
	Else
		cFonePrinc := SUBSTR(M->RA_TELEFON,1,13)
	EndIf
	cFonePrinc := "0"+AllTrim(StrTran(StrTran(cFonePrinc, "-",""), ".",""))
	
	If !Empty(M->RA_DDDCELU)
		cFoneAltern := ALLTRIM(M->RA_DDDCELU) + SUBSTR(M->RA_NUMCELU,1,11) 													
	Else
		cFoneAltern := SUBSTR(M->RA_NUMCELU,1,13)
	EndIf	
	cFoneAltern := "0"+ AllTrim(StrTran(StrTran(cFoneAltern, "-",""), ".",""))			

		
	//VINCULO
	dAdmissao   := M->RA_ADMISSA
	nTpRegTrab	:= aScan(aTpRegTrab,{|x| Alltrim(x[1]) == M->RA_VIEMRAI})
	aVinculoT 	:= fGM23Vinc((cAliasSra)->RA_FILIAL, M->RA_MAT)
	fGM23Estag((cAliasSra)->RA_FILIAL,(cAliasSra)->RA_MAT, dDataRefP, @aEstagio, @aInstit, @aAgente, @aCoord )
	nTotVinc 	:= LEN(aVinculoT)	
	
	//FGTS
	If !empty(M->RA_OPCAO)
		lGravaOpc := .T.
		dOpcao := M->RA_OPCAO
		
		If dAdmissao >= STOD('04/10/1988') .AND. (dAdmissao <> dOpcao)
			dOpcao := dAdmissao
			lGravaOpc := .T.
		EndIf
											
		If M->RA_CATEFD == '105' .AND. dOpcao < STOD('22/01/1998')
			lGravaOpc := .F.
		EndIf
		
		If M->RA_CATEFD == '104' .AND. dOpcao < STOD('01/03/2000')
			lGravaOpc := .F.
		EndIf
		
		If M->RA_CATEFD == '103' .AND. dOpcao < STOD('20/12/2000')
			lGravaOpc := .F.
		EndIf
		
		If dOpcao < STOD('01/01/1967')
			lGravaOpc := .F.
		EndIf
											
		//Optante pelo FGTS
		If 	dOpcao >= STOD('04/10/1988')
			nOptante:= '1'
		Else
			nOptante := IIf(M->RA_ALTOPC=='S','1','2')
		EndIf
	EndIf				
		
	
	//REMUNERACAO
	nPagoFixo := aScan(aPagoFixo,{|x| Alltrim(x[1]) == M->RA_TIPOPGT})
		
	//LOCAL DE TRABALHO - conforme leiaute sempre levar do estabalecimento que esta vinculado
	//por isso retirado o controle por cento vamos sempre gerar pela Filial			
	cTpInscr	:= ""
	cInscr		:= ""
			
	If EMPTY(cTpInscr) .OR. EMPTY(cInscr)
		if empty(cTFilial) 
			nPosEstb 	:= aScan(aEstb, {|x| x[1] == ALLTRIM((cAliasSRA)->RA_FILIAL)})
		else
			nPosEstb 	:= aScan(aEstb, {|x| x[1] == ALLTRIM(cTFilial)})
		Endif
		If nPosEstb > 0
			cTpInscr	:= aEstb[nPosEstb,3]
			cInscr		:= aEstb[nPosEstb,2]
		EndIf
	EndIf				
		
	//TIPO DE JORNADA - HORมRIO CONTRATUAL
	aTurno	:= fGM23Tur("SRA")
	fGrvHorTAF("SRA",cFilEnv)
	
	//Procura Turno
	cTpJorn := ""
	cDscJorn := ""
	aAreaSR6		:= GetArea()
	dbSelectArea("SR6")
	SR6->(dbGoTop()) //Posiciona no inicio da tabela de regras
	IF empty(SR6->R6_FILIAL)
		cChaveSR6 := xFilial("SR6")+ M->RA_TNOTRAB
	Else
		cChaveSR6 := SR6->R6_FILIAL+ M->RA_TNOTRAB
	Endif
	if dbseek(cChaveSR6) // so gera se o turno for encontrado
		if val(SR6->R6_TPJORN) >1
			cTpJorn := "9"
		else
			cTpJorn := IIF(SR6->R6_TPJORN == "00", "1", "2")
		endif
		if SR6->R6_TPJORN == "02"
			cDscJorn := "ESCALA 12 X 36"
		endif 
	Endif	
	RestArea(aAreaSR6)
	
	
								
	//HORARIO CONTRATUAL
	nPosTurno := 0
	If M->RA_TPJORNA == "1" .AND. Len(aTurno) > 0 .AND. ;
		(!(EMPTY(M->RA_TNOTRAB)) .AND.  !(EMPTY(M->RA_REGRA)))
		
		nPosTurno := 1
	EndIf
		
		
//Inํcio da Gera็ใo do XML
	If !(EMPTY(cFilEnv))

	 	//Gera็ใo do registro S-2300	
	 	If(cCatEFD $ '201*202*305*308*401*410*701*711*712*721*722*723*731*734*738*741*751*761*771*781*901*902*903') 
			cXml += '<eSocial>'
			cXml += '	<evtTSVInicio>'

			//------------------------
			//| Dados do Trabalhador
			//------------------------
			cXml += '		<trabalhador>'
			cXml += '			<cpfTrab>' + Alltrim( M->RA_CIC ) + '</cpfTrab>'
			cXml += '			<nisTrab>' + ALLTRIM(M->RA_PIS)	+ '</nisTrab>'
			cXml += '			<nmTrab>' + AllTrim(cNomTrab) + '</nmTrab>'
			cXml += '			<sexo>' + AllTrim( M->RA_SEXO ) + '</sexo>'
			cXml += '			<racaCor>' + IIf( nPosRacaCor > 0, aRacaCor[nPosRacaCor,2], "") + '</racaCor>'
			cXml += '			<estCiv>' + IIf(nPosEC > 0, aEstCivi[nPosEC,2], "") + '</estCiv>'
			cXml += '			<grauInstr>' + IIf( nPosInstr > 0, aInstrucao[nPosInstr,2], "") + '</grauInstr>'
			cXml += '			<nmSoc>'	+ ALLTRIM(M->RA_NSOCIAL) + '</nmSoc>'
			
			//----------------------------
			//| Nascimento do Trabalhador
			//----------------------------
			cXml += '			<nascimento>'
			cXml += '				<dtNascto>' + DtoS( M->RA_NASC ) + '</dtNascto>'
				If M->RA_CPAISOR=="01058" .AND. M->RA_NATURAL != "EX"
					cXml += '				<codMunic>' + ALLTRIM(M->RA_CODMUNN)+ '</codMunic>'
					cXml += '				<uf>'	+ M->RA_NATURAL + '</uf>'
				Endif
			cXml += '				<paisNascto>' + fM23Pais( AllTrim( M->RA_CPAISOR ) ) + '</paisNascto>'
			cXml += '				<paisNac>' + fM23Pais( AllTrim( M->RA_NACIONC ) ) + '</paisNac>'
			cXml += '				<nmMae>'	+ M->RA_MAE			+ '</nmMae>' 
			cXml += '				<nmPai>'	+ M->RA_PAI			+ '</nmPai>'
			cXml += '			</nascimento>'
			
			//----------------------------
			//| Documentos do Trabalhador
			//----------------------------
			cXml += '			<documentos>'
			
			//CTPS
			cXml += '				<CTPS>'
			cXml += '					<nrCtps>' + AllTrim( M->RA_NUMCP ) + '</nrCtps>'
			cXml += '					<serieCtps>' + AllTrim( M->RA_SERCP ) + '</serieCtps>'
			cXml += '					<ufCtps>' + AllTrim( M->RA_UFCP ) + '</ufCtps>'
			cXml += '				</CTPS>'
			
			//RIC
			cXml += '				<RIC>'
			cXml += '					<nrRic>' + M->RA_NUMRIC + '</nrRic>'
			cXml += '					<orgaoEmissor>' + M->RA_EMISRIC + '</orgaoEmissor>'
			cXml += '					<dtExped>' + DtoS(M->RA_DEXPRIC) + '</dtExped>'
			cXml += '				</RIC>'
						
			//RG
			cXml += '				<RG>'
	     	cXml += '					<nrRg>'  	  + Substr(ALLTRIM(M->RA_RG),1,14) + '</nrRg>'
	     	cXml += '					<orgaoEmissor>'+ M->RA_RGEXP		+ '</orgaoEmissor>'
	     	cXml += '					<dtExped>'	  + DtoS(M->RA_DTRGEXP)+ '</dtExped>'
			cXml += '				</RG>'
			
			//RNE
			cXml += '				<RNE>'
		   cXml += '					<nrRne>' + M->RA_RNE	+ '</nrRne>'
		   cXml += '					<orgaoEmissor>' + M->RA_RNEORG + '</orgaoEmissor>'
		   cXml += '					<dtExped>' + DtoS(M->RA_RNEDEXP) + '</dtExped>'
			cXml += '				</RNE>'
			
			//OC

			cXml += '				<OC>'
	     	cXml += '					<nrOc>' + M->RA_CODIGO + '</nrOc>' 			 				 			 		
			cXml += '					<orgaoEmissor>' + M->RA_OCEMIS + '</orgaoEmissor>'
			cXml += '					<dtExped>' + DtoS(M->RA_OCDTEXP) + '</dtExped>'
			cXml += '					<dtValid>' + DtoS(M->RA_OCDTVAL) + '</dtValid>'		 					 		
			cXml += '				</OC>'
			
			//CNH
			cXml += '				<CNH>'
			cXml += '					<nrRegCnh>' + AllTrim( M->RA_HABILIT ) + '</nrRegCnh>'
			cXml += '					<dtExped>' + DtoS(M->RA_DTEMCNH)	+ '</dtExped>'
			cXml += '					<ufCnh>' + AllTrim( M->RA_UFCNH ) + '</ufCnh>'
			cXml += '					<dtValid>' + DtoS(M->RA_DTVCCNH) + '</dtValid>'
			cXml += '					<dtPriHab>'	+ "" + '</dtPriHab>'
			cXml += '					<categoriaCnh>' + IIf( nPosCCNH > 0 , aCatCNH[nPosCCNH,2] , "") + '</categoriaCnh>'
			cXml += '				</CNH>'
			cXml += '			</documentos>'
			
			//---------------------------
			//| Endereco do Trabalhador
			//---------------------------
			cXml += '			<endereco>'
			If Empty( M->RA_RESEXT ) .OR. M->RA_RESEXT == '2'
				//Nacional
				cXml += '				<brasil>'
				cXml += '					<tpLograd>' + AllTrim( M->RA_LOGRTP ) + '</tpLograd>'
				cXml += '					<dscLograd>' + AllTrim( M->RA_LOGRDSC ) + '</dscLograd>'
				cXml += '					<nrLograd>' + Iif( !Empty( M->RA_LOGRNUM ), M->RA_LOGRNUM, "S/N") + '</nrLograd>'
				cXml += '					<complemento>'	+ M->RA_COMPLEM + '</complemento>'										 					 								 								 								 						 									 						 								 			 			 			 												
				cXml += '					<bairro>' + M->RA_BAIRRO + '</bairro>'
				cXml += '					<cep>' + M->RA_CEP + '</cep>'
				cXml += '					<codMunic>' + AllTrim( M->RA_CODMUN ) + '</codMunic>'
				cXml += '					<uf>' + M->RA_ESTADO + '</uf>'
				cXml += '				</brasil>'
			Else
				//Internacional
				cXml += '				<exterior>'
				cXml += '					<paisResid>' + fM23Pais(ALLTRIM(M->RA_PAISEXT)) + '</paisResid>'
				cXml += '					<dscLograd>' + AllTrim( M->RA_LOGRDSC ) + '</dscLograd>'
				cXml += '					<nrLograd>' + Iif( !Empty( M->RA_LOGRNUM ), M->RA_LOGRNUM, "S/N" ) + '</nrLograd>'
				cXml += '					<complemento>'	+ M->RA_COMPLEM + '</complemento>'
				cXml += '					<bairro>' + M->RA_BAIRRO + '</bairro>'
				cXml += '					<nmCid>' + AllTrim( M->RA_MUNICIP ) + '</nmCid>'
				cXml += '					<codPostal>' + M->RA_CPOSTAL + '</codPostal>'
				cXml += '				</exterior>'
			EndIf
			cXml += '			</endereco>'
			
			//----------------------------
			//| Estrangeiro (Trabalhador)
			//----------------------------
			If( M->RA_CPAISOR <> "01058" .AND. !Empty( M->RA_CPAISOR ) )
				cXml += '			<trabEstrangeiro>'
				cXml += '				<dtChegada>' + DtoS(M->RA_DATCHEG) + '</dtChegada>'
				
				If Val(M->RA_CLASEST) == 0
					cXml += '<classTrabEstrang> </classTrabEstrang>'
				Else						 
					cXml += '<classTrabEstrang>'+Alltrim(Str(Val(M->RA_CLASEST))) + '</classTrabEstrang>'
				Endif
				
				If( !Empty( M->RA_CASADBR ) )
					cXml += '				<casadoBr>' + Iif( M->RA_CASADBR == "1" , "S", "N") + '</casadoBr>'
				EndIf
				
				If( !Empty( M->RA_FILHOBR ) )
					cXml += '				<filhosBr>' + Iif( M->RA_FILHOBR == "1" , "S", "N") + '</filhosBr>'
				EndIf
				cXml += '			</trabEstrangeiro>'
			EndIf
			//----------------------------
			//| Deficiencia Trabalhador
			//----------------------------
			If lMemo .OR. M->RA_PORTDEF <> "******" 
				cXml += '			<infoDeficiencia>'
		     	cXml += '				<defFisica>'		+ IIf (AT("1",M->RA_PORTDEF) > 0 , "S" , "N") + '</defFisica>'
		     	cXml += '				<defVisual>'		+ IIf (AT("3",M->RA_PORTDEF) > 0 , "S" , "N") + '</defVisual>'
		     	cXml += '				<defAuditiva>'		+ IIf (AT("2",M->RA_PORTDEF) > 0 , "S" , "N") + '</defAuditiva>'
		     	cXml += '				<defMental>'		+ IIf (AT("4",M->RA_PORTDEF) > 0 , "S" , "N") + '</defMental>'
		     	cXml += '				<defIntelectual>'	+ IIf (AT("5",M->RA_PORTDEF) > 0 , "S" , "N") + '</defIntelectual>'
		     	cXml += '				<reabReadap>'		+ IIf (AT("6",M->RA_PORTDEF) > 0 , "S" , "N") + '</reabReadap>'
		     	cXml += '				<observacao>'		+ cObsDef											 	 + '</observacao>'
				cXml += '			</infoDeficiencia>'
			Endif

			//----------------------------
			//| Dependentes Trabalhador
			//----------------------------
			If Len(aDependent) > 0
				For nI:= 1 To Len(aDependent)
					cXml += '			<dependente>'
					if val(aDependent[nI,1]) < 03 
						cXml += '				<tpDep>'+aDependent[nI,1]+'</tpDep>'
					elseif val(aDependent[nI,1])>=03 .and. val(aDependent[nI,1]) <=05
						cXml += '				<tpDep>03</tpDep>'
					elseif val(aDependent[nI,1])>=06 .and. val(aDependent[nI,1]) <=08							     	
						cXml += '				<tpDep>04</tpDep>'
					elseif val(aDependent[nI,1])==09
						cXml += '				<tpDep>05</tpDep>'
					elseif val(aDependent[nI,1])==10
						cXml += '				<tpDep>06</tpDep>'
					elseif val(aDependent[nI,1])==11
						cXml += '				<tpDep>07</tpDep>'
					elseif val(aDependent[nI,1])==12
						cXml += '				<tpDep>99</tpDep>'
			     	Endif
					cXml += '				<nmDep>' + aDependent[nI,2] + '</nmDep>'
					cXml += '				<dtNascto>' + DtoS( aDependent[nI,3]) + '</dtNascto>'
					cXml += '				<cpfDep>' + aDependent[nI,4] + '</cpfDep>'
					cXml += '				<depIRRF>' + aDependent[nI,5] + '</depIRRF>'
					cXml += '				<depSF>' + aDependent[nI,6] + '</depSF>'
					cXml += '				<depPlan>' + aDependent[nI,7] + '</depPlan>'
			     	if val(aDependent[nI,1])==5 .or. val(aDependent[nI,1])==8 .or. val(aDependent[nI,1])== 11
				     	cXml += '				<incTrab>S</incTrab>'
				    else
				     	cXml += '				<incTrab>N</incTrab>'
					Endif
					cXml += '			</dependente>'
				Next nI				     	 
			Endif
			//----------------------------
			//| Contatos trabalhador
			//----------------------------
			cXml += '			<contato>'
			cXml += '				<fonePrinc>' + AllTrim( cFonePrinc ) + '</fonePrinc>'
			cXml += '				<foneAlternat>' + Alltrim( cFoneAltern ) + '</foneAlternat>'
			cXml += '				<emailPrinc>' + AllTrim( M->RA_EMAIL ) + '</emailPrinc>'
			cXml += '				<emailAlternat>' + AllTrim( M->RA_EMAIL2 ) + '</emailAlternat>'
			cXml += '			</contato>'
			cXml += '		</trabalhador>'
			
			//----------------------------
			//| Dados TSV Inicio
			//----------------------------
			cXml += '		<infoTSVInicio>'
			cXml += '			<codCateg>' + M->RA_CATEFD + '</codCateg>'
			cXml += '			<dtInicio>' + DtoS( M->RA_ADMISSA ) + '</dtInicio>'
			
			If !( M->RA_CATEFD $ '901|771|305|722|721' )
				cXml += '			<natAtividade>'+IIf(M->RA_VIEMRAI $ ('20|25|70|75'),'2','1') + '</natAtividade>'
			EndIf
			cXml += '			<infoComplementares>'
			
			//Cargo e Funcao
			cXml += '				<cargoFuncao>'
	
			If lFilFuncao // tem filial no cad funcao
				cXml += '					<codCargo>' + SRJ->RJ_FILIAL+M->RA_CODFUNC + '</codCargo>' //No registro do cargo informamos a fun็ใo, conforme carga da tabela S-1030.
			Else
				cXml += '					<codCargo>' + M->RA_CODFUNC + '</codCargo>' //No registro do cargo informamos a fun็ใo, conforme carga da tabela S-1030.
			Endif
			
			//cXml += '					<codFuncao>' + AllTrim( M->RA_CODFUNC ) + '</codFuncao>'
			cXml += '				</cargoFuncao>'
			
			//Remuneracao
			cSalario	:= transform(M->RA_SALARIO,"@E 999999999.99")
			cXml += '				<remuneracao>'
			cXml += '					<vrSalFx>' + cSalario + '</vrSalFx>'
			cXml += '					<undSalFixo>' + IIf(nPagoFixo > 0, aPagoFixo[nPagoFixo,2], "") + '</undSalFixo>'
			cXml += '					<dscSalVar>'+ "" + '</dscSalVar>'
			cXml += '				</remuneracao>'
			
			//FGTS
			cXml += '				<fgts>'
			cXml += '					<opcFGTS>' + nOptante + '</opcFGTS>'
			cXml += '					<dtOpcFGTS>' + IIF(lGravaOpc, dTOS(dOpcao), "") + '</dtOpcFGTS>'
			cXml += '				</fgts>'
			
/*			//Infos Sindicais - Nใo realizaremos a tratativa do Dirigente sindical
			If( M->RA_CATEFD <> '401' .AND. ( LEN(aVinculoT) > 0 ) )
				cXml += '				<infoDirigenteSindical>'
				cXml += '					<categOrig>' + AllTrim( aVinculoT[1,12] ) + '</categOrig>'
				cXml += '				</infoDirigenteSindical>'
			EndIf
*/
			//Infos Trabalho Cedido
			If( M->RA_CATEFD $ '101*301*302*306' .AND. LEN(aVinculoT) > 0 )
				//aVinculoT baseado na tabela RFZ
				//|(1)RFZ_TPADM |(2)RFZ_INDADM|(3)RFZ_INDPEM|(4)RFZ_CNPJAN |(5)RFZ_MATANT |(6)RFZ_DTADAN
				//|(7)RFZ_OBSVAN|(8)RFZ_CNPJCE|(9)RFZ_MATCED|(10)RFZ_DTADCE|(11)RFZ_INFONU|(12)RFZ_CATODS
				cXml += '				<infoTrabCedido>'
				cXml += '					<categOrig>' + AllTrim( aVinculoT[1,12])          + '</categOrig>'
				cXml += '					<cnpjCednt>' + AllTrim( aVinculoT[1,4] )          + '</cnpjCednt>'
				cXml += '					<matricCed>' + AllTrim( aVinculoT[1,5] )          + '</matricCed>'
				cXml += '					<dtAdmCed>' +  AllTrim( aVinculoT[1,6] )          + '</dtAdmCed>'
				cXml += '					<tpRegTrab>' + AllTrim( aVinculoT[1,1] )          + '</tpRegTrab>'
				cXml += '					<tpRegPrev>' + AllTrim( M->RA_TPPREVI ) + '</tpRegPrev>'
				cXml += '					<infOnus>' +   AllTrim( aVinculoT[1,11] )         + '</infOnus>'
				cXml += '				</infoTrabCedido>'
			EndIf
			
			//Info Estagio //Se Tiver estagio, institui็ใo ้ obrigat๓rio
			If( M->RA_CATEFD $ '901' .AND. ( LEN(aEstagio) > 0 .AND. LEN(aInstit) > 0 ) )
				cXml += '				<infoEstagiario>'
				cXml += '					<natEstagio>' + AllTrim( aEstagio[1,1] ) + '</natEstagio>'
				cXml += '					<nivEstagio>' + AllTrim( aEstagio[1,2] ) + '</nivEstagio>'
				cXml += '					<areaAtuacao>'+ AllTrim( aEstagio[1,3] ) +'</areaAtuacao>'
				cXml += '					<nrApol>'     + AllTrim( aEstagio[1,4] ) +'</nrApol>'
				cXml += '					<vlrBolsa>'   + "" +'</vlrBolsa>'
				cXml += '					<dtPrevTerm>' + DtoS( aEstagio[1,5] ) + '</dtPrevTerm>'
				
				cXml += '					<instEnsino>'
				cXml += '						<cnpjInstEnsino>' + AllTrim( aInstit[1,1] ) + '</cnpjInstEnsino>'
				cXml += '						<nmRazao>' +        AllTrim( aInstit[1,2] ) + '</nmRazao>'
				cXml += '						<dscLograd>'+       AllTrim( aInstit[1,3] )+'</dscLograd>'
				cXml += '						<nrLograd>'+        "" +'</nrLograd>'
				cXml += '						<bairro>'+          AllTrim( aInstit[1,4] )+'</bairro>'
				cXml += '						<cep>'+             AllTrim( aInstit[1,5] )+'</cep>'
				cXml += '						<codMunic>'+        AllTrim( aInstit[1,6] )+'</codMunic>'
				cXml += '						<uf>'+              AllTrim( aInstit[1,7] )+'</uf>'
				cXml += '					</instEnsino>'
				
//Verificar a situacao da Unidade Federativa
				/*
				If ( Len(aAgente) > 0 )
					cXml += '					<ageIntegracao>'
					cXml += '						<cnpjAgntInteg>'+   AllTrim( aAgente[1,1] ) +'</cnpjAgntInteg>'
					cXml += '						<nmRazao>'+ 		AllTrim( aAgente[1,2] ) +'</nmRazao>'
					cXml += '						<dscLograd>'+ 		AllTrim( aAgente[1,3] ) +'</dscLograd>'
					cXml += '						<nrLograd>'+ 		AllTrim( aAgente[1,4] ) +'</nrLograd>'
					cXml += '						<bairro>'+ 			AllTrim( aAgente[1,5] ) +'</bairro>'
					cXml += '						<cep>'+ 			AllTrim( aAgente[1,6] ) +'</cep>'
					cXml += '						<codMunic>'+ 		AllTrim( aAgente[1,7] ) +'</codMunic>'
					cXml += '						<uf>'+ 				AllTrim( aAgente[1,8] ) +'</uf>'
					cXml += '					</ageIntegracao>'
				EndIf*/
				If ( Len(aCoord) > 0 )

					cXml += '					<supervisorEstagio>'
					cXml += '						<cpfSupervisor>' + AllTrim( aCoord[1,1] ) + '</cpfSupervisor>'
					cXml += '						<nmSuperv>' +      AllTrim( aCoord[1,2] ) + '</nmSuperv>'
					cXml += '					</supervisorEstagio>'
				EndIf
				cXml += '				</infoEstagiario>'
			EndIf
			cXml += '				</infoComplementares>'
			cXml += '			</infoTSVInicio>'
			cXml += '		</evtTSVInicio>'
			cXml += '</eSocial>'
	 	Else
	 		lGravou := .F.
	 		MsgAlert(OemToAnsi("Categoria nใo pode ser branca"), OemToAnsi(STR0001) ) 			//  "Atencao"
	 	EndIf
//Fim do XML 
			 
		//GrvTxtArq(alltrim(cXml)) // teste taf
					
		//Enviar como parametro a filial do Protheus na posi็ใo 1 e o XML na posi็ใo 2			 							 	
		aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", cReg)
		If Len( aErros ) > 0
			MsgAlert(OemToAnsi(STR0035) + SRA->RA_MAT + OemToAnsi(STR0036) + aErros[1], OemToAnsi(STR0001) ) 			//  "Atencao"
			lGravou := .F.
   	EndIf			 			
	EndIf
                                                                       
End Transaction

RestArea(aArea)
Return lGravou

/*/
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ FSubst        ณ Autor ณ Cristina Ogura   ณ Data ณ 17/09/98 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Funcao que substitui os caracteres especiais por espacos   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ FSubst()                                                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ GPEM610                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function FSubst(cTexto)

Local aAcentos:={}
Local aAcSubst:={}
Local cImpCar := Space(01)
Local cImpLin :=""
Local cAux 	  :=""
Local cAux1	  :=""   
Local nTamTxt := Len(cTexto)	
Local j
Local nPos
  
// Para alteracao/inclusao de caracteres, utilizar a fonte TERMINAL no IDE com o tamanho
// maximo possivel para visualizacao dos mesmos.
// Utilizar como referencia a tabela ASCII anexa a evidencia de teste (FNC 807/2009).

aAcentos :=	{;
			Chr(199),Chr(231),Chr(196),Chr(197),Chr(224),Chr(229),Chr(225),Chr(228),Chr(170),;
			Chr(201),Chr(234),Chr(233),Chr(237),Chr(244),Chr(246),Chr(242),Chr(243),Chr(186),;
			Chr(250),Chr(097),Chr(098),Chr(099),Chr(100),Chr(101),Chr(102),Chr(103),Chr(104),;
			Chr(105),Chr(106),Chr(107),Chr(108),Chr(109),Chr(110),Chr(111),Chr(112),Chr(113),;
			Chr(114),Chr(115),Chr(116),Chr(117),Chr(118),Chr(120),Chr(122),Chr(119),Chr(121),;
			Chr(065),Chr(066),Chr(067),Chr(068),Chr(069),Chr(070),Chr(071),Chr(072),Chr(073),;
			Chr(074),Chr(075),Chr(076),Chr(077),Chr(078),Chr(079),Chr(080),Chr(081),Chr(082),;
			Chr(083),Chr(084),Chr(085),Chr(086),Chr(088),Chr(090),Chr(087),Chr(089),Chr(048),;
			Chr(049),Chr(050),Chr(051),Chr(052),Chr(053),Chr(054),Chr(055),Chr(056),Chr(057),;
			Chr(038),Chr(195),Chr(212),Chr(211),Chr(205),Chr(193),Chr(192),Chr(218),Chr(220),;
			Chr(213),Chr(245),Chr(227),Chr(252);
			}
			
aAcSubst :=	{;
			"C","c","A","A","a","a","a","a","a",;
			"E","e","e","i","o","o","o","o","o",;
			"u","a","b","c","d","e","f","g","h",;
			"i","j","k","l","m","n","o","p","q",;
			"r","s","t","u","v","x","z","w","y",;
			"A","B","C","D","E","F","G","H","I",;
			"J","K","L","M","N","O","P","Q","R",;
			"S","T","U","V","X","Z","W","Y","0",;
			"1","2","3","4","5","6","7","8","9",;
			"E","A","O","O","I","A","A","U","U",;
			"O","o","a","u";
			}

For j:=1 TO Len(AllTrim(cTexto))
	cImpCar	:=SubStr(cTexto,j,1)
	//-- Nao pode sair com 2 espacos em branco.
	cAux	:=Space(01)  
    nPos 	:= 0
	nPos 	:= Ascan(aAcentos,cImpCar)
	If nPos > 0
		cAux := aAcSubst[nPos]
	Elseif (cAux1 == Space(1) .And. cAux == space(1)) .Or. Len(cAux1) == 0
		cAux :=	""
	EndIf		
    cAux1 	:= 	cAux
	cImpCar	:=	cAux
	cImpLin	:=	cImpLin+cImpCar

Next j

//--Volta o texto no tamanho original
cImpLin := Left(cImpLin+Space(nTamTxt),nTamTxt)

Return cImpLin

/*/
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ fGM26ASO      ณ Autor ณ Christiane Vieiraณ Data ณ 08/12/15 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Funcao que retorna dados do Atestado de Saude Ocupacional  ดฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ fGM26ASO(cFilial, cMatricula)                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ GPEM610                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function fGM26ASO(cFil, cMat, cNat)
Local cQuery := ""
Local aAso	 := {}

Default cNat := "1"

If !(cNat $ "1*2")
	Return aAso
EndIf

	cQuery := " SELECT TMY_DTEMIS, TMK_ENTCLA, TMK_NUMENT "
	cQuery += " FROM "+	RetSqlName("SRA") + " SRA"
	cQuery += " INNER JOIN " + RetSqlName("TM0") + " ON "
	cQuery += " TM0_FILIAL = RA_FILIAL AND "
	cQuery += " TM0_MAT = RA_MAT "
	cQuery += " INNER JOIN " + RetSqlName("TMY") + " ON "
	cQuery += " TMY_NUMFIC = TM0_NUMFIC "
	cQuery += " INNER JOIN " + RetSqlName("TMK") + " ON "
	cQuery += " TMK_CODUSU = TMY_CODUSU "	
	cQuery += " WHERE TM0_MAT = '" + cMat + "' AND "
	cQuery += " TMY_NATEXA = '" + cNat + "' AND "

	If TcSrvType() != "AS/400"
		cQuery += " SRA.D_E_L_E_T_ = ' ' "		
	Else
		cQuery += " @DELETED@ <> '*' "		
	EndIF
	
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'QSRA', .F., .T.)
	dbSelectArea("QSRA")	
	While !QSRA->(Eof()) 
		If At("CRM", QSRA->TMK_ENTCLA) > 0
	 	   	Aadd(aASO,{;
	   			QSRA->TMY_DTEMIS,;
	   			Right(AllTrim(QSRA->TMK_ENTCLA),2), ;
	   			QSRA->TMK_NUMENT })
	   	Endif
	   	
		QSRA->(dbSkip())
	Enddo
	
	QSRA->( DbCloseArea() )
Return aASO


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณfGM23Func   บAutor  ณGlaucia Messina     บ Data ณ  28/03/14 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณ Carga de Funcao e CBO                                      บฑฑ
ฑฑบ          ณ devolve em formato de Logica                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGPEM023- fCargVI                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fGM23Func()
Local aArea := GetArea()
Local aFuncao := {}
Local cFuncao := ""
Local cAliasSRJ		:= "SRJ"
Local lnLeu := .F.
Local lTemFilial := .T.

(cAliasSRJ)->(dbGoTop())
	          		  				
While (cAliasSRJ)->(!EOF()) .AND. !lnLeu	
	IF EMPTY((cAliasSRJ)->RJ_FILIAL)
		lTemFilial := .F.
	ELSE
		lTemFilial := .T.
	EndIf
	lnLeu := .T.		
End

RestArea(aArea)
Return(lTemFilial)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณfGM23Estag  บAutor  ณGlaucia Messina     บ Data ณ  01/04/14 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se ha cadastro de estagio, para trab sem vinculo  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGPEM023- fCargTSV                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fGM23Estag(cFil,cMat, dDataRef, aEstagio, aInstit, aAgente, aCoord )
Local aArea 	:= GetArea()

dbSelectArea("RFS")
RFS->(DbSetOrder(1))

If RFS->(MsSeek(cFil + cMat)) .AND. (RFS->RFS_DTFIM > dDataRef) 
   	Aadd(aEstagio,{;
   			IIf(RFS->RFS_NATUR=='1','O','N'),;
   			RFS->RFS_NIVEL,;
   			RFS->RFS_ATUA,;
   			RFS->RFS_APOLIC,;
   			RFS->RFS_DTFIM})

	If !EMPTY(RFS->RFS_ENTIDA) 
		dbSelectArea("RA0")
		RA0->(DbSetOrder(1))
		If RA0->(MsSeek(FwxFilial("RA0",RFS->RFS_FILIAL) + RFS->RFS_ENTIDA))
		   	Aadd(aInstit,{;
	   			RA0->RA0_CGC,;
	   			RA0->RA0_DESC,;
	   			RA0->RA0_ENDERE,;
	   			RA0->RA0_BAIRRO,;
	   			RA0->RA0_CEP,;
	   			RA0->RA0_CODMUN,;
	   			RA0->RA0_ESTADO})
   		EndIf
	EndIf
	
	If !EMPTY(RFS->RFS_AGENTE) 
		dbSelectArea("RFR")
		RFR->(DbSetOrder(1))
		If RFR->(MsSeek(FwxFilial("RFR",RFS->RFS_FILIAL) + RFS->RFS_AGENTE))
		   	Aadd(aAgente,{;
	   			RFR->RFR_CNPJ,;
	   			RFR->RFR_NOME,;
	   			RFR->RFR_END,;
	   			RFR->RFR_NREND,;
	   			RFR->RFR_BAIRRO,;
	   			RFR->RFR_CEP,;
	   			RFR->RFR_CODMUN,;
	   			RFR->RFR_UF})
   		EndIf
	EndIf
	
	If !EMPTY(RFS->RFS_COORD) 
		dbSelectArea("RD0")
		RD0->(DbSetOrder(1))
		If RD0->(MsSeek(FwxFilial("RD0",RFS->RFS_FILIAL) + RFS->RFS_COORD))
		   	Aadd(aCoord,{RD0->RD0_CIC,RD0->RD0_NOME})
   		EndIf
	EndIf
EndIf

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณfInt2206   บAutor  ณMarcia Moura         บ Data ณ  10/05/17 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณ Registro Alteracao Contratal                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGPEA010                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function fInt2206(cAliasSRA, lAltCad, nOpca,cReg   ,cTFilial,dtEf,cTurno,cRegra,cSeqT)
Local aArea		 	:= GetArea()
Local aAreaRBW		:= RBW->(GetArea())
Local aAreaSR6 
Local cFilEnv    	:= ""
Local aErros 		:= {}
Local cEstCivi		:= "%'S','C','Q','D','V','M'%"
Local aEstCivi		:= {{'S','1'},{'C','2'},{'Q','3'},{'D','4'},{'V','5'},{'M','2'}}
Local nPosEC 		:= 0
Local aTpRegTrab	:= {{'30','3'}}
Local nTpRegTrab	:= 0
Local aPagoFixo		:= {{'H','1'},{'D','2'},{'S','3'},{'M','5'},{'T','6'},{'N','7'}}
Local nPagoFixo		:= 0
Local aCargo		:= {}
Local nPosSQ3CC		:= 0
Local nPosSQ3sCC	:= 0
Local nI			:= 0
Local aSind			:= {}
Local aCC			:= {}
Local nPosLot		:= 0
Local nPosSind		:= 0
Local nTotVinc		:= 0
Local lDataDBF		:= .F.
Local dAdmissao
Local cAlsSR3		:= ""
Local lGravaOpc		:= .T.
Local nPosEstb		:= 0
Local aEstb			:= {}
Local aRet			:= {}
Local aFilInTaf 	:= {}
Local aArrayFil 	:= {}
Local aTurno		:= {}
Local nPosTurno		:= 0
Local cTpInscr		:= ""
Local cInscr		:= ""
Local cXml			:= ""
Local cObsVinc		:= ""
Local cMotSubs		:= ""
Local cCPFSubs		:= ""
Local cMatrSubs		:= ""
Local cCCSubs		:= ""
Local cDscJorn		:= ""
Local cTpJorn		:= ""
Local lFilFuncao 	:= .T. 
Local CodUnico		:= ""
Local dDataRefP 	:= ""
Local cDia 			:= ""
Local cSalario		:= ""
Local cIntegra		:= ""
Local aAreaRFS		:= RFS->(GetArea()) 
Local aAreaRA0		:= RA0->(GetArea())
Local aAreaQuery := ""
Local cCatEFD		:= ""
Local lGravou 			:= .T.
Local dDtCorte 		:= SuperGetMV("MV_DTCGINI",nil,DDATABASE)

Default lAltCad		:= .F.
Default nOpca := 0
Default cReg := "S2206"
Default cTFilial := ""
Default cTurno:=""
Default cRegra:=""
Default cSeqT:=""



fGp23Cons(@aFilInTaf, @aArrayFil)
cFilEnv         := aFilInTaf[1,2]

dDataRefP := Date()

aRet:= TafExisEsc(cReg)
If aRet[2] <> '2.2'
	Aviso(OemToAnsi(STR0001), OemToAnsi(STR0037), {OemToAnsi(STR0038)}) //"Atencao"##"A versใo do TAF estแ desatualizada, nใo serแ possivel efetuar o envio dos eventos."##"Ok"
	Return()
EndIf


lFilFuncao	:= fGM23Func()
aSind	:= fGM23Sind() 
aCC		:= fGM23CTT()	
aEstb	:= fGM23SM0() 
						
lMemo		:= .F.
			
Begin Transaction

	//CATEGORIA DO FUNCIONARIO
	cCatEFD := M->RA_CATEFD

		
	//VINCULO
	dAdmissao   := M->RA_ADMISSA
	nTpRegTrab	:= aScan(aTpRegTrab,{|x| Alltrim(x[1]) == M->RA_VIEMRAI})
	aVinculoT 	:= fGM23Vinc((cAliasSra)->RA_FILIAL, M->RA_MAT)
	nTotVinc 	:= LEN(aVinculoT)	
	
	cAlsSR3:= GPR3SAL(dDTCorte, M->RA_FILIAL , M->RA_MAT)	
	
	//REMUNERACAO
	nPagoFixo := aScan(aPagoFixo,{|x| Alltrim(x[1]) == M->RA_TIPOPGT})
		
	//LOCAL DE TRABALHO - conforme leiaute sempre levar do estabalecimento que esta vinculado
	//por isso retirado o controle por cento vamos sempre gerar pela Filial			
	cTpInscr	:= ""
	cInscr		:= ""
			
	If EMPTY(cTpInscr) .OR. EMPTY(cInscr)
		if empty(cTFilial) 
			nPosEstb 	:= aScan(aEstb, {|x| x[1] == ALLTRIM((cAliasSRA)->RA_FILIAL)})
		else
			nPosEstb 	:= aScan(aEstb, {|x| x[1] == ALLTRIM(cTFilial)})
		Endif
		If nPosEstb > 0
			cTpInscr	:= aEstb[nPosEstb,3]
			cInscr		:= aEstb[nPosEstb,2]
		EndIf
	EndIf				
		
	//TIPO DE JORNADA - HORมRIO CONTRATUAL
		//Procura Turno
	if empty(cTurno)
		cTurno := M->RA_TNOTRAB
	endif
	if empty(cRegra)
		cRegra:=M->RA_REGRA
	Endif
	if empty(cSeqT)
		cSeqT:=(cAliasSRA)->RA_SEQTURN 
	Endif
	
	
	
	aTurno	:= fGM23Tur("SRA",cTurno,cRegra,cSeqT)
	fGrvHorTAF("SRA",cFilEnv)
	
	
	cTpJorn := ""
	cDscJorn := ""
	aAreaSR6		:= GetArea()
	dbSelectArea("SR6")
	SR6->(dbGoTop()) //Posiciona no inicio da tabela de regras
	IF empty(SR6->R6_FILIAL)
		cChaveSR6 := xFilial("SR6")+ cTurno
	Else
		cChaveSR6 := SR6->R6_FILIAL+ cTurno
	Endif
	if dbseek(cChaveSR6) // so gera se o turno for encontrado
		if val(SR6->R6_TPJORN) >1
			cTpJorn := "9"
		else
			cTpJorn := IIF(SR6->R6_TPJORN == "00", "1", "2")
		endif
		if SR6->R6_TPJORN == "02"
			cDscJorn := "ESCALA 12 X 36"
		endif 
	Endif	
	RestArea(aAreaSR6)
	
	
								
	//HORARIO CONTRATUAL
	nPosTurno := 0
	If M->RA_TPJORNA == "1" .AND. Len(aTurno) > 0 .AND. ;
		(!(EMPTY(cTurno)) .AND.  !(EMPTY(cRegra)))
		
		nPosTurno := 1
	EndIf
		
		
//Inํcio da Gera็ใo do XML
	If !(EMPTY(cFilEnv))

		//Gera็ใo do registro S-2100 ou S-2200
		If (cCatEFD $ '101*102*103*104*105*106*301*302*303*306*307*309') 
			cXml += '<eSocial>'
			cXml += '	<evtAltContratual>'
			
			//TRABALHADOR 			 			 					 										
			cXml += '<ideVinculo>'
	     	cXml += '<cpfTrab>'    	+ ALLTRIM(M->RA_CIC)	+ '</cpfTrab>'
	       // Registro de alteracao contratual
	     	cXml += '<nisTrab>'    	+ ALLTRIM(M->RA_PIS)	+ '</nisTrab>'
	     	cXml += '<matricula>'    	+ (cAliasSRA)->RA_CODUNIC	+ '</matricula>'
	     	cXml += '</ideVinculo>'
			cXml += '<altContratual>'
	     	cXml += ' <dtAlteracao>' + DTOS(dDataBase)  + '</dtAlteracao>'
	     	if !empty(dtEf)
	     		cXml += ' <dtEf>' + dtEf  + '</dtEf>'
	     	Endif
			//VINCULO						
			cXml += '<vinculo>'
			If nTpRegTrab > 0
				cXml += '<tpRegTrab>'    	+ aTpRegTrab[nTpRegTrab,2]		+ '</tpRegTrab>'
			Else
				cXml += '<tpRegTrab>'    	+ IIf(M->RA_VIEMRAI # '30|35','1',"")	+ '</tpRegTrab>'
			Endif				     	
	     	cXml += '<tpRegPrev>'     	+ M->RA_TPPREVI		+ '</tpRegPrev>'
			cXml += '</vinculo>' 
			//INFO REGIME TRABALHO
			cXml += '<infoRegimeTrab>'
			//INFO CELETISTA
			cXml += '<infoCeletista>'
			cXml += '<tpRegJor>'	  + M->RA_TPJORNA				+ '</tpRegJor>'
			cXml += '<natAtividade>'+IIf(M->RA_VIEMRAI $ ('20|25|70|75'),'2','1') + '</natAtividade>'
			If !EMPTY(M->RA_SINDICA) .AND. LEN(aSind) > 0
				nPosSind := aScan(aSind,{|x| x[1] == FWxFilial("RCE",(cAliasSRA)->RA_FILIAL) .AND. x[2] ==M->RA_SINDICA})
				cXml += '<dtBase>'	        + IIf (nPosSind > 0, aSind[nPosSind,4], "")	+ '</dtBase>'
				cXml += '<cnpjSindCategProf>'+ IIf (nPosSind > 0, aSind[nPosSind,3], "")	+ '</cnpjSindCategProf>'
			Endif
					    
			//TRABALHADOR TEMPORมRIO
			If M->RA_TPCONTR == '2' 
				aAreaRBW := RBW->(GetArea())
				dbSelectArea("RBW")
				RBW->(dbSetOrder(1))
				if RBW->(dbSeek((cAliasSRA)->RA_FILIAL+M->RA_MAT))
				    cXml += '					<trabTemporario>'
			    	 cXml += '						<justContr>' + RBW->RBW_JUST			+ '</justContr>'
   				    cXml += '					</trabTemporario>'
			    EndIf
			    RestArea(aAreaRBW)	
			Endif
			cXml += '</infoCeletista>'
	       cXml += '</infoRegimeTrab>'
				       
			//CONTRATO				     	
			cXml += '<infoContrato>'
			If lFilFuncao // tem filial no cad funcao
			   	cXml += '<codCargo>'  		+ SRJ->RJ_FILIAL+M->RA_CODFUNC + '</codCargo>' //No registro do cargo informamos a fun็ใo, conforme carga da tabela S-1030.
			Else
			   	cXml += '<codCargo>'  		+ M->RA_CODFUNC + '</codCargo>' //No registro do cargo informamos a fun็ใo, conforme carga da tabela S-1030.
			Endif
			cXml += '<codFuncao>'	+ ""						+ '</codFuncao>' //Nใo geramos o registro S-1040.
			cXml += '<codCateg>'  	+ M->RA_CATEFD	+ '</codCateg>'
				     	
			//REMUNERAวรO				     	
			cXml += '<remuneracao>'
			if !(cAlsSR3)->(eof())
				cSalario	:= transform((cAlsSR3)->R3_VALOR,"@E 999999999.99")
				GPR3INT((cAlsSR3)->R3_FILIAL+(cAlsSR3)->R3_MAT+(cAlsSR3)->R3_DATA+(cAlsSR3)->R3_TIPO+(cAlsSR3)->R3_PD)
			Else
				cSalario	:= transform(M->RA_SALARIO,"@E 999999999.99")
			EndIf
			cXml += '<vrSalFx>' 	+ cSalario	+ '</vrSalFx>'
			cXml += '<undSalFixo>'+ IIf(nPagoFixo>0,aPagoFixo[nPagoFixo,2],"")+ '</undSalFixo>'
			cXml += '<dscSalVar>'+ ""						+ '</dscSalVar>'
			cXml += '</remuneracao>'
				     	  
			//DURAวรO				     	
			cXml += '<duracao>'
			cXml += '<tpContr>' 	+ M->RA_TPCONTR	+ '</tpContr>'
			cXml += '<dtTerm>'	+ DtoS(M->RA_DTFIMCT)	+ '</dtTerm>'
			cXml += '</duracao>'
				     	
			//LOCAL DE TRABALHO				     	
			cXml += '<localTrabalho>'
			cXml += '<localTrabGeral>'
			cXml += '<tpInsc>' 	+ cTpInscr					+ '</tpInsc>'
			cXml += '<nrInsc>'	+ cInscr					+ '</nrInsc>'
			cXml += '<dscComp>'	+ ""						+ '</dscComp>'
			cXml += '</localTrabGeral>'
			cXml += '</localTrabalho>'
				     	  		
			//HORมRIO CONTRATUAL				     	
			If M->RA_TPJORNA == "1" 
				cXml += '<horContratual>'
				cXml += '<qtdHrsSem>'+ Str(Int(M->RA_HRSEMAN)) + '</qtdHrsSem>'
				cXml += '<tpJornada>'+ cTpJorn					+ '</tpJornada>'
				cXml += '<dscTpJorn>'+ cDscJorn					+ '</dscTpJorn>'
				For nI := 1 to Len(aTurno)
				   	cXml += '<horario>'
				 	cDia := AllTrim(Str(Val(aTurno[nI,2])-1))
				 	cXml += '<dia>' 			+ cDia + '</dia>'
					cXml += '<codHorContrat>'+ aTurno[nI,1] + '</codHorContrat>'
					cXml += '</horario>'
				Next NI
				If M->RA_HOPARC == "1" 
				 		cXml += '<tmpParc>S</tmpParc>'
				else
				   		cXml += '<tmpParc>N</tmpParc>'
				endif
				cXml += '</horContratual>'
			Endif
				     	
			//ALVARA JUDICIAL				     	
			If !EMPTY(M->RA_NJUD14)
				cXml += '				<alvaraJudicial>'
				cXml += '					<nrProcJud>'+ M->RA_NJUD14	+ '</nrProcJud>'
				cXml += '				</alvaraJudicial>'
		   	Endif				     			     	  
		   	cXml += '			</infoContrato>'
			cXml += '	</altContratual>'
			cXml += '</evtAltContratual>'
	 		cXml += '</eSocial>'
	 	Else
	 		lGravou := .F.
	 		MsgAlert(OemToAnsi("Categoria nใo pode ser branca"), OemToAnsi(STR0001) ) 			//  "Atencao"
	 	EndIf
//Fim do XML 
			 
		//GrvTxtArq(alltrim(cXml)) // teste taf
					
		//Enviar como parametro a filial do Protheus na posi็ใo 1 e o XML na posi็ใo 2			 							 	
		aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", cReg)
		If Len( aErros ) > 0
			MsgAlert(OemToAnsi(STR0035) + M->RA_MAT + OemToAnsi(STR0036) + aErros[1], OemToAnsi(STR0001) ) 			//  "Atencao"
			lGravou := .F.
   	EndIf			 			
	EndIf
                                                                       
End Transaction

RestArea(aArea)
Return lGravou

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณfInt2306   บAutor  ณMarcos Coutinho      บ Data ณ  12/05/17 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณ Registro Alteracao Contratal do evento S-2306              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGPEA010                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function fInt2306(cAliasSRA, lAltCad, nOpca,cReg,cTFilial,dtEf)
Local aArea		 	:= GetArea()
Local aAreaRBW		:= RBW->(GetArea())
Local aAreaSR6 
Local cFilEnv    	:= ""
Local aErros 		:= {}
Local cEstCivi		:= "%'S','C','Q','D','V','M'%"
Local aEstCivi		:= {{'S','1'},{'C','2'},{'Q','3'},{'D','4'},{'V','5'},{'M','2'}}
Local nPosEC 		:= 0
Local aRacaCor		:= {{'2','1'},{'4','2'},{'8','3'},{'6','4'},{'1','5'},{'9','6'}}
Local nRacaCor 		:= 0 
Local aInstrucao	:= {{'10','01'},{'20','02'},{'25','03'},{'30','04'},{'35','05'},{'40','06'},{'45','07'},;
							 {'50','08'},{'55','09'},{'65','11'},{'75','12'},{'85','10'},{'95','12'}}
Local nPosInstr		:= 0
Local aTpRegTrab	:= {{'30','3'}}
Local nTpRegTrab	:= 0
Local aPagoFixo		:= {{'H','1'},{'D','2'},{'S','3'},{'M','5'},{'T','6'},{'N','7'}}
Local nPagoFixo		:= 0
Local aCatCNH		:= {{'1','A'},{'2','B'},{'3','C'},{'4','D'},{'5','E'},{'6','AB'},{'7','AC'},{'8','AD'},{'9','AE'}}
Local nPosCCNH		:= 0
Local aCargo		:= {}
Local nPosSQ3CC		:= 0
Local nPosSQ3sCC	:= 0
Local aDependent	:= {}
Local aVinculoT		:= {}
Local aEstagio		:= {}
Local aInstit		:= {}
Local aCoord		:= {}
Local aAgente		:= {}
Local aAso			:= {}
Local nI			:= 0
Local aSind			:= {}
Local aCC			:= {}
Local nPosLot		:= 0
Local nPosSind		:= 0
Local nTotVinc		:= 0
Local lDataDBF		:= .F.
Local dOpcao
Local dAdmissao
Local lGravaOpc		:= .T.
Local nPosEstb		:= 0
Local aEstb			:= {}
Local aRet			:= {}
Local aFilInTaf 	:= {}
Local aArrayFil 	:= {}
Local lMemo			:= .F.
Local aTurno		:= {}
Local nPosTurno		:= 0
Local cTpInscr		:= ""
Local cInscr		:= ""
Local cNomTrab		:= ""
Local cNomAux		:= ""
Local cXml			:= ""
Local cObsDef		:= ""
Local cObsVinc		:= ""
Local cFonePrinc	:= ""
Local cFoneAltern	:= ""
Local cMotSubs		:= ""
Local cCPFSubs		:= ""
Local cMatrSubs		:= ""
Local cCCSubs		:= ""
Local cDscJorn		:= ""
Local cTpJorn		:= ""
Local lFilFuncao 	:= .T. 
Local CodUnico		:= ""
Local dDataRefP 	:= ""
Local cDia 			:= ""
Local cSalario		:= ""
Local cIntegra		:= ""
Local aAreaRFS		:= RFS->(GetArea()) 
Local aAreaRA0		:= RA0->(GetArea())
Local aAreaQuery := ""
Local cCatEFD		:= ""
Local lGravou 			:= .T.


Default lAltCad  := .F.
Default nOpca    := 0
Default cReg     := "S2306"
Default cTFilial := ""
Default aDadosXml:= {}

fGp23Cons(@aFilInTaf, @aArrayFil)
cFilEnv         := aFilInTaf[1,2]

dDataRefP := Date()

aRet:= TafExisEsc(cReg)
If aRet[2] <> '2.2'
	Aviso(OemToAnsi(STR0001), OemToAnsi(STR0037), {OemToAnsi(STR0038)}) //"Atencao"##"A versใo do TAF estแ desatualizada, nใo serแ possivel efetuar o envio dos eventos."##"Ok"
	Return()
EndIf

lFilFuncao	:= fGM23Func()
aSind	:= fGM23Sind() 
aCC		:= fGM23CTT()	
aEstb	:= fGM23SM0() 
						
lMemo		:= .F.
			
Begin Transaction



	


	//CATEGORIA DO FUNCIONARIO
	cCatEFD := M->RA_CATEFD

	//TRABALHADOR
	cNomAux  := IIF(!EMPTY(ALLTRIM(M->RA_NOMECMP)),SUBSTR(M->RA_NOMECMP,1,60),ALLTRIM(M->RA_NOME) )
	cNomTrab := FSubst(cNomAux)
	nPosEC	  := aScan(aEstCivi,{|x| Alltrim(x[1]) == M->RA_ESTCIVI})
	nPosInstr := aScan(aInstrucao,{|x| Alltrim(x[1]) == M->RA_GRINRAI})
	nPosRacaCor	  := aScan(aRacaCor,{|x| Alltrim(x[1]) == M->RA_RACACOR})
	
	//NASCIMENTO
	cPais	  := fM23Pais(ALLTRIM(M->RA_CPAISOR))
	
	//DOCUMENTOS
	nPosCCNH  := aScan(aCatCNH,{|x| Alltrim(x[1]) == M->RA_CATCNH})
	
	//INFO DEFICIสNCIA
	#IFNDEF TOP 
		If ALLTRIM(M->RA_OBSDEFI) <> ""
			lMemo 	:= .T. 
			cObsDef	:= M->RA_OBSDEFI
		EndIf
	#ENDIF
		
	//DEPENDENTES
	aDependent:= {}



	aDependent:= fGM23Dep(SRA->RA_FILIAL, M->RA_MAT)
		
	
	//CONTATO
	If !Empty(M->RA_DDDFONE)
		cFonePrinc := ALLTRIM(M->RA_DDDFONE) + SUBSTR(M->RA_TELEFON,1,11) 													
	Else
		cFonePrinc := SUBSTR(M->RA_TELEFON,1,13)
	EndIf
	cFonePrinc := "0"+AllTrim(StrTran(StrTran(cFonePrinc, "-",""), ".",""))
	
	If !Empty(M->RA_DDDCELU)
		cFoneAltern := ALLTRIM(M->RA_DDDCELU) + SUBSTR(M->RA_NUMCELU,1,11) 													
	Else
		cFoneAltern := SUBSTR(M->RA_NUMCELU,1,13)
	EndIf	
	cFoneAltern := "0"+ AllTrim(StrTran(StrTran(cFoneAltern, "-",""), ".",""))			

		
	//VINCULO
	dAdmissao   := M->RA_ADMISSA
	nTpRegTrab	:= aScan(aTpRegTrab,{|x| Alltrim(x[1]) == M->RA_VIEMRAI})
	aVinculoT 	:= fGM23Vinc((cAliasSra)->RA_FILIAL, M->RA_MAT)
	fGM23Estag((cAliasSra)->RA_FILIAL,(cAliasSra)->RA_MAT, dDataRefP, @aEstagio, @aInstit, @aAgente, @aCoord )
	nTotVinc 	:= LEN(aVinculoT)	
	
	//FGTS
	If !empty(M->RA_OPCAO)
		lGravaOpc := .T.
		dOpcao := M->RA_OPCAO
		
		If dAdmissao >= STOD('04/10/1988') .AND. (dAdmissao <> dOpcao)
			dOpcao := dAdmissao
			lGravaOpc := .T.
		EndIf
											
		If M->RA_CATEFD == '105' .AND. dOpcao < STOD('22/01/1998')
			lGravaOpc := .F.
		EndIf
		
		If M->RA_CATEFD == '104' .AND. dOpcao < STOD('01/03/2000')
			lGravaOpc := .F.
		EndIf
		
		If M->RA_CATEFD == '103' .AND. dOpcao < STOD('20/12/2000')
			lGravaOpc := .F.
		EndIf
		
		If dOpcao < STOD('01/01/1967')
			lGravaOpc := .F.
		EndIf
											
		//Optante pelo FGTS
		If 	dOpcao >= STOD('04/10/1988')
			nOptante:= '1'
		Else
			nOptante := IIf(M->RA_ALTOPC=='S','1','2')
		EndIf
	EndIf				
		
	//TRABALHO TEMPORARIO
	
	//REMUNERACAO
	nPagoFixo := aScan(aPagoFixo,{|x| Alltrim(x[1]) == M->RA_TIPOPGT})
		
	//LOCAL DE TRABALHO - conforme leiaute sempre levar do estabalecimento que esta vinculado
	//por isso retirado o controle por cento vamos sempre gerar pela Filial			
	cTpInscr	:= ""
	cInscr		:= ""
			
	If EMPTY(cTpInscr) .OR. EMPTY(cInscr)
		if empty(cTFilial) 
			nPosEstb 	:= aScan(aEstb, {|x| x[1] == ALLTRIM((cAliasSRA)->RA_FILIAL)})
		else
			nPosEstb 	:= aScan(aEstb, {|x| x[1] == ALLTRIM(cTFilial)})
		Endif
		If nPosEstb > 0
			cTpInscr	:= aEstb[nPosEstb,3]
			cInscr		:= aEstb[nPosEstb,2]
		EndIf
	EndIf				
		
	//TIPO DE JORNADA - HORมRIO CONTRATUAL
	aTurno	:= fGM23Tur("SRA")
	fGrvHorTAF("SRA",cFilEnv)
	
	//Procura Turno
	cTpJorn := ""
	cDscJorn := ""
	aAreaSR6		:= GetArea()
	dbSelectArea("SR6")
	SR6->(dbGoTop()) //Posiciona no inicio da tabela de regras
	IF empty(SR6->R6_FILIAL)
		cChaveSR6 := xFilial("SR6")+ M->RA_TNOTRAB
	Else
		cChaveSR6 := SR6->R6_FILIAL+ M->RA_TNOTRAB
	Endif
	if dbseek(cChaveSR6) // so gera se o turno for encontrado
		if val(SR6->R6_TPJORN) >1
			cTpJorn := "9"
		else
			cTpJorn := IIF(SR6->R6_TPJORN == "00", "1", "2")
		endif
		if SR6->R6_TPJORN == "02"
			cDscJorn := "ESCALA 12 X 36"
		endif 
	Endif	
	RestArea(aAreaSR6)
	
	
								
	//HORARIO CONTRATUAL
	nPosTurno := 0
	If M->RA_TPJORNA == "1" .AND. Len(aTurno) > 0 .AND. ;
		(!(EMPTY(M->RA_TNOTRAB)) .AND.  !(EMPTY(M->RA_REGRA)))
		
		nPosTurno := 1
	EndIf
		
		
//Inํcio da Gera็ใo do XML
	If !(EMPTY(cFilEnv))

	 	//Gera็ใo do registro S-2300	
	 	If(cCatEFD $ '201*202*305*308*401*410*701*711*712*721*722*723*731*734*738*741*751*761*771*781*901*902*903') 
			cXml += '<eSocial>'
			cXml += '	<evtTSVAltContr>'
			cXml += '		<ideTrabSemVinculo>'
			cXml += '			<cpfTrab>'+ Alltrim( M->RA_CIC ) +'</cpfTrab>'
			cXml += '			<nisTrab>'+ ALLTRIM(M->RA_PIS) +'</nisTrab>'
			cXml += '			<codCateg>'+ M->RA_CATEFD +'</codCateg>'
			cXml += '		</ideTrabSemVinculo>'
			cXml += '		<infoTSVAlteracao>'
			cXml += '			<dtAlteracao>'+ DTOS(dDataBase) +'</dtAlteracao>'
			cXml += '			<natAtividade>'+IIf(M->RA_VIEMRAI $ ('20|25|70|75'),'2','1') + '</natAtividade>'
			cXml += '			<infoComplementares>'
			cXml += '				<cargoFuncao>'
			
			If lFilFuncao // tem filial no cad funcao
				cXml += '					<codCargo>' + SRJ->RJ_FILIAL+M->RA_CODFUNC + '</codCargo>' //No registro do cargo informamos a fun็ใo, conforme carga da tabela S-1030.
			Else
				cXml += '					<codCargo>' + M->RA_CODFUNC + '</codCargo>' //No registro do cargo informamos a fun็ใo, conforme carga da tabela S-1030.
			Endif

			cXml += '					<codFuncao>'+ "" +'</codFuncao>'
			cXml += '				</cargoFuncao>'
			cXml += '				<remuneracao>'
			cSalario	:= transform(M->RA_SALARIO,"@E 999999999.99")
			cXml += '					<vrSalFx>'+ cSalario +'</vrSalFx>'
			cXml += '					<undSalFixo>'+ IIf(nPagoFixo > 0, aPagoFixo[nPagoFixo,2], "") +'</undSalFixo>'
			cXml += '					<dscSalVar>'+ "" +'</dscSalVar>'
			cXml += '				</remuneracao>'
			If( M->RA_CATEFD $ '901' .AND. LEN(aEstagio) > 0 .OR. LEN(aInstit) > 0 .OR. LEN(aAgente) > 0 .OR. LEN(aCoord) > 0 )
				cXml += '				<infoEstagiario>'
				cXml += '					<natEstagio>' + AllTrim( aEstagio[1,1] ) + '</natEstagio>'
				cXml += '					<nivEstagio>' + AllTrim( aEstagio[1,2] ) + '</nivEstagio>'
				cXml += '					<areaAtuacao>'+ AllTrim( aEstagio[1,3] ) +'</areaAtuacao>'
				cXml += '					<nrApol>'     + AllTrim( aEstagio[1,4] ) +'</nrApol>'
				cXml += '					<vlrBolsa>'   + "" +'</vlrBolsa>'
				cXml += '					<dtPrevTerm>' + DtoS( aEstagio[1,5] ) + '</dtPrevTerm>'
				cXml += '					<instEnsino>'
				cXml += '						<cnpjInstEnsino>' + AllTrim( aInstit[1,1] ) + '</cnpjInstEnsino>'
				cXml += '						<nmRazao>' +        AllTrim( aInstit[1,2] ) + '</nmRazao>'
				cXml += '						<dscLograd>'+       AllTrim( aInstit[1,3] )+'</dscLograd>'
				cXml += '						<nrLograd>'+        "" +'</nrLograd>'
				cXml += '						<bairro>'+          AllTrim( aInstit[1,4] )+'</bairro>'
				cXml += '						<cep>'+             AllTrim( aInstit[1,5] )+'</cep>'
				cXml += '						<codMunic>'+        AllTrim( aInstit[1,6] )+'</codMunic>'
				cXml += '						<uf>'+              AllTrim( aInstit[1,7] )+'</uf>'
				cXml += '					</instEnsino>'
			/* cXml += '					<ageIntegracao>'
				cXml += '						<cnpjAgntInteg>'+ AllTrim( aAgente[1,1] ) +'</cnpjAgntInteg>'
				cXml += '						<nmRazao>'+ 		AllTrim( aAgente[1,2] ) +'</nmRazao>'
				cXml += '						<dscLograd>'+ 		AllTrim( aAgente[1,3] ) +'</dscLograd>'
				cXml += '						<nrLograd>'+ 		AllTrim( aAgente[1,4] ) +'</nrLograd>'
				cXml += '						<bairro>'+ 			AllTrim( aAgente[1,5] ) +'</bairro>'
				cXml += '						<cep>'+ 				AllTrim( aAgente[1,6] ) +'</cep>'
				cXml += '						<codMunic>'+ 		AllTrim( aAgente[1,7] ) +'</codMunic>'
				cXml += '						<uf>'+ 				AllTrim( aAgente[1,8] ) +'</uf>'
				cXml += '					</ageIntegracao>'*/
				cXml += '					<supervisorEstagio>'
				cXml += '						<cpfSupervisor>' + AllTrim( aCoord[1,1] ) + '</cpfSupervisor>'
				cXml += '						<nmSuperv>' +      AllTrim( aCoord[1,2] ) + '</nmSuperv>'
				cXml += '					</supervisorEstagio>'
				cXml += '				</infoEstagiario>'
			EndIf
			cXml += '			</infoComplementares>'
			cXml += '		</infoTSVAlteracao>'
			cXml += '	</evtTSVAltContr>'
			cXml += '</eSocial>'
			
	 	Else
	 		lGravou := .F.
	 		MsgAlert(OemToAnsi("Categoria nใo pode ser branca"), OemToAnsi(STR0001) ) 			//  "Atencao"
	 	EndIf
//Fim do XML 
			 
		//GrvTxtArq(alltrim(cXml)) // teste taf
					
		//Enviar como parametro a filial do Protheus na posi็ใo 1 e o XML na posi็ใo 2			 							 	
		aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", cReg)
		If Len( aErros ) > 0
			MsgAlert(OemToAnsi(STR0035) + SRA->RA_MAT + OemToAnsi(STR0036) + aErros[1], OemToAnsi(STR0001) ) 			//  "Atencao"
			lGravou := .F.
   	EndIf			 			
	EndIf
                                                                       
End Transaction

RestArea(aArea)
Return lGravou