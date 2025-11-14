#include "apvt100.ch"

#DEFINE POSPRODUTO  1
#DEFINE POSQTD      2
#DEFINE POSNOTA     4
#DEFINE POSSERIE    5
#DEFINE POSFORNECE  6
#DEFINE POSLOJA     7
#DEFINE POSLOCALI   9
#DEFINE POSLOCAL   10
#DEFINE POSOP      11
#DEFINE POSNUMSEQ  12
//ÚÄÄÄÄÄAÄTÄEÄNÄCÄAÄOÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Antes de rodar as funcoes verifique se contem os requisitos:                            ³
//³01-Campo                                                                                ³
//³CB0_CCAREA   C   1       Indica se pallet foi enviado para HFI ("H") ou retrabalho ("R")³
//³CB0_ITESDB   C   3       Item da distribuicao (SDB)                                     ³
//³                                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ CRC020     ³ Autor ³ Fernando Alves      ³ Data ³ 31/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Transfere pallet para HFI                                  ³±±
±±³          ³ Funncao VldApont() Atualiza Etq. com a Localizacao Correta ³±±
±±³          ³ Funcao U_CRCDistr() Efetua estorno caso o Pallet ja esteja ³±±
±±³          ³ enderecado.                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ MV_ALMOHFI - Almoxarifado usado no HFI                     ³±±
±±³          ³ MV_LOCAHFI - Localizacao do HFI                            ³±±
±±³          ³ MV_LOCATMP - Localizacao Temporaria do alomxarifado 01 para³±±
±±³          ³ se fazer transferencias.                                   ³±±
±±³          ³                                                            ³±±
±±³          ³ Utiliza a Tabela 44 do SX5 e Arquivo PA2 - Historico de HFI³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Crown Cork        	    								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  ALBERTO      ³16/08/07³Nao permitir utilizar o codigo de defeito PA  ³±±
±±³               ³        ³ conforme chamado 49317 aberto pela Talita.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  ALBERTO      ³19/09/07³Inibido o estorno e a transferencia para a    ³±±
±±³               ³        ³ area temporaria.                             ³±±
±±³  Marion       ³09/02/09³ Projeto Aruma - d3_hora = CB0_CRWhor         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  ALBERTO      ³06/12/10³Correcao no poscionamento da OP na atualizacao³±±
±±³               ³        ³ do campo C2_APNA. Estava atualizando o       ³±±
±±³               ³        ³ registro incorreto. Erro identificado na     ³±±
±±³               ³        ³ validacao do projeto Ponta Grossa.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  FELIPE       ³18/07/11³Alteracao de modo que o campo Observacao seja ³±±
±±³               ³        ³ obrigatorio                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Alberto   ³14/06/11³Projeto Controle Material Embalagem.          ³±±
±±³               ³        ³ Chamado 213.421.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±   
±±³ Cristiane     ³05/01/12³Permitir so tabela de hfi com 3 digitos.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±   
±±³Fernando Avelar³23/03/12³Permitir tabela de hfi com 3 ou mais digitos. ³±±
±±³               ³        ³ Chamado 240025                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³09/10/13³ PROJETO A027/13 - ARUMA TERESINA - FASE II   ³±±
±±³               ³        ³CHAMADO: 284710 - Tratamentos para nova filial³±±
±±³               ³        ³ARUMA Teresina	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³17/09/15³ CHAMADO 325296 - Qdo etiqueta esta no estoque³±±
±±³               ³        ³ exibe confirmacao antes de transferir p/ HFI ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³30/09/15³ Chamado 330766 - Envia email quando etiqueta ³±±
±±³               ³        ³ for transferida para HFI				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³30/11/15³ Chamado 335863 - Não permite enviar para HFI ³±±
±±³               ³        ³ etiquetas de sucata.    				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³06/07/16³ Chamado 350681 - Inclusao de novas filiais   ³±±
±±³               ³        ³ Incorporadas, Cema Estancia e Cema Teresina. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³16/01/17³ Chamado 348789 - Incluir rua no email HFI    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CRC020

Local cMenTop   := "HFI"
Local cEti      := space(10)
Local cAlmoxHFI := GetNewPar("MV_ALMOHFI","98")
Local cTmpLocal := padr(GetNewPar("MV_LOCATMP","T01"),15)
Local cHFILocal := padr(GetNewPar("MV_LOCAHFI","T98"),15)
Local lEnvEmHFI := GetNewPar("CE_ENVEHFI",.F.) //Felipe - 30/09/15 - Chamado 330766 - Envio de email HFI habilitado/desabilitado
Local cEmailHFI := Alltrim(GetNewPar("CE_EMLHFI",""))   //Felipe - 30/09/15 - Chamado 330766 - Email que recebera aviso de HFI
Local lDistOk   := .T.
Local cObs      := space(20)
Local cAlmoxAnt := ""
Local cLocalAnt := ""
Local nH
Local lTransf   := .F.                         
Local cRuaant   := "" // Luiz Cesar Chamado 348789
_cFlagME  := GetMv("CE_FLAGME") //Alberto 14/06/11 - Projeto controle mat.embalagem(parametro que identifica se a rotina sera utilizada na filial)

PRIVATE cCodMot   := space(6)
PRIVATE aEtiqueta := {}
Private lMsErroAuto := .f.
Private lDistribuido:= .t.

While .t.
	cEti      := space(10)
	aEtiqueta := {}
	cCodMot	 := Space(6)
	cObs      := Space(20)
	
	VTCLEAR
	@ 0,0 VTSAY cMenTop
	@ 2,0 VTSAY 'Etiqueta:'
	@ 3,0 VTGET cEti pict "@!" VALID CRC020VldEt(@cEti)
	@ 4,0 VTSAY 'Motivo:' VTGET cCodMot  pict "@!" VALID CRC020VldMot(cCodMot) F3 "44"
	@ 5,0 VTSAY 'Observacao:'
	@ 6,0 VTGET cOBS PICTURE "@!" VALID !Empty(cOBS) //Felipe - 18/07/11 - Observacao passa ser obrigatorio
	VTREAD
	
	If VTLASTKEY()==27
		Exit
	EndIF
	If ! VTYesNo('Confirma a transferencia para HFI?','Atencao',.t.)
		Loop
	EndIf
	
	VTMSG("Aguarde...",1)
	
	Begin Transaction
	If ! VldApont()
		DisarmTransaction()
		Break
	EndIf
	                 
	cRuaAnt := CB0->CB0_LOCALI // Luiz Cesar Chamado 348789
	
	aEtiqueta[POSNUMSEQ] := CB0->CB0_NUMSEQ
	lDistribuido := !Empty(alltrim(aEtiqueta[POSLOCALI]))
	cAlmoxAnt := aEtiqueta[POSLOCAL]
	cLocalAnt := aEtiqueta[POSLOCALI]
	
	// Se a etiqueta ja foi distribuida, transfere do endereco atual para o HFI
	// Se a etiqueta nao foi distribuida, transfere para o endereco TMP  e depois para para o HFI
	// Verifica se o pallet foi transferido apos ter sido produzido e enderecado...
	If lDistribuido

		//Felipe Geraldo - 17/09/15 - Chamado 325296 - Qdo etiqueta esta no estoque exibe confirmacao antes de transferir p/ HFI
		If VTYesNo('Etiqueta endereçada no estoque! Confirma transf. p/HFI da etiqueta ' + Alltrim(cEti) + '?','Atencao',.t.)

			//*** Transferencia para o HFI
			If !U_CRCTra(aEtiqueta,cAlmoxAnt,cLocalAnt,cAlmoxHFI,cHFILocal,,cEti)
				VTBEEP(2)
				VTALERT("Falha no processo de transferencia.","AVISO",.T.,4000)
				DisarmTransaction()
				Break
	        Else
	            //Alberto 14/06/11 - Projeto controle material de embalagem 
		        If _cFlagME ="S"
					//1=Nao se aplica;2=Entrada Crown;3=Entrada Crown Saida Cliente;4=Saida Crown Entrada Cliente;5=Saida Crown                    
		    	    _cCodCli:= SUBSTR(GetMv("CE_CODEMP"),1,6)
	   		    	_cLojCli:= SUBSTR(GetMv("CE_CODEMP"),7,2)
		        	Dbselectarea("PBZ")
			        Dbsetorder(1)    
		    	    Dbseek(xfilial("PBZ")+CB0->CB0_A_TPEM)
	   	    		U_EST18I("PBW",0,3,"SD3","S",PBZ->PBZ_A_PAL," ",SD3->D3_DOC,_cCodCli,_cLojCli,1,"2","HFI "+CB0->CB0_CODETI)
		   	   		U_EST18I("PBW",0,3,"SD3","E",PBZ->PBZ_A_PAL," ",SD3->D3_DOC,_cCodCli,_cLojCli,1,"1","HFI "+CB0->CB0_CODETI)
		            _nQtdPapel:=Int(CB0->CB0_QTDE/0.389)+1
	   		 		U_EST18I("PBW",0,3,"SD3","S",PBZ->PBZ_A_FOL," ",SD3->D3_DOC,_cCodCli,_cLojCli,_nQtdPapel,"2","HFI "+CB0->CB0_CODETI)
		    	   	U_EST18I("PBW",0,3,"SD3","E",PBZ->PBZ_A_FOL," ",SD3->D3_DOC,_cCodCli,_cLojCli,_nQtdPapel,"1","HFI "+CB0->CB0_CODETI)
	   	      		U_EST18I("PBW",0,3,"SD3","S",PBZ->PBZ_A_QUA," ",SD3->D3_DOC,_cCodCli,_cLojCli,1,"2","HFI "+CB0->CB0_CODETI)
		   	    	U_EST18I("PBW",0,3,"SD3","E",PBZ->PBZ_A_QUA," ",SD3->D3_DOC,_cCodCli,_cLojCli,1,"1","HFI "+CB0->CB0_CODETI)
		        Endif
			EndIf
		
		Else
			DisarmTransaction()
			Break
		EndIf
		
	Else
		// Distribuicao area temporaria
		If !U_CRCDistr(cAlmoxAnt,cTmpLocal,cEti)
			VTBEEP(2)
			VTALERT("Falha no processo de distribuicao temporaria","AVISO",.T.,4000)
			DisarmTransaction()
			Break
		EndIF
		// Transferencia para o HFI
		If !U_CRCTra(aEtiqueta,cAlmoxAnt,cTmpLocal,cAlmoxHFI,cHFILocal,,cEti)
			VTBEEP(2)
			VTALERT("Falha no processo de transferencia.","AVISO",.T.,4000)
			DisarmTransaction()
			Break
		EndIf
	Endif
	
	dbSelectArea("CB0")
	If cEti # CB0_CODETI
		DbSeek(xFilial("CB0")+cEti)
	EndIf
	
	RecLock('CB0',.F.)
	CB0_CCAREA := "H"
	MsUnLock()
	
	M->PA2_CODETI := cEti
	M->PA2_CODMOT := cCodMot
	M->PA2_OBS    := cOBS
	
	U_CRCGrPA2("ENTRADAHFI")
	End Transaction
	
	dbCommitAll()
	
	If lMsErroAuto
		VTDispFile(NomeAutoLog(),.t.)
	Else

		//Felipe - 30/09/15 - Chamado 330766 - Se habilitado, envia email 
		If lEnvEmHFI .AND. !Empty(cEmailHFI)
//			MONTAEML( Alltrim(cEti) , Alltrim(cCodMot) , Alltrim(cOBS) , Alltrim(cUserName) , cEmailHFI ) 
			MONTAEML( Alltrim(cEti) , Alltrim(cCodMot) , Alltrim(cOBS) , Alltrim(cUserName) , cEmailHFI, cRuaAnt ) // Luiz Cesar - chamado 348789
		EndIf

	EndIf

End

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³CRC020VldEt ³ Autor ³ Fernando Alves      ³ Data ³ 31/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao para Efetuar Validacao da Etiqueta                  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Crown Cork        	    								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CRC020VldEt(cEti)

If empty(cEti)
	Return .f.
EndIF

aEtiqueta := CBRetEti(cEti,"01")

If Empty(aEtiqueta)
	VTBEEP(2)
	VTALERT("Etiqueta invalida.","AVISO",.T.,4000)
	VtKeyboard(Chr(20))  // zera o get
	Return .f.
EndIf

If !U_CRCArea('HFI',cEti)
	VtKeyboard(Chr(20))  // zera o get
	Return .f.
EndIf

// Alex Borges - 30/11/15 - Chamado 335863
aArea := GetArea()
//Busca informações no cadastro de produto
dbSelectArea("SB1")
dbSetOrder(1)
If dbSeek(xFilial("SB1")+aEtiqueta[1])
	If SB1->B1_TIPO = 'SC' //Se o produto for SUCATA nao permite.
		VTBEEP(2)
   		VTALERT("Etiqueta de Sucata nao pode ser enviada para HFI.","AVISO",.T.,4000)
		VtKeyboard(Chr(20))  // zera o get
   		Return .f.	
	EndIf
EndIf
RestArea(aArea)

Return .t.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ VldApont ³ Autor ³                       ³ Data ³ 11/06/01    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida apontamento / transferencia                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³Chamado³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe       ³08/06/06³       ³ Atualiza o SC2->C2_APNA com qtde do real ³±±
±±³              ³        ³       ³ do pallet que esta sendo transferido     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cristiane    ³27/12/12³257373 ³ Mostrar se a op esta encerrada           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VldApont()

Local aMATA250 := {}
Local cDoc
Local aArea:= GetArea('SD3')
Local nH

Private lMSErroAuto := .F.

If ! Empty(CB0->CB0_NUMSEQ)
	Return .t.
EndIf

SD3->(DbOrderNickName("D3ETIQ"))
If SD3->(DbSeek(xFilial('SD3')+CB0->CB0_CODETI))
	RecLock("CB0",.f.)
	CB0->CB0_NUMSEQ := SD3->D3_NUMSEQ
	MsUnlock()
	RestArea(aArea)
	Return .t.
EndIf

If SC2->(DbSeek(xFilial('SC2')+CB0->CB0_OP))
	_cUM := SC2->C2_UM
Endif

// Cristiane 27/12/12
If ! Empty(SC2->C2_DATRF) .AND. Empty(CB0->CB0_LOCALI)
    VTALERT("OP Encerrada.","AVISO",.T.,4000)
	Return .F.
EndIf

nH := u_SemD3Lock()
cDoc := u_ProxDoc()

aMata250      :={{"D3_TM"     ,CB0->CB0_TM		, NIL},;
{"D3_COD"    ,CB0->CB0_CODPRO	, NIL},;
{"D3_UM"     ,_cUM     		    , NIL},;
{"D3_OP"     ,CB0->CB0_OP		, NIL},;
{"D3_LOCAL"  ,CB0->CB0_LOCAL	, NIL},;
{"D3_CLINHA" ,CB0->CB0_CLINHA	, NIL},;
{"D3_CTURNO" ,CB0->CB0_CTURNO	, NIL},;
{"D3_EMISSAO",CB0->CB0_DTNASC	, NIL},;
{"D3_DOC"    ,cDoc 			    , NIL},;
{"D3_QUANT"  ,CB0->CB0_QTDE  	, NIL},;
{"D3_ETIQ"   ,CB0->CB0_CODETI	, NIL},;
{"D3_HORA"   ,CB0->CB0_CRWHOR	, NIL},; //Incluido por Marion em 09/02/09 - Projeto Aruma
{"D3_CRWSEQ" ,CB0->CB0_CRWSEQ	, NIL}}

MSExecAuto({|x|MATA250(x)},aMata250)

If lMsErroAuto
	u_SemD3UnLock(nH)
	conout(replicate("-",80))
	conout("E R R O")
	conout("Falha no apontamento da producao")
	conout("Data: "+dtoc(ddataBase))
	conout("Hora: "+Time())
	conout("Verifique o arquivo AUTOERRO.LOG")
	conout(replicate("-",80))
	Aviso("ERRO","Falha no apontamento da producao, verifique o arquivo AUTOERRO.LOG para maiores detalhes.",{"OK"})
	Return .F.
Else
	dbSelectArea("SC2")
	If SC2->(DbSeek(xFilial('SC2')+CB0->CB0_OP))  //Alberto - 06/12/10- Posiciona a OP para atualizar o registro correto.
		If RecLock("SC2",.F.)
			SC2->C2_APNA := SC2->C2_APNA - CB0->CB0_QTDE
			msUnLock()
		EndIf
    Endif
	
	DbSelectArea("SD3")
	DbSetOrder(2)
	DbSeek(xFilial("SD3") + cDoc)
	
	While SD3->(! Eof() .and. xFilial('SD3')+cDoc == D3_FILIAL+D3_DOC)
		If SD3->D3_CF=='PR0'
			RecLock("CB0",.f.)
			CB0->CB0_NUMSEQ := SD3->D3_NUMSEQ
			MsUnlock()
		EndIf
		SD3->(DbSkip())
	Enddo
	
	u_SemD3UnLock(nH)
EndIf

Return .t.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ CRC020VldMot ³ Autor ³                   ³ Data ³ 11/06/01   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida Motivo                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Crown                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CRC020VldMot(cCodMot)

If Empty(cCodMot)
	return .f.
EndIf

If ALLTRIM(cCodMot) == 'PA'
	VTBEEP(2)
	VTALERT("Codigo nao pode ser utilizado. Entrar em contato com depto qualidade","AVISO",.T.,4000)
	VtKeyboard(Chr(20))  // zera o get
	Return .f.
EndIf

If ! VTExistCpo('SX5','44'+cCodMot,1,"Codigo nao encontrado na tabela 44")
	VtKeyboard(Chr(20))  // zera o get
	return .f.
Endif

//Cristiane 05/01/2012
If SM0->M0_CODIGO+SM0->M0_CODFIL $ ('0102/0104/0105/0106/0301/0303') // Ricardo Lima - 06/07/16, //Felipe - 09/10/13 - Inclusao da filial Teresina na condicao

  // Fernando Avelar 23/03/2012 - Chamado 240025
  If LEN(ALLTRIM(cCodMot)) < 3
	VTBEEP(2)
	VTALERT("Codigo nao pode ser utilizado, utilizar o de 3 digitos ou entrar em contato com qualidade","AVISO",.T.,4000)
	VtKeyboard(Chr(20))  // zera o get
	Return .f.
  EndIf

EndIf

Return .t.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RetTransf ³ Autor ³ 				        ³ Data ³   / /      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica SD3					                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Crown														³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe        ³29/06/06³      ³Insercao do alias SD3 na codicao do while ³±±
±±³Katia         ³30/06/06³      ³Inserido DbSelectArea SD3                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RetTransf(cNumSeq)

Local aArea	:= GetArea()
Local aSD3	:= GetArea("SD3")
Local lRet  := .F.

DbSelectArea("SD3")
SD3->(DbSetOrder(4))
SD3->(MsSeek(xFilial('SD3')+cNumSeq))

While SD3->(!Eof() .AND. SD3->D3_FILIAL+SD3->D3_NUMSEQ == xFilial("SD3")+cNumSeq)
	
	If SD3->D3_CF == 'RE4'  //Transferencia
		lRet  := .T.
	Endif
	SD3->(DbSkip())
	
Enddo

RestArea(aSD3)
RestArea(aArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ MONTAEML ³ Autor ³ Felipe Geraldo        ³ Data ³ 30.09.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Envia email quando pallet eh enviado para HFI			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ 															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MONTAEML( _cCodEtq , _cCodMoti , _cObservac , _cUsuario , _cDestina, _crua )

Local _aAreaAnt := GetArea()
Local _cEOL     := CHR(13)+CHR(10)	 
Local _cHoraHFI	:= Time()
Local _cMensag  := ""
Local _dDataHFI	:= Date()

//_cMensag := "A etiqueta " + _cCodEtq + " foi transferida para HFI pelo usuário " + _cUsuario + " em " + DtoC(_dDataHFI) + " <br><br>"
// Luiz Cesar - chamado 348789
if alltrim(_cRua)=""
     _cMensag := "A etiqueta " + _cCodEtq + " foi transferida para HFI pelo usuário " + _cUsuario + " em " + DtoC(_dDataHFI) + " <br><br>"
else
     _cMensag := "A etiqueta " + _cCodEtq + " foi transferida da rua " + _cRua + " para HFI pelo usuário " + _cUsuario + " em " + DtoC(_dDataHFI) + " <br><br>"
endif     
_cMensag += "Planta: <br>"
_cMensag += Alltrim(SM0->M0_FILIAL) + "<br><br>"
_cMensag += "Motivo: <br>"
_cMensag += _cCodMoti + "<br><br>"
_cMensag += "Observação: <br>"
_cMensag += _cObservac + "<br><br>"
_cMensag += "--------------------------------------------------------------------------------------------------------<br>"
_cMensag += "Data: " + DtoC(_dDataHFI) + " Hora: " + _cHoraHFI + _cEOL + "<br>"
_cMensag += "Mensagem gerada automaticamente pelo Gerenciador de Mensagens do Protheus <br>"
_cMensag += "--------------------------------------------------------------------------------------------------------<br>"
	
U_EnviaEml( _cDestina , "" , "Pallet Transfeirdo para HFI - " + _cCodEtq , _cMensag , "" , .F. )

RestArea(_aAreaAnt)

Return
