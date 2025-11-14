#include "rwmake.ch"

/*/
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| FUNÇÃO....: MSD2520   | AUTOR.: Fran Consultoria             |DATA.: 09/11/04 ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| DESCRIÇÃO.: Ponto de Entrada apos cancelamento da NF Saida                    ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||                            ÙLTIMAS ALTERAÇÕES                                 ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||  DATA  ||ALTERADO POR||                MOTIVO/DESCRIÇÃO                       ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||21/03/05||Marcos César||Programa originalmente criado pela Fran, mas não está  ||
||        ||            ||contemplando as operações necessarias. Refiz a maioria ||
||        ||            ||das operações.                                         ||
||23/11/05||Felipe      ||Ajustes para exclusao da Nf de venda de consignacao, e ||
||        ||            ||retirado a atualizacao de empenho pois e feita automa- ||
||        ||            ||ticamente pelo sistema								 ||
||13/04/06||Felipe      ||Nao executa qdo F4_NFRET estiver em branco             ||
||05/04/07||Alberto     ||Alteracao no procedimento de exclusao da tabela SDB.   ||
||17/07/07||Marion      ||Projeto CEMA                                           ||
||30/01/08||Valdir      ||Projeto Deposito fechado                               ||
||10/06/08||Luiz Cesar  ||Correcao de saida do ponto de entrada                  ||
||22/10/08||Luiz Cesar  ||Habilitado ponto para Manaus tratamento dep. externo   ||
||15/10/09||Luis Alberto||Correcao do msexecauto do mata240 para utilizar o      ||
||        ||            ||indice 2 (D3_DOC+D3_COD), antes estava utilizando o    ||
||        ||            ||indice 15 (D3_ORIGEM), que gerava erro no estorno do   ||
||        ||            ||movimento.                                             ||
||31/05/11||Luis Alberto||Chamada da funcao EST18E() para estorno do movimento   ||
||        ||            ||na tabela PBW-Movimento material embalagem             ||
||        ||            ||Chamado : 213421 Projeto Controle Mat.Embalagem        ||
||14/06/11||Luis Alberto||Inclusao do parametro CE_FLAGME para controlar se a    ||
||        ||            ||filial vai utilizar o novo procedimento de controle de ||
||        ||            ||material de embalagem.Essa solicitacao foi fetia para  ||
||        ||            ||que o projeto seja implantado primeiro em Cabreuva e   ||
||        ||            ||depois em Ponta Grossa e Aruma.                        ||
||        ||            ||Chamado : 213421 Projeto Controle Mat.Embalagem        ||
||--------||------------||-------------------------------------------------------||
||31/05/12|| Felipe MRC ||Projeto Protheus 11 - Substituicao do SetOrder por     ||
||        ||            ||Nickname										         ||
||--------||------------||-------------------------------------------------------||
||05/11/14|| Felipe MRC ||CHAMADO 308432 - Salva o numero do titulo provisorio no||
||        ||            ||campo PBR_A_BNCC								         ||
||--------||------------||-------------------------------------------------------||
||05/07/17|| Alex Borges||CHAMADO 362811 Protheus 12. Mudança de indice na tabela||
||        ||            ||SDA            								         ||
||--------||------------||-------------------------------------------------------|| 
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
/*/

USER FUNCTION MSD2520()

Local _aVetor    := {}
Local cItem      := ""
Local aCAB       := {}
Local aITENS     := {}
Local nModuloOld
Local cFileLog   := ""
Local cPath      := ""
Local _cUsuar    := cUsername
Local _cChaveOri := ""
Private _cFlagME  := GetMv("CE_FLAGME") //Alberto 14/06/11 - Projeto controle mat.embalagem(parametro que identifica se a rotina sera utilizada na filial)
Private lMsErroAuto := .F.

// Luiz Cesar - 10/06/08
IF alltrim(Funname())="ALUFAT24" .OR. alltrim(Funname())="ALUFAT25" .OR. alltrim(Funname())="ALUFAT26" ;
   .OR. alltrim(Funname())="ALUFAT27" .OR. alltrim(Funname())="ALUFAT28"  .OR. alltrim(Funname())="ALUFAT29"
   return
endif

//Felipe - 05/11/14 - Gera os titulos provisorios que foram apagados na geração do complemento de precos
If SF2->F2_TIPO == "C"
	GeraProv()
EndIf

_cAliasAnt := GetArea()
_AreaSB1   := SB1->(GetArea())
_AreaSDA   := SDA->(GetArea())
_cNunNf    := SD2->D2_DOC
_cSerNf    := SD2->D2_SERIE
_cCodPro   := SD2->D2_COD
_cLocal    := SD2->D2_LOCAL
//_cLocaliz  := SD2->D2_LOCALIZ    //Felipe em 22/11/05
_cLocaliz  := "0001"               //Felipe em 22/11/05
_cItemD2   := SD2->D2_ITEM
_cOpD2     := xFilial("SD3")+_cNunNf+_cSerNf+_cItemD2
_cTesD2    := STRZERO(VAL(SD2->D2_TES) + 500,Len(SD2->D2_TES))
_cNfOri    := SD2->D2_NFORI
_cSerOri   := SD2->D2_SERIORI
_cQtdD2    := SD2->D2_QUANT
_nCusto1   := SD2->D2_CUSTO1
_cTesSD2   := SD2->D2_TES //daniel
_dEmissao  := SD2->D2_EMISSAO
_cOrig   := xFilial()+_cNunNf+_cSerNf+_cItemD2+"  " // CAMPO TAMANHO DE 15

//Utilização de Parametros
_xAlmor := GETMV("MV_X_ALPRO") //(Armazém Padrão)
_xAlmfo := GETMV("MV_X_AL3FO") // (Armazém Terceiro Fornecedor)-51
_xAlmcl := GETMV("MV_X_AL3CL") // (Armazém Terceiro Cliente) -52
_xTmdev := GETMV("MV_X_TMDE") //(Tipo de Movimentação Devolução 3)
_xTmrev := GETMV("MV_X_TMRE") //(Tipo de Movimentação Remessa 3)
_xTmren := GETMV("MV_X_TMRV") //(Tipo de Movimentação Remessa Valorizada)
_xEndter:= GETMV("MV_X_END3") //(Endereço de terceiros -0052)
_xTmden := GETMV("MV_X_TMNV")  //(Tipo de Movimentação de Sucata - Nao valorizado) -009.

// Nao pode utilizar Lote
SB1->(DbSetOrder(1))
SB1->(DbSeek(xFilial("SB1")+_cCodPro))
IF SB1->B1_RASTRO $ "L/S"
	ALERT("Produto com rastro, não sera feita rotina de transferencia para armazem de terceiros")
	RestArea(_AreaSB1)
	return
Endif

IF VAL(SUBSTR(_cTesSD2,1,1)) < 4
	_cTesSD2 := _cTesD2 //No acd, ele utiliza numeracao de tes diferente
ENDIF
_areaSC5:=(SC5->(GetArea()))

DbSelectArea("SC5")
DbSetOrder(1)
DbSeek(xFilial()+SD2->D2_PEDIDO)
IF !EMPTY(C5_DEPOSIT) .or. _cTesSD2 == "668" .or. _cTesSD2 == "667"  //A TES ESTA FIXADA NO PROGRAMA CRFAT001.
	_cAlmox := C5_DEPOSIT
	if EMPTY(_cAlmox)
		_cAlmox := "08"
	endif
	_xEndter:= "0008          "
ELSEIF SD2->D2_TIPO $ "B/D"
	_cAlmox := _xAlmfo
ELSE
	_cAlmox := _xAlmcl
ENDIF

RestArea(_areaSC5)

DbSelectArea("SF4")
DbSetOrder(1)
DbSeek(xFilial("SF4")+_cTesSD2) // Daniel
_cPoder := F4_PODER3
_cSiRet := F4_NFRET

//Alberto - 31/05/11 - Projeto Controle Mat.Embalagem 
//1=Nao se aplica;2=Entrada Crown;3=Entrada Crown Saida Cliente;4=Saida Crown Entrada Cliente;5=Saida Crown
If _cFlagME = "S"  //Alberto - 14/06/11 - Projeto controle Mat.Embalagem
	_cCodCli:= SUBSTR(GetMv("CE_CODEMP"),1,6)
	_cLojCli:= SUBSTR(GetMv("CE_CODEMP"),7,2)
	If SF4->F4_A_MOVEM == '2'   
   		U_EST18E("PBW",0,5,SD2->D2_COD,_cCodCli,_cLojCli,SD2->D2_EMISSAO,"E",SD2->D2_SERIE,SD2->D2_DOC)
	Elseif SF4->F4_A_MOVEM == '3'
   		U_EST18E("PBW",0,5,SD2->D2_COD,_cCodCli,_cLojCli,SD2->D2_EMISSAO,"E",SD2->D2_SERIE,SD2->D2_DOC)
	   	U_EST18E("PBW",0,5,SD2->D2_COD,SD2->D2_CLIENTE,SD2->D2_LOJA,SD2->D2_EMISSAO,"S",SD2->D2_SERIE,SD2->D2_DOC)
	Elseif SF4->F4_A_MOVEM == '4'
   		U_EST18E("PBW",0,5,SD2->D2_COD,_cCodCli,_cLojCli,SD2->D2_EMISSAO,"S",SD2->D2_SERIE,SD2->D2_DOC)
	   	U_EST18E("PBW",0,5,SD2->D2_COD,SD2->D2_CLIENTE,SD2->D2_LOJA,SD2->D2_EMISSAO,"E",SD2->D2_SERIE,SD2->D2_DOC)
	Elseif SF4->F4_A_MOVEM == '5'
   		U_EST18E("PBW",0,5,SD2->D2_COD,_cCodCli,_cLojCli,SD2->D2_EMISSAO,"S",SD2->D2_SERIE,SD2->D2_DOC)
	Endif             
Endif

//Alterado por Felipe - 13/04/2006
If _cPoder == "R" .AND. _cSiRet <> " "

	Begin Transaction
	
		If Localiza(_cCodPro)

			//Estorna o enderecamento do almoxarifado fechado:
			lMSErroAuto := .F.

			//Felipe Geraldo - 31/05/12 - Projeto Protheus 11 - Substituicao do SetOrder por Nickname
			SD3->(dbOrderNickName("D3ORIGEM"))					
			_cChaveOri := xFilial("SD3")+SD2->(D2_DOC+D2_SERIE+D2_ITEM)
			If SD3->(DbSeek(xFilial("SD3")+_cChaveOri)) .AND. (SD3->D3_ESTORNO <> "S")

				//SDA->(DbSetOrder(2)) Alex Borges - 05/07/17 - CHAMADO 362811
				SDA->(DbSetOrder(4))
				If SDA->(DbSeek(xFilial("SDA")+SD3->D3_DOC))
					cItem := CRCITEM(.T.,_cCodPro,_cAlmox,SDA->DA_NUMSEQ)
					aCAB  := {	{"DA_PRODUTO",_cCodPro  		, nil},;
								{"DA_LOCAL"  ,_cAlmox           , nil},;
								{"DA_NUMSEQ" ,SDA->DA_NUMSEQ    , nil},; //relacionado ao campo D1_NUMSEQ
								{"DA_DOC"    ,SD3->D3_DOC       , nil}} //Relacionado ao campo F1_DOC ou D1_DOC
			
					aITENS:={{	{"DB_ITEM"   ,cItem             , nil},;
								{"DB_LOCALIZ",_xEndter          , nil},;
								{"DB_QUANT"  ,SD2->D2_QUANT     , nil},;
								{"DB_DATA"   ,dDataBase       	, nil},;
								{"DB_ESTORNO","S"       		, nil}}}
		
					nModuloOld  := nModulo
					nModulo     := 4
					lMSHelpAuto := .T.
					msExecAuto({|x,y,z|mata265(x,y,z)},aCab,aItens,4)// 4=estorno 3=distribuicao
					nModulo := nModuloOld
					lMSHelpAuto := .F.
					If lMsErroAuto
						cFileLog := ""
						cPath    := ""
				
						AutoGrLog("INICIANDO O LOG")
						AutoGrLog("---------------")
						AutoGrLog("DATABASE...........: "+Dtoc(dDataBase))
						AutoGrLog("DATA...............: "+Dtoc(MsDate()))
						AutoGrLog("HORA...............: "+Time())
						AutoGrLog("ENVIRONMENT........: "+GetEnvServer())
						AutoGrLog("PATCH..............: "+GetSrvProfString("Startpath",""))
						AutoGrLog("ROOT...............: "+GetSrvProfString("SourcePath",""))
						AutoGrLog("VERSÃO.............: "+GetVersao())
						AutoGrLog("MÓDULO.............: "+"SIGA"+cModulo)
						AutoGrLog("EMPRESA / FILIAL...: "+SM0->M0_CODIGO+"/"+SM0->M0_CODFIL)
						AutoGrLog("NOME EMPRESA.......: "+Capital(Trim(SM0->M0_NOME)))
						AutoGrLog("NOME FILIAL........: "+Capital(Trim(SM0->M0_FILIAL)))
						AutoGrLog("USUÁRIO............: "+cUsername)
						
						cFileLog := NomeAutoLog()
				
						If cFileLog <> ""
							MostraErro(cPath,cFileLog)
						Endif
						DisarmTransaction()
						Break
					EndIf
				Endif
			Endif
		Endif
		    
		//Estorna a movimentacao de entrada do almoxarifado fechado:
		_aVetor := {}
		lMsErroAuto := .F.

		//Felipe Geraldo - 31/05/12 - Projeto Protheus 11 - Substituicao do SetOrder por Nickname
		SD3->(dbOrderNickName("D3ORIGEM"))		
		_cChaveOri := xFilial("SD3")+SD2->(D2_DOC+D2_SERIE+D2_ITEM)
		If SD3->(DbSeek(xFilial("SD3")+_cChaveOri)) .AND. (SD3->D3_ESTORNO <> "S")
			aVetor:={ 	{"D3_COD" 	, _cCodPro  	, NIL},;
						{"D3_DOC"   , SD3->D3_DOC   , NIL},;
						{"INDEX"    , 2  			, NIL}}  //Alberto - 15/10/09- Alteracao para index 2 
			MSExecAuto({|x,y| Mata240(x,y)},aVetor,5)
			If lMsErroAuto
				cFileLog := ""
				cPath := ""
				
				AutoGrLog("INICIANDO O LOG")
				AutoGrLog("---------------")
				AutoGrLog("DATABASE...........: "+Dtoc(dDataBase))
				AutoGrLog("DATA...............: "+Dtoc(MsDate()))
				AutoGrLog("HORA...............: "+Time())
				AutoGrLog("ENVIRONMENT........: "+GetEnvServer())
				AutoGrLog("PATCH..............: "+GetSrvProfString("Startpath",""))
				AutoGrLog("ROOT...............: "+GetSrvProfString("SourcePath",""))
				AutoGrLog("VERSÃO.............: "+GetVersao())
				AutoGrLog("MÓDULO.............: "+"SIGA"+cModulo)
				AutoGrLog("EMPRESA / FILIAL...: "+SM0->M0_CODIGO+"/"+SM0->M0_CODFIL)
				AutoGrLog("NOME EMPRESA.......: "+Capital(Trim(SM0->M0_NOME)))
				AutoGrLog("NOME FILIAL........: "+Capital(Trim(SM0->M0_FILIAL)))
				AutoGrLog("USUÁRIO............: "+cUsername)
				
				cFileLog := NomeAutoLog()
				
				If cFileLog <> ""
					MostraErro(cPath,cFileLog)
				Endif
				DisarmTransaction()
				Break
			EndIf
		Endif
	
	End Transaction
		
ENDIF

RestArea(_cAliasAnt)

Return

//Funcao auxiliar para retorno do item:
Static Function CRCITEM(lEstorno,cProduto,cAlmox,cNumSeq)

Local cItem     := "0001"
Local cChavPesq := ""

lEstorno := If (lEstorno == nil,.F.,lEstorno)
cChavPesq := xFilial("SDB")+cProduto+cAlmox+cNumSeq

SDB->(dbSetOrder(1))
SDB->(dbSeek(cChavPesq))
While SDB->(!EOF() .and. cChavPesq == SDB->DB_FILIAL+SDB->DB_PRODUTO+SDB->DB_LOCAL+SDB->DB_NUMSEQ)
	If lEstorno .AND. Empty(SDB->DB_ESTORNO)
		cItem := SDB->DB_ITEM
		Exit
	EndIf
	cItem := StrZero(Val(SDB->DB_ITEM)+1,4)
	SDB->(dbSkip())
End

Return cItem

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GeraProv ³ Autor ³ Felipe Geraldo        ³ Data ³ 05/11/14   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera os titulos provisorios que foram deletados na geracao do³±±
±±³          ³ complemento de preco vinculando a um rebate                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GeraProv()

//VARIAVEIS LOCAIS
Local _aAreaAnt := GetArea()
Local _cQuery1  := ""
Local _cQuery2  := ""
Local _cSerNF   := SF2->F2_SERIE
Local _cNumNF   := SF2->F2_DOC
Local _aTitSE1  := {}

//VERIFICA SE O ALIAS ESTA EM USO
If Select("TRBPBR") <> 0 
	TRBPBR->(dbCloseArea())
Endif

//FILTRA OS REBATES UTILIZADOS NO COMPLEMENTO
_cQuery1 := " SELECT PBR.* , PBR.R_E_C_N_O_ PBRREC FROM " + RETSQLNAME("PBR") + " PBR "
_cQuery1 += " WHERE PBR_FILIAL = '" + xFilial("PBR") + "' "
_cQuery1 += " AND PBR_A_NCC = '" + _cSerNF + _cNumNF + "' "
_cQuery1 += " AND PBR.D_E_L_E_T_ = ' ' "
_cQuery1 := ChangeQuery(_cQuery1)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery1),"TRBPBR",.T.,.T.)

//RECRIA OS TITULOS PROVISORIOS
dbSelectArea("TRBPBR")
TRBPBR->(dbGoTop())
While TRBPBR->(!Eof())

	//VERIFICA SE O ALIAS ESTA EM USO
	If Select("TRBSE1") <> 0 
		TRBSE1->(dbCloseArea())
	Endif

	//FILTRA OS TITULOS PROVISORIOS DELETADOS
	_cQuery2 := " SELECT SE1.* , SE1.R_E_C_N_O_ FROM " + RETSQLNAME("SE1") + " SE1 "
	_cQuery2 += " WHERE E1_FILIAL = '" + xFilial("SE1") + "' "
	_cQuery2 += " AND E1_TIPO = 'PR ' "
	_cQuery2 += " AND E1_PREFIXO = '" + SUBSTR(TRBPBR->PBR_A_BNCC,1,3) + "' "
	_cQuery2 += " AND E1_NUM = '" + SUBSTR(TRBPBR->PBR_A_BNCC,4,9) + "' "	
	_cQuery2 += " AND SE1.D_E_L_E_T_ = '*' "
	_cQuery2 += " ORDER BY SE1.R_E_C_N_O_ DESC "
	_cQuery2 := ChangeQuery(_cQuery2)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery2),"TRBSE1",.T.,.T.)
	
	//MONTA ARRAY PARA GERAR O TITULO PROVISORIO COM BASE NO TITULO QUE FOI DELETADO
	dbSelectArea("TRBSE1")
	TRBSE1->(dbGoTop())
	_aTitSE1 :=  {{"E1_FILIAL"	,TRBSE1->E1_FILIAL  ,Nil},;
				  {"E1_PREFIXO" ,TRBSE1->E1_PREFIXO ,Nil},;
				  {"E1_NUM"		,TRBSE1->E1_NUM     ,Nil},;
				  {"E1_PARCELA"	,TRBSE1->E1_PARCELA ,Nil},;
				  {"E1_TIPO"	,TRBSE1->E1_TIPO    ,Nil},;
				  {"E1_NATUREZ"	,TRBSE1->E1_NATUREZ ,Nil},;
				  {"E1_CLIENTE"	,TRBSE1->E1_CLIENTE ,Nil},;
				  {"E1_LOJA"	,TRBSE1->E1_LOJA    ,Nil},;
				  {"E1_EMISSAO"	,STOD(TRBSE1->E1_EMISSAO),Nil},;
				  {"E1_VENCTO"	,STOD(TRBSE1->E1_VENCTO) ,Nil},;
				  {"E1_VALOR"	,TRBSE1->E1_VALOR   ,Nil},;
				  {"E1_MOEDA"	,TRBSE1->E1_MOEDA   ,Nil},;
				  {"E1_TXMOEDA"	,TRBSE1->E1_TXMOEDA ,Nil},;
				  {"E1_HIST"    ,TRBSE1->E1_HIST    ,Nil}}
						
	//GERA O TITULO PROVISORIOA
	MSExecAuto({|x,y| FINA040(x,y)},_aTitSE1,3)
						
	//VERIFICA SE OCORREU ERRO NA GERACAO DO SE1
	If lMsErroAuto
		MostraErro()
		lMsErroAuto := .F.
		Aviso( "Falha T.Provisorio" , "Não foi possível recriar o título provisório do rebate vinculado a NF. Favor solicitar o ajsute manual!!! " , {"Ok"} )
	Else //GRAVA O NUMERO DO TITULO DO REBATE
		dbSelectArea("PBR")
		PBR->(dbGoto(TRBPBR->PBRREC))	
		Reclock("PBR",.F.)
		PBR->PBR_A_NCC  := TRBPBR->PBR_A_BNCC
		PBR->PBR_A_BNCC := ""
		PBR->PBR_A_STAT := "F"
		PBR->(MsUnlock())
	EndIf

	//VERIFICA SE O ALIAS ESTA EM USO
	If Select("TRBSE1") <> 0 
		TRBSE1->(dbCloseArea())
	Endif

	//PROXIMO REBATE UTILIZADO
	dbSelectArea("TRBPBR")
	TRBPBR->(dbSkip())

End

//RESTAURA AREA
RestArea(_aAreaAnt)

Return