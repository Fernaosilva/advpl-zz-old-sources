#INCLUDE "PROTHEUS.CH"

#DEFINE CSSBOTAO	"QPushButton { color: #024670; "+;
	"    border-image: url(rpo:fwstd_btn_nml.png) 3 3 3 3 stretch; "+;
	"    border-top-width: 3px; "+;
	"    border-left-width: 3px; "+;
	"    border-right-width: 3px; "+;
	"    border-bottom-width: 3px }"+;
	"QPushButton:pressed {	color: #FFFFFF; "+;
	"    border-image: url(rpo:fwstd_btn_prd.png) 3 3 3 3 stretch; "+;
	"    border-top-width: 3px; "+;
	"    border-left-width: 3px; "+;
	"    border-right-width: 3px; "+;
	"    border-bottom-width: 3px }"

//--------------------------------------------------------------------
/*/{Protheus.doc} UPDOG
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  21/01/2015
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Main Function UPDOG( cEmpAmb, cFilAmb )
	Local   aSay      := {}
	Local   aButton   := {}
	Local   aMarcadas := {}
	Local   cTitulo   := "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"
	Local   cDesc1    := "Esta rotina tem como função fazer  a atualização  dos dicionários do Sistema ( SX?/SIX )"
	Local   cDesc2    := "Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros"
	Local   cDesc3    := "usuários  ou  jobs utilizando  o sistema.  É EXTREMAMENTE recomendavél  que  se  faça um"
	Local   cDesc4    := "BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização, para que caso "
	Local   cDesc5    := "ocorram eventuais falhas, esse backup possa ser restaurado."
	Local   cDesc6    := ""
	Local   cDesc7    := ""
	Local   lOk       := .F.
	Local   lAuto     := ( cEmpAmb <> NIL .or. cFilAmb <> NIL )
	
	Private oMainWnd  := NIL
	Private oProcess  := NIL
	
	#IFDEF TOP
		TCInternal( 5, "*OFF" ) // Desliga Refresh no Lock do Top
	#ENDIF
	
	__cInterNet := NIL
	__lPYME     := .F.
	
	Set Dele On
	
	// Mensagens de Tela Inicial
	aAdd( aSay, cDesc1 )
	aAdd( aSay, cDesc2 )
	aAdd( aSay, cDesc3 )
	aAdd( aSay, cDesc4 )
	aAdd( aSay, cDesc5 )
	//aAdd( aSay, cDesc6 )
	//aAdd( aSay, cDesc7 )
	
	// Botoes Tela Inicial
	aAdd(  aButton, {  1, .T., { || lOk := .T., FechaBatch() } } )
	aAdd(  aButton, {  2, .T., { || lOk := .F., FechaBatch() } } )
	
	If lAuto
		lOk := .T.
	Else
		FormBatch(  cTitulo,  aSay,  aButton )
	EndIf
	
	If lOk
		If lAuto
			aMarcadas :={{ cEmpAmb, cFilAmb, "" }}
		Else
			aMarcadas := EscEmpresa()
		EndIf
		
		If !Empty( aMarcadas )
			If lAuto .OR. MsgNoYes( "Confirma a atualização dos dicionários ?", cTitulo )
				oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas, lAuto ) }, "Atualizando", "Aguarde, atualizando ...", .F. )
				oProcess:Activate()
				
				If lAuto
					If lOk
						MsgStop( "Atualização Realizada.", "UPDOG" )
					Else
						MsgStop( "Atualização não Realizada.", "UPDOG" )
					EndIf
					dbCloseAll()
				Else
					If lOk
						Final( "Atualização Concluída." )
					Else
						Final( "Atualização não Realizada." )
					EndIf
				EndIf
				
			Else
				MsgStop( "Atualização não Realizada.", "UPDOG" )			
			EndIf			
		Else
			MsgStop( "Atualização não Realizada.", "UPDOG" )			
		EndIf
		
	EndIf
	
Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  21/01/2015
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSTProc( lEnd, aMarcadas, lAuto )
	Local   aInfo     := {}
	Local   aRecnoSM0 := {}
	Local   cAux      := ""
	Local   cFile     := ""
	Local   cFileLog  := ""
	Local   cMask     := "Arquivos Texto" + "(*.TXT)|*.txt|"
	Local   cTCBuild  := "TCGetBuild"
	Local   cTexto    := ""
	Local   cTopBuild := ""
	Local   lOpen     := .F.
	Local   lRet      := .T.
	Local   nI        := 0
	Local   nPos      := 0
	Local   nRecno    := 0
	Local   nX        := 0
	Local   oDlg      := NIL
	Local   oFont     := NIL
	Local   oMemo     := NIL
	
	Private aArqUpd   := {}
	
	If ( lOpen := MyOpenSm0(.T.) )
		
		dbSelectArea( "SM0" )
		dbGoTop()
		
		While !SM0->( EOF() )
			// Só adiciona no aRecnoSM0 se a empresa for diferente
			If aScan( aRecnoSM0, { |x| x[2] == SM0->M0_CODIGO } ) == 0 ;
					.AND. aScan( aMarcadas, { |x| x[1] == SM0->M0_CODIGO } ) > 0
				aAdd( aRecnoSM0, { Recno(), SM0->M0_CODIGO } )
			EndIf
			SM0->( dbSkip() )
		End
		
		SM0->( dbCloseArea() )
		
		If lOpen
			
			For nI := 1 To Len( aRecnoSM0 )
				
				If !( lOpen := MyOpenSm0(.F.) )
					MsgStop( "Atualização da empresa " + aRecnoSM0[nI][2] + " não efetuada." )
					Exit
				EndIf
				
				SM0->( dbGoTo( aRecnoSM0[nI][1] ) )
				
				RpcSetType( 3 )
				RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )
				
				lMsFinalAuto := .F.
				lMsHelpAuto  := .F.
				
				AutoGrLog( Replicate( "-", 128 ) )
				AutoGrLog( Replicate( " ", 128 ) )
				AutoGrLog( "LOG DA ATUALIZAÇÃO DOS DICIONÁRIOS" )
				AutoGrLog( Replicate( " ", 128 ) )
				AutoGrLog( Replicate( "-", 128 ) )
				AutoGrLog( " " )
				AutoGrLog( " Dados Ambiente" )
				AutoGrLog( " --------------------" )
				AutoGrLog( " Empresa / Filial...: " + cEmpAnt + "/" + cFilAnt )
				AutoGrLog( " Nome Empresa.......: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) )
				AutoGrLog( " Nome Filial........: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) )
				AutoGrLog( " DataBase...........: " + DtoC( dDataBase ) )
				AutoGrLog( " Data / Hora Ínicio.: " + DtoC( Date() )  + " / " + Time() )
				AutoGrLog( " Environment........: " + GetEnvServer()  )
				AutoGrLog( " StartPath..........: " + GetSrvProfString( "StartPath", "" ) )
				AutoGrLog( " RootPath...........: " + GetSrvProfString( "RootPath" , "" ) )
				AutoGrLog( " Versão.............: " + GetVersao(.T.) )
				AutoGrLog( " Usuário TOTVS .....: " + __cUserId + " " +  cUserName )
				AutoGrLog( " Computer Name......: " + GetComputerName() )
				
				aInfo   := GetUserInfo()
				If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
					AutoGrLog( " " )
					AutoGrLog( " Dados Thread" )
					AutoGrLog( " --------------------" )
					AutoGrLog( " Usuário da Rede....: " + aInfo[nPos][1] )
					AutoGrLog( " Estação............: " + aInfo[nPos][2] )
					AutoGrLog( " Programa Inicial...: " + aInfo[nPos][5] )
					AutoGrLog( " Environment........: " + aInfo[nPos][6] )
					AutoGrLog( " Conexão............: " + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) ) )
				EndIf
				AutoGrLog( Replicate( "-", 128 ) )
				AutoGrLog( " " )
				
				If !lAuto
					AutoGrLog( Replicate( "-", 128 ) )
					AutoGrLog( "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF )
				EndIf
				
				oProcess:SetRegua1( 8 )				
				/*----------------------------*/
				/*COMPATIBILIZADOR INCREMENTAL*/
				/*----------------------------*/
				
				//*** SE ATENTAR COM OS COMPATIBILIZADORES ANTERIORES ***/
				
				// ********************************************* OBSERVAÇÕES
				// * FAVOR VERIFICAR SE AS VERSÕES ESTÃO NO RPO
				
				// * CASO ALGUM COMPATIBILIZADOR DEPENDA DE ALGUMA ATUALIZAÇÃO ANTERIOR
				//   FAVOR COLOCAR UMA MENSAGEM PARA NÃO ATUALIZAR E FINALIZAR O PROCESSO
				// - EXEMPLO: MsgStop( "Atualização da empresa " + aRecnoSM0[nI][2] + " não efetuada. Executar UPDATE do chamado XXXX ")
				
				If AGRFUNCRPO("UPDOG00001")
					UPDOG00001()
					//Else
					//MsgStop( "Atualização da empresa " + aRecnoSM0[nI][2] + " não efetuada. Executar UPDATE do chamado XXXX ")
					//Exit
				EndIf
				
				If AGRFUNCRPO("UPDOG00002")
					UPDOG00002()
				EndIf
				
				If AGRFUNCRPO("UPDOG00003")
					UPDOG00003()  // Ref. ao chamado TUDBDE
				EndIf
				
				If AGRFUNCRPO("UPDOG00004")
					UPDOG00004()	//CHAMADO TUGJU1
				EndIf
				
				If AGRFUNCRPO("UPDOG00005")
					UPDOG00005()	//CHAMADO TSWRGN
				EndIf
				
				If AGRFUNCRPO("UPDOG00006")
					UPDOG00006()    //CHAMADO TTZXU8
				EndIf
				
				If AGRFUNCRPO("UPDOG00007")
					UPDOG00007()    //CHAMADO TUMPYG
				EndIf
				
				If AGRFUNCRPO("UPDOG00008")
					UPDOG00008()    //CHAMADO TUPHKH - Tabelas: "NKT"
				EndIf
				
				If AGRFUNCRPO("UPDOG00009")
					UPDOG00009()    //CHAMADO TULEYN - Consulta Padrão NNI - refeita
				EndIf
				
				If AGRFUNCRPO("UPDOG00010")
					UPDOG00010()    //CHAMADO TTPYV9 - Tabelas: NNJ e NJK - Campos Novos
				EndIf
				
				If AGRFUNCRPO("UPDOG00011")
					UPDOG00011()    //CHAMADO TSJVAX - Tabelas: NK8 - Ajuste Campos e Gatilhos
				EndIf
				
				If AGRFUNCRPO("UPDOG00012")
					UPDOG00012()    //CHAMADO TRXMET - Tabela: NNX - Ajuste Campos
				EndIf
				
				If AGRFUNCRPO("UPDOG00013")
					UPDOG00013()    //CHAMADO TRXMET - Tabela: NNX - Ajuste Campos
				EndIf
				
				If AGRFUNCRPO("UPDOG00014")
					UPDOG00014()    //CHAMADO TSTVPP - Tabela: NJB - Ajuste Campos
									//CHAMADO TVXRGZ - Ajuste na consulta SXB 
				EndIf
				
				If AGRFUNCRPO("UPDOG00015")
					UPDOG00015()    //CHAMADO TVFSUH - Tabela: NK2 - NK2_CODSAF
				EndIf
				
				If AGRFUNCRPO("UPDOG00016")
					UPDOG00016()    //CHAMADO TRXME8 - Tabela: NKN - NOVA
				EndIf
				
				If AGRFUNCRPO("UPDOG00017")
					UPDOG00017()    //Requisito AGROG01-206 ( Pesagem Util. Bal. Rodoviarias com Conexao Tcp-IP
				EndIf
				
				If AGRFUNCRPO("UPDOG00018")
					UPDOG00018()	//CHAMADO TVKZQO - Tabelas: NNJ - NNK - NJK [Ajustes Campos]
				EndIf
				
				If AGRFUNCRPO("UPDOG00019")
					UPDOG00019()	//CHAMADO TVRUUO - Permitir alterar decimais dos cpos de vrs. unitario do Originação
				EndIf
				
				If AGRFUNCRPO("UPDOG00020")
					UPDOG00020()	//CHAMADO TVWGC2 - Criação dos campos Fornecedor/Cliente e Loja na tabela NKC e indice
				EndIf

				If AGRFUNCRPO("UPDOG00021")
					UPDOG00021()	//CHAMADO TWAXOQ - Ajuste na tabela NJK no campo NJK_PERDES alterando validação
				EndIf
				
				If AGRFUNCRPO("UPDOG00022")
					UPDOG00022()	//CHAMADO XTKUEC - Ajuste na tabela NN0 no campo NN0_CODBCO alterando a consulta para carregar o campo diretamente da memória.
				EndIf
				
				If AGRFUNCRPO("UPDOG00023")
					UPDOG00023()	//PROJETO JATOBÁ  - PROVISAO DE DESPESAS
				EndIf
				
				If AGRFUNCRPO("UPDOG00024")
					UPDOG00024()	//PROJETO CALCULO ARMAZENAGEM CARENCIA QUINZENAL - 
				EndIf

				If AGRFUNCRPO("UPDOG00025")
					UPDOG00025()	//MAGRO-497 - Ajustes de campos na tabela NJJ
				EndIf							

				If AGRFUNCRPO("UPDOG00026")
					UPDOG00026()	//MAGRO-1475 - Ajustes de campos na tabela NN7 
				EndIf		
				
				If AGRFUNCRPO("UPDOG00027")
					UPDOG00027()	//MAGRO-1852 - Perguntas OGX010 
				EndIf			
				
				If AGRFUNCRPO("UPDOG00028")
					UPDOG00028()	//MAGRO-2432 - Ajuste de campos na tabela NJB 
				EndIf		
				
				If AGRFUNCRPO("UPDOG00029")
					UPDOG00029()	//DAGROGAP-207 - Criação de novo parâmetro - MV_AGRO001
				EndIf	
								
				If AGRFUNCRPO("UPDOG00030")
					UPDOG00030()	//DAGROGAP-290 - Ajuste de campos na tabela NJB 
				EndIf	

				If AGRFUNCRPO("UPDOG00031")
					UPDOG00031()	//DAGROCOM-184 - Ajuste no campo NJM_TIPO para usado. 
				EndIf		
				
				If AGRFUNCRPO("UPDOG00032")
					UPDOG00032()	//DAGROGAP-382 - Réplica controle de qualidade Origem/Destino 
				EndIf							
				
				If AGRFUNCRPO("UPDOG00033") .And. cPaisLoc == "PAR"
					UPDOG00033()	//DAGROGAP-199 - Romaneio Saída - Gerar Remito
				EndIf
				
				If AGRFUNCRPO("UPDOG00034") .And. cPaisLoc == "PAR"
					UPDOG00034()	//DAGROGAP-422 - Gerar Fatura com base nos Remitos
				EndIf

				If AGRFUNCRPO("U_Uptr1") .And. cPaisLoc == "PAR"
					U_Uptr1()	//traducao
				EndIf
				
				If AGRFUNCRPO("U_Uptr2") .And. cPaisLoc == "PAR"
					Uptr2()	//traducao
				EndIf
				If AGRFUNCRPO("U_Uptr3") .And. cPaisLoc == "PAR"
					U_Uptr3()	//traducao
				EndIf
						
				If AGRFUNCRPO("U_Uptr4") .And. cPaisLoc == "PAR"
					U_Uptr4()	//traducao
				EndIf
						
				If AGRFUNCRPO("U_Uptr5") .And. cPaisLoc == "PAR"
					U_Uptr5()	//traducao
				EndIf
						
				If AGRFUNCRPO("U_Uptr6") .And. cPaisLoc == "PAR"
					U_Uptr6()	//traducao
				EndIf								
				/*----------------------------*/
				RpcClearEnv()
			Next nI
			
			If !lAuto
				
				cTexto := LeLog()
				
				Define Font oFont Name "Mono AS" Size 5, 12
				
				Define MsDialog oDlg Title "Atualização concluida." From 3, 0 to 340, 417 Pixel
				
				@ 5, 5 Get oMemo Var cTexto Memo Size 200, 145 Of oDlg Pixel
				oMemo:bRClicked := { || AllwaysTrue() }
				oMemo:oFont     := oFont
				
				Define SButton From 153, 175 Type  1 Action oDlg:End() Enable Of oDlg Pixel // Apaga
				Define SButton From 153, 145 Type 13 Action ( cFile := cGetFile( cMask, "" ), If( cFile == "", .T., ;
					MemoWrite( cFile, cTexto ) ) ) Enable Of oDlg Pixel
				
				Activate MsDialog oDlg Center
				
			EndIf			
		EndIf		
	Else	
		lRet := .F.		
	EndIf	
Return lRet


//--------------------------------------------------------------------
/*/{Protheus.doc} EscEmpresa
Função genérica para escolha de Empresa, montada pelo SM0

@return aRet Vetor contendo as seleções feitas.
Se não for marcada nenhuma o vetor volta vazio

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function EscEmpresa()
	
	//---------------------------------------------
	// Parâmetro  nTipo
	// 1 - Monta com Todas Empresas/Filiais
	// 2 - Monta só com Empresas
	// 3 - Monta só com Filiais de uma Empresa
	//
	// Parâmetro  aMarcadas
	// Vetor com Empresas/Filiais pré marcadas
	//
	// Parâmetro  cEmpSel
	// Empresa que será usada para montar seleção
	//---------------------------------------------
	Local   aRet      := {}
	Local   aSalvAmb  := GetArea()
	Local   aSalvSM0  := {}
	Local   aVetor    := {}
	Local   cMascEmp  := "??"
	Local   cVar      := ""
	Local   lChk      := .F.
	Local   lOk       := .F.
	Local   lTeveMarc := .F.
	Local   oNo       := LoadBitmap( GetResources(), "LBNO" )
	Local   oOk       := LoadBitmap( GetResources(), "LBOK" )
	Local   oDlg, oChkMar, oLbx, oMascEmp, oSay
	Local   oButDMar, oButInv, oButMarc, oButOk, oButCanc
	
	Local   aMarcadas := {}
		
	If !MyOpenSm0(.F.)
		Return aRet
	EndIf
	
	dbSelectArea( "SM0" )
	aSalvSM0 := SM0->( GetArea() )
	dbSetOrder( 1 )
	dbGoTop()
	
	While !SM0->( EOF() )
		
		If aScan( aVetor, {|x| x[2] == SM0->M0_CODIGO} ) == 0
			aAdd(  aVetor, { aScan( aMarcadas, {|x| x[1] == SM0->M0_CODIGO .and. x[2] == SM0->M0_CODFIL} ) > 0, SM0->M0_CODIGO, SM0->M0_CODFIL, SM0->M0_NOME, SM0->M0_FILIAL } )
		EndIf
		
		dbSkip()
	End
	
	RestArea( aSalvSM0 )
	
	Define MSDialog  oDlg Title "" From 0, 0 To 280, 395 Pixel
	
	oDlg:cToolTip := "Tela para Múltiplas Seleções de Empresas/Filiais"
	
	oDlg:cTitle   := "Selecione a(s) Empresa(s) para Atualização"
	
	@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", "Empresa" Size 178, 095 Of oDlg Pixel
	oLbx:SetArray(  aVetor )
	oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
		aVetor[oLbx:nAt, 2], ;
		aVetor[oLbx:nAt, 4]}}
	oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
	oLbx:cToolTip   :=  oDlg:cTitle
	oLbx:lHScroll   := .F. // NoScroll
	
	@ 112, 10 CheckBox oChkMar Var  lChk Prompt "Todos" Message "Marca / Desmarca"+ CRLF + "Todos" Size 40, 007 Pixel Of oDlg;
		on Click MarcaTodos( lChk, @aVetor, oLbx )
	
	// Marca/Desmarca por mascara
	@ 113, 51 Say   oSay Prompt "Empresa" Size  40, 08 Of oDlg Pixel
	@ 112, 80 MSGet oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
		Message "Máscara Empresa ( ?? )"  Of oDlg
	oSay:cToolTip := oMascEmp:cToolTip
	
	@ 128, 10 Button oButInv    Prompt "&Inverter"  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
		Message "Inverter Seleção" Of oDlg
	oButInv:SetCss( CSSBOTAO )
	@ 128, 50 Button oButMarc   Prompt "&Marcar"    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
		Message "Marcar usando" + CRLF + "máscara ( ?? )"    Of oDlg
	oButMarc:SetCss( CSSBOTAO )
	@ 128, 80 Button oButDMar   Prompt "&Desmarcar" Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
		Message "Desmarcar usando" + CRLF + "máscara ( ?? )" Of oDlg
	oButDMar:SetCss( CSSBOTAO )
	@ 112, 157  Button oButOk   Prompt "Processar"  Size 32, 12 Pixel Action (  RetSelecao( @aRet, aVetor ), oDlg:End()  ) ;
		Message "Confirma a seleção e efetua" + CRLF + "o processamento" Of oDlg
	oButOk:SetCss( CSSBOTAO )
	@ 128, 157  Button oButCanc Prompt "Cancelar"   Size 32, 12 Pixel Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) ;
		Message "Cancela o processamento" + CRLF + "e abandona a aplicação" Of oDlg
	oButCanc:SetCss( CSSBOTAO )
	
	Activate MSDialog  oDlg Center
	
	RestArea( aSalvAmb )
	dbSelectArea( "SM0" )
	dbCloseArea()
	
Return  aRet


//--------------------------------------------------------------------
/*/{Protheus.doc} MarcaTodos
Função auxiliar para marcar/desmarcar todos os ítens do ListBox ativo

@param lMarca  Contéudo para marca .T./.F.
@param aVetor  Vetor do ListBox
@param oLbx    Objeto do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MarcaTodos( lMarca, aVetor, oLbx )
	Local  nI := 0
	
	For nI := 1 To Len( aVetor )
		aVetor[nI][1] := lMarca
	Next nI
	
	oLbx:Refresh()
	
Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} InvSelecao
Função auxiliar para inverter a seleção do ListBox ativo

@param aVetor  Vetor do ListBox
@param oLbx    Objeto do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function InvSelecao( aVetor, oLbx )
	Local  nI := 0
	
	For nI := 1 To Len( aVetor )
		aVetor[nI][1] := !aVetor[nI][1]
	Next nI
	
	oLbx:Refresh()
	
Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} RetSelecao
Função auxiliar que monta o retorno com as seleções

@param aRet    Array que terá o retorno das seleções (é alterado internamente)
@param aVetor  Vetor do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function RetSelecao( aRet, aVetor )
	Local  nI    := 0
	
	aRet := {}
	For nI := 1 To Len( aVetor )
		If aVetor[nI][1]
			aAdd( aRet, { aVetor[nI][2] , aVetor[nI][3], aVetor[nI][2] +  aVetor[nI][3] } )
		EndIf
	Next nI
	
Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} MarcaMas
Função para marcar/desmarcar usando máscaras

@param oLbx     Objeto do ListBox
@param aVetor   Vetor do ListBox
@param cMascEmp Campo com a máscara (???)
@param lMarDes  Marca a ser atribuída .T./.F.

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MarcaMas( oLbx, aVetor, cMascEmp, lMarDes )
	Local cPos1 := SubStr( cMascEmp, 1, 1 )
	Local cPos2 := SubStr( cMascEmp, 2, 1 )
	Local nPos  := oLbx:nAt
	Local nZ    := 0
	
	For nZ := 1 To Len( aVetor )
		If cPos1 == "?" .or. SubStr( aVetor[nZ][2], 1, 1 ) == cPos1
			If cPos2 == "?" .or. SubStr( aVetor[nZ][2], 2, 1 ) == cPos2
				aVetor[nZ][1] := lMarDes
			EndIf
		EndIf
	Next
	
	oLbx:nAt := nPos
	oLbx:Refresh()
	
Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} VerTodos
Função auxiliar para verificar se estão todos marcados ou não

@param aVetor   Vetor do ListBox
@param lChk     Marca do CheckBox do marca todos (referncia)
@param oChkMar  Objeto de CheckBox do marca todos

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function VerTodos( aVetor, lChk, oChkMar )
	Local lTTrue := .T.
	Local nI     := 0
	
	For nI := 1 To Len( aVetor )
		lTTrue := IIf( !aVetor[nI][1], .F., lTTrue )
	Next nI
	
	lChk := IIf( lTTrue, .T., .F. )
	oChkMar:Refresh()
	
Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} MyOpenSM0
Função de processamento abertura do SM0 modo exclusivo

@author TOTVS Protheus
@since  21/01/2015
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MyOpenSM0(lShared)
	
	Local lOpen := .F.
	Local nLoop := 0
	
	For nLoop := 1 To 20
		dbUseArea( .T., , "SIGAMAT.EMP", "SM0", lShared, .F. )
		
		If !Empty( Select( "SM0" ) )
			lOpen := .T.
			dbSetIndex( "SIGAMAT.IND" )
			Exit
		EndIf
		
		Sleep( 500 )
		
	Next nLoop
	
	If !lOpen
		MsgStop( "Não foi possível a abertura da tabela " + ;
			IIf( lShared, "de empresas (SM0).", "de empresas (SM0) de forma exclusiva." ), "ATENÇÃO" )
	EndIf
	
Return lOpen

//--------------------------------------------------------------------
/*/{Protheus.doc} LeLog
Função de leitura do LOG gerado com limitacao de string

@author TOTVS Protheus
@since  21/01/2015
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function LeLog()
	Local cRet  := ""
	Local cFile := NomeAutoLog()
	Local cAux  := ""
	
	FT_FUSE( cFile )
	FT_FGOTOP()
	
	While !FT_FEOF()
		
		cAux := FT_FREADLN()
		
		If Len( cRet ) + Len( cAux ) < 1048000
			cRet += cAux + CRLF
		Else
			cRet += CRLF
			cRet += Replicate( "=" , 128 ) + CRLF
			cRet += "Tamanho de exibição maxima do LOG alcançado." + CRLF
			cRet += "LOG Completo no arquivo " + cFile + CRLF
			cRet += Replicate( "=" , 128 ) + CRLF
			Exit
		EndIf
		
		FT_FSKIP()
	End
	FT_FUSE()
Return cRet
