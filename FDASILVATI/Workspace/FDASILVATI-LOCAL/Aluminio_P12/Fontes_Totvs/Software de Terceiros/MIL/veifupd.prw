// иммммммммкмммммммм╩
// ╨ Versao ╨ 208    ╨
// хммммммммймммммммм╪

#INCLUDE "Protheus.ch"
// X3_USADO
#DEFINE X3_USADO_EMUSO "──────────────═"
#DEFINE X3_USADO_VEI   "─┴───┌─────────" // USADO SOMEMTE NOS MODULOS DE CONCESSIONARIAS (VEICULO/OFICINA/AUTO PECA)
#DEFINE X3_USADO_NAOUSADO "───────────────"

// X3_RESERV
#DEFINE X3_OBRIGATR "а─"		// o campo fica obrigatorio
#DEFINE X3_RESER_NUMERICO "Ьг"	// nao deixa alterar a ordem
#DEFINE X3_RESER "Чю"			// deixa alterar a ordem
#DEFINE X3_RESVEI "ЧA"			// SOMEMTE NOS MODULOS DE CONCESSIONARIAS (VEICULO/OFICINA/AUTO PECA) 
#DEFINE X3_RES	"──"			// nao usado  -  nao deve ser usado junto com o X3_USADO_EMUSO
#DEFINE X3_NAOOBRIGAT " ю" 		// TORNA NAO OBRIGATORIO
#DEFINE X3_ALTOBRIGAT "▓A" 		// TORNA OBRIGATORIO E PERMITE ALTERAR
#DEFINE X3_OBRIGAT_CHK "─" // Campo X3_OBRIGAT(ObrigatСrio) como checkado
#DEFINE X3_RESER_ALTERA_TAM 	"√ю"				// PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS E TAMANHO DO CAMPO

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё  VEIFUPD  Ё Autor Ё Andre Luis Almeida  Ё Data Ё 18/10/10 Ё╠╠
╠╠цддддддддддедддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Atualiza o Dicionario de Dados na Entrada dos Modulos     Ё╠╠
╠╠Ё          Ё  - Veiculos ( VEILOAD )                                   Ё╠╠
╠╠Ё          Ё  - Auto-Pecas ( PECLOAD )                                 Ё╠╠
╠╠Ё          Ё  - Oficina ( OFILOAD )                                    Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function VEIFUPD()

Private cGetVersao := GetVersao(.f.) // "P10", "11", "12", ...

If GetMV("MV_VEICULO") <> "S" .or. cGetVersao >= "12" // Verifica se NAO utiliza os Modulos de Concessionaria ou a versao >= 12
   Return()
Endif   

VEIAtuSX2() // SX2 TABELAS ( NAO PODE EXCLUIR, INCLUIR NOVO OU ALTERAR "X2_CHAVE"/"X2_PATH"/"X2_ARQUIVO" )
VEIAtuSX3() // SX3 CAMPOS  ( NAO PODE EXCLUIR, INCLUIR NOVO OU ALTERAR "X3_ARQUIVO"/"X3_CAMPO"/"X3_TIPO"/"X3_TAMANHO"/"X3_DECIMAL"/"X3_CONTEXT" )
VEIAtuSIX() // SIX INDICES ( NAO PODE EXCLUIR, INCLUIR NOVO OU ALTERAR "INDICE"/"ORDEM"/"CHAVE" )
VEIAtuSX1() // SX1 PERGUNTES
VEIAtuSX5() // SX5 TABELA PADRAO
VEIAtuSX6() // SX6 PARAMETROS
VEIAtuSX7() // SX7 GATILHOS
VEIAtuSXA() // SXA FOLDERS
VEIAtuSXB() // SXB CONSULTA PADRAO
VEIAtuHLP() // HELP de CAMPO e PERGUNTE

Return()

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё VEIAtuSX2 Ё Autor Ё Andre Luis Almeida  Ё Data Ё 18/10/10 Ё╠╠
╠╠цддддддддддедддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Funcao de processamento da gravacao do SX2 TABELAS        Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function VEIAtuSX2()
Local aEstrut := {}
Local aSX2    := {}
Local ni      := 0
Local nj      := 0
aEstrut := {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO","X2_DISPLAY"}
//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё FNC | 0000000000/2010 Ё Autor Ё                     Ё Data Ё   /  /   Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao                                                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//Aadd(aSX2,{'XXX',,,'Nome da Tabela','Nome da Tabela','Nome da Tabela','','E',0,'','XXX_FILIAL+XXX_CODMAR+XXX_MODVEI','S',11,''})

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 004011          Ё Autor Ё Renato Vinicius     Ё Data Ё 03/07/15 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё ATUALIZACAO DE INCENTOVOS/BONUS EM ANTEDIMENTO                        Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

DbSelectArea("SX2")
If DbSeek("VZS")
   If Alltrim(SX2->X2_UNICO) == 'VZS_FILIAL+VZS_CODBON+VZS_NUMATE+VZS_ITETRA'
      RecLock("SX2",.f.)
      SX2->X2_UNICO := 'VZS_FILIAL+VZS_CODBON+VZS_FILATE+VZS_NUMATE+VZS_ITETRA'
      MsUnLock()
   EndIf
EndIf

If len(aSX2) > 0
	For ni := 1 To Len(aSX2)
		If !Empty(aSX2[ni,1])
			If DbSeek(aSX2[ni,1])
				RecLock("SX2",.f.)
				For nj := 1 To Len(aSX2[ni])
					If FieldPos(aEstrut[nj]) > 0 .and. aSX2[ni,nj] # NIL
						FieldPut(FieldPos(aEstrut[nj]),aSX2[ni,nj])
					EndIf
				Next
				MsUnLock()
			EndIf
		EndIf
	Next
EndIf
Return

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё VEIAtuSX3 Ё Autor Ё Andre Luis Almeida  Ё Data Ё 18/10/10 Ё╠╠
╠╠цддддддддддедддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Funcao de processamento da gravacao do SX3 CAMPOS         Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function VEIAtuSX3()
Local aEstrut  := {}
Local aSX3     := {}
Local ni       := 0
Local nj       := 0
Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}

//зддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁPosicoes a serem consideradas na definicao dos camposЁ
//юддддддддддддддддддддддддддддддддддддддддддддддддддддды
// Titulo    = 12 caracteres
// Descricao = 25 caracteres
aEstrut := {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO','X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC','X3_DESCSPA','X3_DESCENG','X3_PICTURE','X3_VALID','X3_USADO','X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё FNC | 0000000000/2010 Ё Autor Ё                     Ё Data Ё   /  /   Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao                                                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//Aadd(aSX3,{'XXX','01','XXX_FILIAL','C',2,,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'N',,,,,,,,,,,'033',,'S',,,'N','N','N',})

DbSelectArea("SX3")
DbSetOrder(2) // ORDEM: CAMPO

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 000680          Ё Autor Ё Andre Luis Almeida  Ё Data Ё 14/02/13 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё  UPCONCES  ->  NAO RETIRAR DO VEIFUPD, MESMO QUE NAS PROXIMAS VERSOES Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek('A1_EST') .and. !('FS_VLCIDEST' $ Alltrim(SX3->X3_VALID))
	Aadd(aSX3,{'SA1',,'A1_EST',,,,,,,,,,,'FS_VLCIDEST(3)',,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("A1_MUN")
	cOrd := strzero(Val(SX3->X3_ORDEM)-1,2)
	If !('FS_VLCIDEST' $ Alltrim(SX3->X3_VALID)) .or. SX3->X3_F3 != ''
		Aadd(aSX3,{'SA1',,'A1_MUN',,,,,,,,,,,'FS_VLCIDEST(3)',,,'',,,,,,,,,,,,,,,,,,,}) //Otavio - retirei o F3 pois eh um campo de descricao. Deve ser utilizada a consulta do A1_IBGE
	EndIf
	If DbSeek('A1_IBGE') .and. !('FS_VLCIDEST' $ Alltrim(SX3->X3_VALID))
		Aadd(aSX3,{'SA1',cOrd,'A1_IBGE','C',11,0,'Cod.IBGE',,,'Codigo do IBGE',,,'@!','FS_VLCIDEST(4).and.(vazio().or.ExistCpo("VAM"))',X3_USADO_EMUSO,'','AM1',1,X3_RESER,,,,,,,,,,,,,,,,,})
	EndIf
EndIf
If DbSeek('A2_EST') .and. !('FS_VLCIDEST' $ Alltrim(SX3->X3_VALID))
	Aadd(aSX3,{'SA2',,'A2_EST',,,,,,,,,,,'FS_VLCIDEST(5)',,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('A2_MUN')
	cOrd := strzero(Val(SX3->X3_ORDEM)-1,2)
	If !('FS_VLCIDEST' $ Alltrim(SX3->X3_VALID)) .or. SX3->X3_F3 != '' //Otavio - retirei o F3 pois eh um campo de descricao. Deve ser utilizada a consulta do A2_IBGE
		Aadd(aSX3,{'SA2',,'A2_MUN',,,,,,,,,,,'FS_VLCIDEST(5)',,,'',,,,,,,,,,,,,,,,,,,})
	EndIf
	If DbSeek('A2_IBGE') .and. !('FS_VLCIDEST' $ Alltrim(SX3->X3_VALID))
		Aadd(aSX3,{'SA2',cOrd,'A2_IBGE','C',11,0,'Cod.IBGE',,,'Codigo do IBGE',,,'@!','FS_VLCIDEST(6).and.(vazio().or.ExistCpo("VAM"))',X3_USADO_EMUSO,'','AM1',1,X3_RESER,,,,,,,,,,,,,,,,,})
	EndIf
EndIf
If DbSeek('B1_CODITE')
	If Alltrim(X3_USADO_EMUSO) <> Alltrim(SX3->X3_USADO) .or. Alltrim(X3_OBRIGATR) <> Alltrim(SX3->X3_OBRIGAT)
		Aadd(aSX3,{'SB1',,'B1_CODITE',,,,,,,,,,,,X3_USADO_EMUSO,,,,X3_RESER,,,,,,,X3_OBRIGATR,,,,,,,,,,,,,,,,})
	EndIf
EndIf
// ддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд

////////////////////////////////
// RODAR SOMENTE NA VERSAO 10 //
////////////////////////////////
If cGetVersao == "P10"

	//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
	//Ё FNC |00000006262/2011 Ё Autor ЁLuis Delorme         Ё Data Ё 25/04/11 Ё
	//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
	//Ё Descricao - Remocao do valid que aponta para o FS_SIMFAI do VEIVM011  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If DbSeek("VV0_CODBCO")
		If "FS_SIMFAI" $ SX3->X3_VALID .or. Alltrim(SX3->X3_ARQUIVO) <> "VV0"
	        Aadd(aSX3,{'VV0',,"VV0_CODBCO",,,,,,,,,,,'Vazio() .or. FG_StrZero("M->VV0_CODBCO",3,.f.) .and. FG_Seek("SA6","M->VV0_CODBCO",1,.f.,"VV0_CODAGE","A6_AGENCIA")',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
		EndIf
	EndIf


	//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
	//Ё FNC | 8891/2011       Ё Autor ЁLuis Delorme         Ё Data Ё 13/04/11 Ё
	//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
	//Ё Descricao - Alterar o relacao do campo chassi para preenchimento	  Ё
	//Ё automatico na rotina de entrada por compra.     					  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If DbSeek("VV1_CHASSI")
		If Empty(SX3->X3_RELACAO)
			Aadd(aSX3,{'VV1',,'VV1_CHASSI',,,,,,,,,,,,,'If(Type("cChassiPre")!="U",cChassiPre,"")'})
		EndIf
	EndIf



	//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
	//Ё FNC |                 Ё Autor ЁRafael Goncalves     Ё Data Ё 27/10/10 Ё
	//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
	//Ё Descricao - alterar valid do campo para nao permitir duplicidade.     Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If DbSeek("VAI_CODUSR")
		If Alltrim(SX3->X3_VALID)=="UsrExist(M->VAI_CODUSR)" .and. FindFunction("OA180_USR")
			Aadd(aSX3,{'VAI',,'VAI_CODUSR',,,,,,,,,,,'UsrExist(M->VAI_CODUSR) .AND. OA180_USR()'})
		EndIf
	EndIf
	//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
	//Ё FNC | xxxxxxxxxxxxxxx Ё Autor ЁRafael Goncalves     Ё Data Ё 27/10/10 Ё
	//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
	//Ё Descricao - Alterar campos para adequacao com o updvei84.             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If DbSeek("VRG_CODMAR")
		If Empty(SX3->X3_PICTURE)
			Aadd(aSX3,{'VRG',,'VRG_CODMAR',,,,,,,,,,'@!S3'})
	    EndIf
	EndIf
	If DbSeek("VRG_MODVEI")
		If Empty(SX3->X3_PICTURE)
			Aadd(aSX3,{'VRG',,'VRG_MODVEI',,,,,,,,,,'@!'})
	    EndIf
	EndIf
	If DbSeek("VV0_AGREGA")
		If Alltrim(SX3->X3_PICTURE)=="@E 999,999.99"
			Aadd(aSX3,{'VV0',,'VV0_AGREGA',,,,,,,,,,'@E 999,999,999.99'})
	    EndIf
	EndIf
	If DbSeek("VEC_CMFIST")
		If Empty(SX3->X3_PICTURE)
			Aadd(aSX3,{'VEC',,'VEC_CMFIST',,,,,,,,,,'@E 99,999,999,999.99'})
	    EndIf
	EndIf
	If DbSeek("VEC_DCLBST")
	   If Empty(SX3->X3_PICTURE)
		  Aadd(aSX3,{'VEC',,'VEC_DCLBST',,,,,,,,,,'@E 99,999,999,999.99'})
	   EndIf
	EndIf
	If DbSeek("VEC_DESACE")
	   If Alltrim(SX3->X3_PICTURE)=="@E 999,999,999.99"
	   	  Aadd(aSX3,{'VEC',,'VEC_DESACE',,,,,,,,,,'@E 99,999,999,999.99'})
	   EndIf
	EndIf
	If DbSeek("VEC_DMFACE")
		If Alltrim(SX3->X3_PICTURE)=="@E 999,999,999.99"
			Aadd(aSX3,{'VEC',,'VEC_DMFACE',,,,,,,,,,'@E 99,999,999,999.99'})
	    EndIf
	EndIf
	If DbSeek("VEC_VALIPI")
		If Alltrim(SX3->X3_PICTURE)=="@E 999,999,999.99"
			Aadd(aSX3,{'VEC',,'VEC_VALIPI',,,,,,,,,,'@E 99,999,999,999.99'})
	    EndIf
	EndIf
	If DbSeek("VEC_VMFDES")
		If Alltrim(SX3->X3_PICTURE)=="@ez 999,999,999.99"
			Aadd(aSX3,{'VEC',,'VEC_VMFDES',,,,,,,,,,'@E 99,999,999,999.99'})
	    EndIf
	EndIf
	If DbSeek("VEC_VMFIPI")
		If Alltrim(SX3->X3_PICTURE)=="@E 999,999,999.99"
			Aadd(aSX3,{'VEC',,'VEC_VMFIPI',,,,,,,,,,'@E 99,999,999,999.99'})
	    EndIf
	EndIf
	If DbSeek("VAS_TACLIQ")
		If Alltrim(SX3->X3_PICTURE)=="@E 999,999,999.99"
			Aadd(aSX3,{'VAS',,'VAS_TACLIQ',,,,,,,,,,'@E 99,999,999,999.99'})
	    EndIf
	EndIf
	If DbSeek("VAS_VLRENT")
		If Alltrim(SX3->X3_PICTURE)=="@E 999,999,999.99"
			Aadd(aSX3,{'VAS',,'VAS_VLRENT',,,,,,,,,,'@E 99,999,999,999.99'})
	    EndIf
	EndIf
	If DbSeek("VAS_VLRTAC")
		If Alltrim(SX3->X3_PICTURE)=="@E 99,999,999,999.99"
			Aadd(aSX3,{'VAS',,'VAS_VLRTAC',,,,,,,,,,'@E 999,999,999.99'})
	    EndIf
	EndIf
	If DbSeek("VV0_VALFPR")
		If Alltrim(SX3->X3_PICTURE)=="@E 999,999.99"
			Aadd(aSX3,{'VV0',,'VV0_VALFPR',,,,,,,,,,'@E 999,999,999.99'})
	    EndIf
	EndIf
	If DbSeek("VV0_JURFPR")
		If Alltrim(SX3->X3_PICTURE)=="@E 9999.999999"
			Aadd(aSX3,{'VV0',,'VV0_JURFPR',,,,,,,,,,'@E 99,999.999999'})
	    EndIf
	EndIf
	If DbSeek("VV0_TACLIQ")
		If Alltrim(SX3->X3_PICTURE)=="@E 999,999,999.99"
			Aadd(aSX3,{'VV0',,'VV0_TACLIQ',,,,,,,,,,'@E 99,999,999,999.99'})
	    EndIf
	EndIf
	If DbSeek("VV0_SUBFIN")
		If Alltrim(SX3->X3_PICTURE)=="@E 99,999"
			Aadd(aSX3,{'VV0',,'VV0_SUBFIN',,,,,,,,,,'@E 99.99'})
	    EndIf
	EndIf
	If DbSeek("VV1_DESADM")
		If Alltrim(SX3->X3_PICTURE)=="@E 999,999,999.99"
			Aadd(aSX3,{'VV1',,'VV1_DESADM',,,,,,,,,,'@E 99,999,999,999.99'})
	    EndIf
	EndIf
	If DbSeek("VV1_DISEIX")
		If Alltrim(SX3->X3_PICTURE)=="@E 99,999"
			Aadd(aSX3,{'VV1',,'VV1_DISEIX',,,,,,,,,,'@E 999,999'})
	    EndIf
	EndIf
	If DbSeek("VV1_MINGER")
		If Alltrim(SX3->X3_PICTURE)=="@E 999,999,999.99"
			Aadd(aSX3,{'VV1',,'VV1_MINGER',,,,,,,,,,'@E 99,999,999,999.99'})
	    EndIf
	EndIf
	If DbSeek("VV1_MINVEN")
		If Alltrim(SX3->X3_PICTURE)=="@E 999,999,999.99"
			Aadd(aSX3,{'VV1',,'VV1_MINVEN',,,,,,,,,,'@E 99,999,999,999.99'})
	    EndIf
	EndIf
	If DbSeek("VO3_PERDES")
		If Alltrim(SX3->X3_PICTURE)=="@E 999.99"
			Aadd(aSX3,{'VO3',,'VO3_PERDES',,,,,,,,,,'@E 999.99'})
	    EndIf
	EndIf
	If DbSeek("VO4_PERDES")
		If Alltrim(SX3->X3_PICTURE)=="@E 999.99"
			Aadd(aSX3,{'VO4',,'VO4_PERDES',,,,,,,,,,'@E 999.99'})
	    EndIf
	EndIf
	If DbSeek("VV1_MNVLVD")
		If Alltrim(SX3->X3_PICTURE)=="@E 999,999"
			Aadd(aSX3,{'VV1',,'VV1_MNVLVD',,,,,,,,,,'@E 999.99'})
	    EndIf
	EndIf
	If DbSeek("VS4_KILROD")
		If Alltrim(SX3->X3_WHEN)=='VOK->VOK_INCTEM=="5"'
			Aadd(aSX3,{'VS4',,'VS4_KILROD',,,,,,,,,,,,,,,,,,,,,,,,,,,,,'VOK->VOK_INCMOB=="5"'})
	    EndIf
	EndIf
	//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
	//Ё FNC | 15087/2010      Ё Autor ЁThiago               Ё Data Ё 17/12/10 Ё
	//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
	//Ё Descricao - Alterar campos para ajustar o valid dos campos.           Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

	If DbSeek("VS3_VBAICM")
	    If Alltrim(SX3->X3_VALID) <> 'MaFisRef("IT_BASEICM","VS300",M->VS3_VBAICM)'
			Aadd(aSX3,{'VS3',,'VS3_VBAICM',,,,,,,,,,,'MaFisRef("IT_BASEICM","VS300",M->VS3_VBAICM)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
		EndIf
	EndIf
	If DbSeek("VS3_ICMCAL")
	    If Alltrim(SX3->X3_VALID) <> 'MaFisRef("IT_VALICM","VS300",M->VS3_ICMCAL)'
			Aadd(aSX3,{'VS3',,'VS3_ICMCAL',,,,,,,,,,,'MaFisRef("IT_VALICM","VS300",M->VS3_ICMCAL)' ,,,,,,,,,,,,,,,,,,,,,,,,,,,,})
		EndIf
	EndIf
	//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддддд©
	//Ё FNC | 29481/2010      Ё Autor ЁThiago               Ё Data Ё 23/12/10   Ё
	//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддддд╢
	//Ё Descricao - Retirado do combo do campo VS1_TIPORC a opcao transferencia.Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If DbSeek("VS1_TIPORC")
		Aadd(aSX3, {'VS1',,'VS1_TIPORC',,,,,,,,,,,,,,,,,,,,,,,,,'1=Orcamento Pecas;2=Orcamento Oficina','1=Orcamento Pecas;2=Orcamento Oficina','1=Orcamento Pecas;2=Orcamento Oficina',,,,,,,,,,,,})
	EndIf

	//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддддд©
	//Ё FNC | 20600/2010      Ё Autor ЁThiago               Ё Data Ё 11/01/11   Ё
	//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддддд╢
	//Ё Descricao - Alterado validacao dos campos VAZ_CODCLI e VAZ_LOJCLI.      Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If DbSeek("VAZ_CODCLI")
	    If Alltrim(SX3->X3_VALID) <> 'FG_Seek("SA1","M->VAZ_CODCLI",1,.f.,)'
		   Aadd(aSX3,{'VAZ',,'VAZ_CODCLI',,,,,,,,,,,'FG_Seek("SA1","M->VAZ_CODCLI",1,.f.,)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
		EndIf
	EndIf
	If DbSeek("VAZ_LOJCLI")
	    If Alltrim(SX3->X3_VALID) <> 'FG_Seek("SA1","M->VAZ_CODCLI+M->VAZ_LOJCLI",1,.f.,"VAZ_NOMCLI","A1_NREDUZ")'
			Aadd(aSX3,{'VAZ',,'VAZ_LOJCLI',,,,,,,,,,,'FG_Seek("SA1","M->VAZ_CODCLI+M->VAZ_LOJCLI",1,.f.,"VAZ_NOMCLI","A1_NREDUZ")',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
		EndIf
	EndIf

	//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддддд©
	//Ё FNC | 1718/2011       Ё Autor ЁOtavio               Ё Data Ё 07/02/11   Ё
	//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддддд╢
	//Ё Descricao - Alterado o campo VSO_OBSERV de Visualizar para Alterar.     Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If DbSeek("VSO_OBSERV")
	    If Alltrim(SX3->X3_VISUAL) == 'V'
		   Aadd(aSX3,{'VSO',,'VSO_OBSERV',,,,,,,,,,,,,,,,,,,,,'A',,,,,,,,,,,,,,,,,,})
		EndIf
	EndIf

	//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддддддддддддд©
	//Ё FNC | 3706/2011       Ё Autor ЁThiago               Ё Data Ё 22/02/11              Ё
	//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддддддддддддд╢
	//Ё Descricao - Alterado F3 do campo VAW_CODSER e VAW_CODAVA para Nao Usado para Usado Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If DbSeek("VAW_CODSER")
	    If Alltrim(SX3->X3_F3) <> "VO6MGR"
			Aadd(aSX3,{'VAW',,'VAW_CODSER',,,,,,,,,,,,,,'VO6MGR',,,,,,,,,,,,,,,,,,,,,,,,,})
	    EndIf
	EndIf
	If DbSeek("VAW_CODAVA")
	    If Alltrim(SX3->X3_USADO) <> X3_USADO_NAOUSADO
			Aadd(aSX3,{'VAW',,'VAW_CODAVA',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
	    EndIf
	EndIf
	If DbSeek("VVF_FORPAG")
	    If Alltrim(SX3->X3_TITULO) <> 'Cond.Pgto'
			Aadd(aSX3,{'VVF',,'VVF_FORPAG',,,,'Cond.Pgto','Cond.Pgto','Cond.Pgto',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,})
	    EndIf
	    If Alltrim(SX3->X3_DESCRIC) <> 'Condicao Pagamento'
			Aadd(aSX3,{'VVF',,'VVF_FORPAG',,,,,,,'Condicao Pagamento','Condicao Pagamento','Condicao Pagamento',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,})
	    EndIf
	EndIf
	If DbSeek("VOX_DESTPS")
	   If Alltrim(SX3->X3_RELACAO) <> 'If(!Inclui .and. Empty(M->VOX_TIPSER),Posicione("VOK",1,xFilial("VOK")+VOX->VOX_TIPSER,"VOK_DESSER"),"")'
		   Aadd(aSX3,{'VOX',,'VOX_DESTPS',,,,,,,,,,,,,'If(!Inclui .and. Empty(M->VOX_TIPSER),Posicione("VOK",1,xFilial("VOK")+VOX->VOX_TIPSER,"VOK_DESSER"),"")',,,,,,,,,,,,,,,,,,,,,,,,,,})
	   EndIf
	EndIf

	//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддддд©
	//Ё FNC | 8829/2011       Ё Autor ЁOtavio               Ё Data Ё 12/04/11   Ё
	//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддддд╢
	//Ё Descricao - Corrige o inicializador do browse do campo VV1_DESCFX.	    Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If DbSeek("VV1_DESCFX")
	    If Alltrim(SX3->X3_INIBRW) <> 'POSICIONE("VVC",1,xFilial("VVC")+VV1->VV1_CODMAR+VV1->VV1_CORFXA,"VVC_DESCRI")'
		   Aadd(aSX3,{'VV1',,'VV1_DESCFX',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'POSICIONE("VVC",1,xFilial("VVC")+VV1->VV1_CODMAR+VV1->VV1_CORFXA,"VVC_DESCRI")',,,,,,,,,})
		EndIf
	EndIf

	//здддддбдддддддддддддддддддддддддбдддддддбддддддддддддддддддбдддддбдддддддд©
	//Ё FNC |INT-VEIXA018 BROWSE ATENDЁ Autor ЁAndre Luis AlmeidaЁ DataЁ05/05/11Ё
	//цдддддадддддддддддддддддддддддддадддддддаддддддддддддддддддадддддадддддддд╢
	//Ё Descricao - Alteracao do Inicializador Browse do campo VV9_TIPATD       Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If DbSeek("VV9_TIPATD")
		If Alltrim(SX3->X3_INIBRW) <> 'FGX_STAVV0(VV9->VV9_FILIAL,VV9->VV9_NUMATE)'
			Aadd(aSX3,{'VV9',,'VV9_TIPATD',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'FGX_STAVV0(VV9->VV9_FILIAL,VV9->VV9_NUMATE)',,,,,,,,,})
		EndIf
	EndIf

	//здддддбдддддддддддддддддддддддддбдддддддбддддддддддддддддддбдддддбдддддддд©
	//Ё FNC |00000009494/2011         Ё Autor ЁOtavio Favarelli  Ё DataЁ06/05/11Ё
	//цдддддадддддддддддддддддддддддддадддддддаддддддддддддддддддадддддадддддддд╢
	//Ё Descricao - Alteracao do Valid do campo VSL_CODGRU.                     Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If DbSeek("VSL_CODGRU")
		If Alltrim(SX3->X3_VALID) <> 'FG_Seek("VSK","VE1->VE1_CODMAR+M->VSL_CODGRU",1,.f.,"VSL_DESGRU","VSK_DESGRU") .and. FG_EK("VSL")'
			Aadd(aSX3,{'VSL',,'VSL_CODGRU',,,,,,,,,,,'FG_Seek("VSK","VE1->VE1_CODMAR+M->VSL_CODGRU",1,.f.,"VSL_DESGRU","VSK_DESGRU") .and. FG_EK("VSL")',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
		EndIf
	EndIf

	//здддддбддддддддддддддддддддддддддддддддддддддддбдддддддбддддддддддддддддддбдддддбдддддддд©
	//Ё FNC |00000012296/2011                        Ё Autor ЁManoel            Ё DataЁ24/05/11Ё
	//цдддддаддддддддддддддддддддддддддддддддддддддддадддддддаддддддддддддддддддадддддадддддддд╢
	//Ё Descricao - Alteracao no relacao e inibrw do SX3    			                           Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If DbSeek("VE4_DESMAR")
		If Alltrim(SX3->X3_RELACAO) <> 'If(!Inclui,Posicione("VE1",1,xFilial("VE1")+VE4->VE4_PREFAB,"VE1_DESMAR"),"")'
			Aadd(aSX3,{'VE4',,'VE4_DESMAR',,,,,,,,,,,,,'If(!Inclui,Posicione("VE1",1,xFilial("VE1")+VE4->VE4_PREFAB,"VE1_DESMAR"),"")',,,,,,,,,,,,,,,,,'Posicione("VE1",1,xFilial("VE1")+VE4->VE4_PREFAB,"VE1_DESMAR")',,,,,,,,,})
		EndIf
	EndIf

	//здддддбддддддддддддддддддддддддддддддддддддддддддддбдддддддбддддддддддддддддддбдддддбдддддддд©
	//Ё FNC | NAO EXISTE FNC/CI                          Ё Autor Ё Andre Luis       Ё DataЁ07/06/11Ё
	//цдддддаддддддддддддддддддддддддддддддддддддддддддддадддддддаддддддддддддддддддадддддадддддддд╢
	//Ё Descricao - Estava errado o inicializador do campo 'VS3_CODSIT' UPDOFIFN (00000003953/2011)Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If DbSeek("VS3_CODSIT")
		If Alltrim(SX3->X3_RELACAO) == '01'
			Aadd(aSX3,{'VS3',,'VS3_CODSIT',,,,,,,,,,,,,'"01"',,,,,,,,,,,,,,,,,,,,,,,,,,})
		EndIf
	EndIf

	//здддддбддддддддддддддддддддддддддддддддддддддддддддбдддддддбддддддддддддддддддбдддддбдддддддд©
	//Ё FNC |FNC/CI 00000018330/2011                     Ё Autor Ё Andre Luis       Ё DataЁ23/08/11Ё
	//цдддддаддддддддддддддддддддддддддддддддддддддддддддадддддддаддддддддддддддддддадддддадддддддд╢
	//Ё Descricao - Estava dentro do VEIVA610 - Avaliacao de Veiculo Usado                         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If DbSeek("VAZ_CODIGO")
		If Alltrim(SX3->X3_RELACAO) == 'GetSXENum("VAZ","VAZ_CODIGO")' .OR. alltrim(SX3->X3_ORDEM) == "02"
			RecLock("SX3",.f.)
			SX3->X3_RELACAO := ""
			SX3->X3_ORDEM := "04"
			MsUnlock()
		EndIf
	EndIf
	If DbSeek("VAZ_CHASSI")
		If Alltrim(SX3->X3_ORDEM) == "04"
			RecLock("SX3",.f.)
			SX3->X3_ORDEM := "02"
			MsUnlock()
		EndIf
	EndIf
	If (cPaisLoc == "BRA")
		If DbSeek("VAZ_PLAVEI")
			If AllTrim(SX3->X3_PICTURE) <> "@R! AAA-9999"
				RecLock("SX3",.f.)
				SX3->X3_PICTURE := "@R! AAA-9999"
				MsUnlock()
			EndIf
		EndIf
	EndIf
	If DbSeek("VAZ_FILENT")
		If SX3->X3_VISUAL <> "V"
			RecLock("SX3",.f.)
			SX3->X3_VISUAL := "V" // Visual ( nao altera )
			MsUnlock()
		EndIf
	EndIf

	//здддддбддддддддддддддддддддддддддддддддддддддддддддбдддддддбддддддддддддддддддбдддддбдддддддд©
	//Ё FNC |FNC/CI 00000020117/2011                     Ё Autor Ё Thiago           Ё DataЁ25/08/11Ё
	//цдддддаддддддддддддддддддддддддддддддддддддддддддддадддддддаддддддддддддддддддадддддадддддддд╢
	//Ё Descricao - Retirado alteracoes no sx3 do fonte						                       Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If DbSeek("VG8_KILGAR")
		If Alltrim(SX3->X3_TITULO) <> "KM/Hora"
			RecLock("SX3", .F. )
			SX3->X3_TITULO := "KM/Hora"
			MsUnlock()
		EndIf
	EndIf
	If DbSeek("VG8_ANORRC")
		If SX3->X3_BROWSE <> "S"
			RecLock("SX3", .F. )
			SX3->X3_BROWSE := "S"
			MsUnlock()
		EndIf
	EndIf
	If DbSeek("VG8_NUMRRC")
		If SX3->X3_BROWSE <> "S"
			RecLock("SX3", .F. )
			SX3->X3_BROWSE := "S"
			MsUnlock()
		EndIf
	EndIf
	If DbSeek("VG6_DESITE")
	   If Alltrim(SX3->X3_RELACAO) <> 'If(!Inclui,Posicione("SB1",7,xFilial("SB1")+VG6->VG6_GRUITE+VG6->VG6_CODITE,"B1_DESC"),"")'
			RecLock("SX3", .F. )
			SX3->X3_RELACAO := 'If(!Inclui,Posicione("SB1",7,xFilial("SB1")+VG6->VG6_GRUITE+VG6->VG6_CODITE,"B1_DESC"),"")'
			SX3->X3_INIBRW  := 'Posicione("SB1",7,xFilial("SB1")+VG6->VG6_GRUITE+VG6->VG6_CODITE,"B1_DESC")'
			MsUnlock()
		EndIf
	EndIf
	If DbSeek("VG6_DESSER")
	    If 	Alltrim(SX3->X3_RELACAO) <> 'If(!Inclui,Posicione("VO6",2,xFilial("VO6")+VG6->VG6_CODMAR+VG6->VG6_CODSER,"VO6_DESSER"),"")'
			RecLock("SX3", .F. )
			SX3->X3_RELACAO := 'If(!Inclui,Posicione("VO6",2,xFilial("VO6")+VG6->VG6_CODMAR+VG6->VG6_CODSER,"VO6_DESSER"),"")'
			SX3->X3_INIBRW  := 'Posicione("VO6",2,xFilial("VO6")+VO1->VO1_CODMAR+VG6->VG6_CODSER,"VO6_DESSER")'
			MsUnlock()
		EndIf
	EndIf
	If DbSeek("VG8_NUMOSV")
	    If Alltrim(SX3->X3_F3) <> 'VO1'
			RecLock("SX3", .F. )
			SX3->X3_F3 := 'VO1'
			MsUnlock()
		EndIf
	EndIf
	If DbSeek("VG6_NUMRRC")
	    If Alltrim(SX3->X3_VALID) <> 'FG_Strzero("M->VG6_NUMRRC",7,.F.).and. IIF(FUNNAME()=="OFIGM060()",M->VG6_NUMRRC==VG4->VG4_NUMERO,NaoVazio())'
			RecLock("SX3", .F. )
			SX3->X3_VALID := 'FG_Strzero("M->VG6_NUMRRC",7,.F.).and. IIF(FUNNAME()=="OFIGM060()",M->VG6_NUMRRC==VG4->VG4_NUMERO,NaoVazio())'
			MsUnlock()
		EndIf
	EndIf

	//здддддбддддддддддддддддддддддддддддддддддддддддддддбдддддддбддддддддддддддддддбдддддбдддддддд©
	//Ё FNC |FNC/CI 00000021391/11-1                     Ё Autor Ё Andre            Ё DataЁ31/08/11Ё
	//цдддддаддддддддддддддддддддддддддддддддддддддддддддадддддддаддддддддддддддддддадддддадддддддд╢
	//Ё Descricao - Retirado alteracoes no sx3 do fonte						                       Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	////////   Manoel  28/01/2010 - Alterar o VALID do VAS_CUSREC   ///////////////////////////////////////////////
	If DbSeek("VAS_CUSREC")
		If alltrim(SX3->X3_TITULO) == 'Custo receb.'
			reclock("SX3",.f.)
			SX3->X3_TITULO  := '%'+SX3->X3_TITULO
			SX3->X3_TITSPA  := '%'+SX3->X3_TITSPA
			SX3->X3_TITENG  := '%'+SX3->X3_TITENG
			SX3->X3_DESCRIC := '% '+SX3->X3_DESCRIC
			SX3->X3_TITSPA  := '% '+SX3->X3_DESCSPA
			SX3->X3_TITENG  := '% '+SX3->X3_DESCENG
			msunlock()
		EndIf
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁAltearado When dos campos para nao permitir alteralos.Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If DbSeek("VAR_CODBCO")
		If Empty(SX3->X3_WHEN)
			reclock("SX3",.f.)
			SX3->X3_WHEN  := 'INCLUI'
			msunlock()
		EndIf
	EndIf
	If DbSeek("VAR_CODIGO")
		If Empty(SX3->X3_WHEN)
			reclock("SX3",.f.)
			SX3->X3_WHEN  := 'INCLUI'
			msunlock()
		EndIf
	EndIf
	If DbSeek("VAR_TIPTAB")
		If Empty(SX3->X3_WHEN)
			reclock("SX3",.f.)
			SX3->X3_WHEN  := 'INCLUI'
			msunlock()
		EndIf
	EndIf
	////////   Otavio  10/02/2010 - Alterar o X3_VISUAL do campo VAR_DESCOD   /////////////////////////////////////
	If DbSeek("VAR_DESCOD")
		If SX3->X3_VISUAL != 'A'
			reclock("SX3",.f.)
			SX3->X3_VISUAL  := 'A'
			msunlock()
		EndIf
	EndIf

	//здддддбддддддддддддддддддддддддддддддддддддддддддддбдддддддбддддддддддддддддддбдддддбдддддддд©
	//Ё FNC |FNC/CI 00000020144/01-1                     Ё Autor Ё Andre            Ё DataЁ06/09/11Ё
	//цдддддаддддддддддддддддддддддддддддддддддддддддддддадддддддаддддддддддддддддддадддддадддддддд╢
	//Ё Descricao - Retirado alteracoes no sx3 do fonte						                       Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	///// Enviado FNC dia 15/05 - Rafael
	If DbSeek("VZ6_CODITE")
		If alltrim(SX3->X3_WHEN) == 'M=>VZ6_TIPORC == "1"'
			reclock("SX3",.f.)
			SX3->X3_WHEN := 'M->VZ6_TIPORC == "1"'
			msunlock()
		EndIf
		If alltrim(SX3->X3_VALID) == 'FS_VERPEC().and.FG_Seek("SB1","M->VZ6_GRUITE+M->VZ6_CODITE",7,.f.)'
			reclock("SX3",.f.)
			SX3->X3_VALID := 'FG_POSSB1("M->VZ6_CODITE","SB1->B1_CODITE", "M->VZ6_GRUITE").and.FS_AATUGRP()'
			msunlock()
		EndIf
	EndIf
	If DbSeek("VZ6_TIPSER")
		If alltrim(SX3->X3_F3) == 'VOK'
			reclock("SX3",.f.)
			SX3->X3_F3 := 'VOK2'
			msunlock()
		EndIf
	EndIf
	If DbSeek("VZ5_MODVEI")
		If alltrim(SX3->X3_TITULO) == 'Marca'
			reclock("SX3",.f.)
			SX3->X3_TITULO := 'Modelo'
			SX3->X3_DESCRIC:= 'Modelo do Veiculo'
			msunlock()
		EndIf
	EndIf
	If DbSeek("VZ5_DATVER")
		If SX3->X3_NIVEL == 0
			reclock("SX3",.f.)
			SX3->X3_NIVEL := 1
			msunlock()
		EndIf
	EndIf
	If DbSeek("VZ6_AGRVLR")
		If Alltrim(SX3->X3_VALID) == 'Pertence("0123")'
			reclock("SX3",.f.)
			SX3->X3_VALID   := 'Pertence("12")'
			SX3->X3_CBOX    := '1=Cortesia;2=Redutor'
			SX3->X3_CBOXSPA := SX3->X3_CBOX
			SX3->X3_CBOXENG := SX3->X3_CBOX
			msunlock()
		EndIf
	EndIf

	//здддддбддддддддддддддддддддддддддддддддддддддддддддбдддддддбддддддддддддддддддбдддддбдддддддд©
	//Ё FNC |INT 000630					                 Ё Autor Ё Thiago           Ё DataЁ30/01/12Ё
	//цдддддаддддддддддддддддддддддддддддддддддддддддддддадддддддаддддддддддддддддддадддддадддддддд╢
	//Ё Descricao - Alteracao no when do campo VE6_ORIREQ.   				                       Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If DbSeek("VE6_ORIREQ")
		If Alltrim(SX3->X3_WHEN) <> 'M->VE6_INDREG $ "023"'
			reclock("SX3",.f.)
			SX3->X3_WHEN := 'M->VE6_INDREG $ "023"'
			msunlock()
		EndIf
	EndIf

Else // VERSAO MAIOR QUE 10

	//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддддд©
	//Ё FNC | 20600/2010      Ё Autor ЁThiago               Ё Data Ё 11/01/11   Ё
	//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддддд╢
	//Ё Descricao - Alterado validacao dos campos VAZ_CODCLI e VAZ_LOJCLI.      Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If DbSeek("VAZ_CODCLI")
	    If Alltrim(SX3->X3_VALID) <> 'FG_Seek("SA1","M->VAZ_CODCLI",1,.f.,)'
		   Aadd(aSX3,{'VAZ',,'VAZ_CODCLI',,,,,,,,,,,'FG_Seek("SA1","M->VAZ_CODCLI",1,.f.,)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
		EndIf
	EndIf
	
	// Chamado 002860 - Altearacao do tamanho do campo memo ...
	If DbSeek("VOO_OBSENF") .and. GetNewPar("MV_ENCHOLD","2") == "1" .AND. SX3->X3_TAMANHO == 70
		RecLock("SX3",.f.)
		SX3->X3_TAMANHO := 47
		MsUnLock()
	EndIf
	//

EndIf

//здддддбддддддддддддддддддддддддддддддддддддддддддддбдддддддбддддддддддддддддддбдддддбдддддддд©
//Ё FNC |FNC/CI                  - Chamado 000839    Ё Autor Ё Luis Delorme     Ё DataЁ08/03/12Ё
//цдддддаддддддддддддддддддддддддддддддддддддддддддддадддддддаддддддддддддддддддадддддадддддддд╢
//Ё Descricao - AlteraГЦo para valdaГЦo de fСrmula contra tipo de tempo                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VS1_FORMUL")
	If "FS_FORMUL" $ alltrim(SX3->X3_VALID)
		reclock("SX3",.f.)
		SX3->X3_VALID := 'Vazio().or.(OX001VLDENC().and.FG_Seek("VEG","M->VS1_FORMUL",,,"VS1_NOMFOR","VEG_DESCRI"))'
		msunlock()
	EndIf
EndIf

//здддддбддддддддддддддддддддддддддддддддддддддддддддбдддддддбддддддддддддддддддбдддддбдддддддд©
//Ё FNC |FNC/CI 00000024796/2011 - Chamado 000334    Ё Autor Ё Thiago           Ё DataЁ15/09/11Ё
//цдддддаддддддддддддддддддддддддддддддддддддддддддддадддддддаддддддддддддддддддадддддадддддддд╢
//Ё Descricao - Retirado funГЦo FG_CKCLINI no X3_RELACAO do campo VO1_CIDPRO.                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VO1_CIDPRO")
	If alltrim(SX3->X3_RELACAO) <> " FS_VLCIDEST(1)[1]"
		reclock("SX3",.f.)
		SX3->X3_RELACAO := 'FS_VLCIDEST(1)[1]'
		msunlock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 000353          Ё Autor Ё Andre Luis Almeida  Ё Data Ё 28/09/11 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Retirado de dentro do fonte OFIOM430                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VS1_TIPORC")
	If Alltrim(SX3->X3_CBOX) <> '1=OrГamento PeГas;2=OrГamento Oficina;3=Transferencia'
		Reclock("SX3",.f.)
			SX3->X3_VALID := 'Pertence("123") .AND. IIF(FUNNAME() $ "OFIXA011,OFIOM350",OX001TPTPO() .AND. OX001VLDENC(),OM110TPTPO())'
			SX3->X3_CBOX  := '1=OrГamento PeГas;2=OrГamento Oficina;3=Transferencia'
		MsUnLock()
	EndIf
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Otavio - 02/10/2009 - FNC 00000024582/2009                   			Ё
//Ё Atualiza o tamanho do campo VE6_DESITE para o mesmo tamanho do B1_DESC. Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("B1_DESC")
	nTamSB1 := SX3->X3_TAMANHO
	If DbSeek("VE6_DESITE")	 .and. (SX3->X3_TAMANHO != nTamSB1)
		RecLock("SX3",.f.)
		SX3->X3_TAMANHO := nTamSB1
		MsUnlock()
	EndIf
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Otavio - 06/10/2009 - FNC 00000017101/2009-01                			Ё
//Ё Atualiza a obrigatoriedade dos campos VE6_ORIREQ e VE6_FORPED.          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VE6_CODITE")
	cUsdVE6 := SX3->X3_USADO
	cRsvVE6 := SX3->X3_RESERV
	If DbSeek("VE6_ORIREQ")	 .and. (SX3->X3_USADO != cUsdVE6 .or. SX3->X3_RESERV != cRsvVE6)
		RecLock("SX3",.f.)
		SX3->X3_USADO 	:= cUsdVE6
		SX3->X3_RESERV 	:= cRsvVE6
		MsUnlock()
	EndIf
	If DbSeek("VE6_FORPED")	 .and. (SX3->X3_USADO != cUsdVE6 .or. SX3->X3_RESERV != cRsvVE6)
		RecLock("SX3",.f.)
		SX3->X3_USADO 	:= cUsdVE6
		SX3->X3_RESERV 	:= cRsvVE6
		MsUnlock()
	EndIf
EndIf


//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 000392          Ё Autor Ё Rubens Takahashi    Ё Data Ё 29/09/11 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Chamada da Consulta de Item Alternativo                               Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VO3_CODITE")
	If Alltrim(SX3->X3_VALID) == 'FG_POSSB1("M->VO3_CODITE","SB1->B1_CODITE","M->VO3_GRUITE").and. FS_OATUGRP().and. FS_VERBLQ3()'
		Reclock("SX3",.f.)
		SX3->X3_VALID := 'OFIOA520C().AND.FG_POSSB1("M->VO3_CODITE","SB1->B1_CODITE","M->VO3_GRUITE").and. FS_OATUGRP().and. FS_VERBLQ3()'
		MsUnLock()
	EndIf
EndIf

//здддддбддддддддддддддддддддддддддддддддддддддддддддбдддддддбддддддддддддддддддбдддддбдддддддд©
//Ё FNC |FNC/CI 00000023233/2011 - Chamado 000345    Ё Autor Ё Manoel           Ё DataЁ13/09/11Ё
//цдддддаддддддддддддддддддддддддддддддддддддддддддддадддддддаддддддддддддддддддадддддадддддддд╢
//Ё Descricao - AlteraГЦo do X3_RELACAO dos campos VV0_OBSERV e VV0_NOMVEN                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VV0_NOMVEN")
	If alltrim(SX3->X3_RELACAO) <> 'If(!Inclui,POSICIONE("SA3",1,xFilial("SA3")+VV0->VV0_CODVEN,"A3_NOME"),"")'
		reclock("SX3",.f.)
		SX3->X3_RELACAO := 'If(!Inclui,POSICIONE("SA3",1,xFilial("SA3")+VV0->VV0_CODVEN,"A3_NOME"),"")'
		msunlock()
	EndIf
EndIf
If DbSeek("VV0_OBSERV")
	If alltrim(SX3->X3_RELACAO) <> 'IF(!INCLUI,E_MSMM(VV0->VV0_OBSMEM,70),"")'
		reclock("SX3",.f.)
		SX3->X3_RELACAO := 'IF(!INCLUI,E_MSMM(VV0->VV0_OBSMEM,70),"")'
		msunlock()
	EndIf
EndIf

//здддддбддддддддддддддддддддддддддддддддддддддддддддбдддддддбддддддддддддддддддбдддддбдддддддд©
//Ё FNC |Chamado 000473 		     			     Ё Autor Ё Thiago           Ё DataЁ24/10/11Ё
//цдддддаддддддддддддддддддддддддддддддддддддддддддддадддддддаддддддддддддддддддадддддадддддддд╢
//Ё Descricao - AlteraГЦo do X3_RELACAO dos campos VV0_CODVEN				                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VV0_CODVEN")
	If alltrim(SX3->X3_RELACAO) <> ''
		reclock("SX3",.f.)
		SX3->X3_RELACAO := ''
		msunlock()
	EndIf
EndIf

//здддддбддддддддддддддддддддддддддддддддддддддддддддбдддддддбддддддддддддддддддбдддддбдддддддд©
//Ё FNC |Chamado 000481 		     			     Ё Autor Ё Thiago           Ё DataЁ11/11/11Ё
//цдддддаддддддддддддддддддддддддддддддддддддддддддддадддддддаддддддддддддддддддадддддадддддддд╢
//Ё Descricao - AlteraГЦo no valid do campo VZZ_CODITE										   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VZZ_CODITE")
	If alltrim(SX3->X3_VALID) <> 'VAZIO() .or. FG_Seek("SB1","M->VZZ_GRUITE+M->VZZ_CODITE",7,.f.,"VZZ_DESITE","B1_DESC") .AND. OF800CODITE()'
		reclock("SX3",.f.)
		SX3->X3_VALID := 'VAZIO() .or. FG_Seek("SB1","M->VZZ_GRUITE+M->VZZ_CODITE",7,.f.,"VZZ_DESITE","B1_DESC") .AND. OF800CODITE()'
		msunlock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 000596          Ё Autor Ё Otavio Favarelli    Ё Data Ё 01/12/11 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Alteracao do X3_INIBRW do campo VV0_NOMCLI.                           Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VV0_NOMCLI")
	If Alltrim(SX3->X3_INIBRW) <> 'BRWNOMEVV0()'
		Reclock("SX3",.f.)
			SX3->X3_INIBRW := 'BRWNOMEVV0()'
		MsUnLock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбддддддддддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 000624          Ё Autor Ё Thiago		               Ё Data Ё 24/02/12 Ё
//цдддддадддддддддддддддддадддддддаддддддддддддддддддддддддддддаддддддадддддддддд╢
//Ё AlteraГЦo da obrigatoriedade dos campos de vendedor e forma de pagto do VPN  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VPN_CODVEN")
	If Alltrim(SX3->X3_RESERV) <> X3_OBRIGATR
		Reclock("SX3",.f.)
			SX3->X3_RESERV := X3_OBRIGATR
		MsUnLock()
	EndIf
EndIf
If DbSeek("VPN_FORPAG")
	If Alltrim(SX3->X3_RESERV) <> X3_OBRIGATR
		Reclock("SX3",.f.)
			SX3->X3_RESERV := X3_OBRIGATR
		MsUnLock()
	EndIf
EndIf
//здддддбдддддддддддддддддбдддддддбддддддддддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 000856          Ё Autor Ё Thiago		               Ё Data Ё 16/03/12 Ё
//цдддддадддддддддддддддддадддддддаддддддддддддддддддддддддддддаддддддадддддддддд╢
//Ё AlteraГЦo para real e alterar do campo VE6_ORIREQ.							 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VE6_ORIREQ")
	If Alltrim(SX3->X3_VISUAL) <> "A" .or. Alltrim(SX3->X3_CONTEXT) <> "R" .or. Alltrim(SX3->X3_WHEN) <> " "
		Reclock("SX3",.f.)
			SX3->X3_VISUAL := "A"
			SX3->X3_CONTEXT := "R"
			SX3->X3_WHEN := " "
		MsUnLock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбддддддддддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 000925          Ё Autor Ё Fabio		               Ё Data Ё 11/04/12 Ё
//цдддддадддддддддддддддддадддддддаддддддддддддддддддддддддддддаддддддадддддддддд╢
//Ё AlteraГУes nos campos                            							 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

If DbSeek("VOI_CODOPE")
	If "["+Alltrim(SX3->X3_PICTURE)+"]" != "["+Alltrim("@!")+"]"
		Aadd(aSX3,{'VOI',,'VOI_CODOPE',,,,,,,,,,'@!'})
    EndIf
EndIf

If DbSeek("VV1_LJPATU")
    If Alltrim(SX3->X3_TITULO) <> 'Lj. Prop. At'
		Aadd(aSX3,{'VV1',,'VV1_LJPATU',,,,'Lj. Prop. At','Lj. Prop. At','Lj. Prop. At',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf

If DbSeek("VV1_RESERV")
	If Alltrim(SX3->X3_RESERV) <> X3_RESER
		Reclock("SX3",.F.)
			SX3->X3_RESERV := X3_RESER
		MsUnLock()
	EndIf
EndIf

If DbSeek("VV0_TPFRET")
	If "["+Alltrim(SX3->X3_PICTURE)+"]" != "["+Alltrim("@!")+"]"
		Aadd(aSX3,{'VV0',,'VV0_TPFRET',,,,,,,,,,'@!'})
    EndIf
EndIf

If DbSeek("VD3_DATMOV")
	If "["+Alltrim(SX3->X3_PICTURE)+"]" != "["+Alltrim('')+"]"
		Aadd(aSX3,{'VD3',,'VD3_DATMOV',,,,,,,,,,''})
    EndIf
EndIf


If DbSeek("VA8_NUMOSV")
	If "["+Alltrim(SX3->X3_PICTURE)+"]" != "["+Alltrim("@!")+"]"
		Aadd(aSX3,{'VA8',,'VA8_NUMOSV',,,,,,,,,,'@!'})
    EndIf
EndIf

If DbSeek("VC1_MOTPNR")
	If "["+Alltrim(SX3->X3_PICTURE)+"]" != "["+Alltrim("@!")+"]"
		Aadd(aSX3,{'VC1',,'VC1_MOTPNR',,,,,,,,,,'@!'})
    EndIf
EndIf

If DbSeek("VV2_COMERC")
	If "["+Alltrim(SX3->X3_RELACAO)+"]" != "["+Alltrim('"1"')+"]"
		Aadd(aSX3,{'VV2',,'VV2_COMERC',,,,,,,,,,,,,'"1"'})
	EndIf
	If "["+Alltrim(SX3->X3_PICTURE)+"]" != "["+Alltrim("@!")+"]"
		Aadd(aSX3,{'VV2',,'VV2_COMERC',,,,,,,,,,'@!',,,,,,,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf

If DbSeek("VO3_CODINC")
	If "["+Alltrim(SX3->X3_PICTURE)+"]" != "["+Alltrim("@!")+"]"
		Aadd(aSX3,{'VO3',,'VO3_CODINC',,,,,,,,,,'@!',,,,,,,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбддддддддддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 000960          Ё Autor Ё Thiago		               Ё Data Ё 24/04/12 Ё
//цдддддадддддддддддддддддадддддддаддддддддддддддддддддддддддддаддддддадддддддддд╢
//Ё AlteraГУes nos campos para obrigatorio             							 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

If DbSeek("VC5_AGEOFI")
	If Alltrim(SX3->X3_RESERV) <> X3_OBRIGATR
		Reclock("SX3",.f.)
			SX3->X3_RESERV := X3_OBRIGATR
		MsUnLock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбддддддддддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 001054          Ё Autor Ё Rubens		               Ё Data Ё 24/05/12 Ё
//цдддддадддддддддддддддддадддддддаддддддддддддддддддддддддддддаддддддадддддддддд╢
//Ё Removida a funcao FS_GETINCON                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If dbSeek("VSL_CODINC")
	If AllTrim(SX3->X3_VALID) == 'Existchav("VSL",M->VSL_CODMAR+M->VSL_CODGRU+M->VSL_CODINC) .and. FG_EK("VSL") .and. FS_GETINCON()' .or. AllTrim(SX3->X3_VALID) == 'Existchav("VSL",M->VSL_CODMAR+M->VSL_CODGRU+M->VSL_CODINC) .and. FS_GETINCON()'
		Aadd(aSX3,{'VSL',,'VSL_CODINC',,,,,,,,,,,'Existchav("VSL",M->VSL_CODMAR+M->VSL_CODGRU+M->VSL_CODINC) .and. FG_EK("VSL")',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддддддддд©
//Ё FNC | 001066          Ё Autor ЁFabio                Ё Data Ё 24/05/11       Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддддддддд╢
//Ё Descricao - CEV - CLIENTES POR REGIAO - Alterar o X3_USADO de campos da VC2 Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

If DbSeek("VC2_TELCEL")
    If Alltrim(SX3->X3_USADO) <> X3_USADO_EMUSO
	   Aadd(aSX3,{'VC2',,'VC2_TELCEL',,,,,,,,,,,,X3_USADO_EMUSO,,,,,,,,,,,,,,,,,,,,,,,,,,,})
	EndIf
EndIf

If DbSeek("VC2_DDDCOM")
    If Alltrim(SX3->X3_USADO) <> X3_USADO_NAOUSADO
		Aadd(aSX3,{'VC2',,'VC2_DDDCOM',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf

If DbSeek("VC2_TELBIP")
    If Alltrim(SX3->X3_USADO) <> X3_USADO_NAOUSADO
		Aadd(aSX3,{'VC2',,'VC2_TELBIP',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf

If DbSeek("VC2_NUMBIP")
    If Alltrim(SX3->X3_USADO) <> X3_USADO_NAOUSADO
		Aadd(aSX3,{'VC2',,'VC2_NUMBIP',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддддддддд©
//Ё FNC | 001091          Ё Autor ЁThiago               Ё Data Ё 13/06/12       Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддддддддд╢
//Ё Descricao - Alteracao na validacao do campo VS4_CODSER.					    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

If DbSeek("VS4_CODSER")
    If Alltrim(SX3->X3_VALID) <> "OX001SERV(VV1->VV1_CODMAR,M->VS4_CODSER) .AND. FG_CHEREV()"
		Aadd(aSX3,{'VS4',,'VS4_CODSER',,,,,,,,,,,"OX001SERV(VV1->VV1_CODMAR,M->VS4_CODSER) .AND. FG_CHEREV()",,,,,,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf
If DbSeek("VS4_GRUSER")
    If Alltrim(SX3->X3_VALID) <> 'OX001GRSER(VV1->VV1_CODMAR,M->VS4_CODSER)'
		Aadd(aSX3,{'VS4',,'VS4_GRUSER',,,,,,,,,,,'OX001GRSER(VV1->VV1_CODMAR,M->VS4_CODSER)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf


//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддддддддд©
//Ё FNC | 001120          Ё Autor ЁThiago               Ё Data Ё 19/06/12       Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддддддддд╢
//Ё Descricao - Alteracao no relacao dos campo VV1_DESMOD e VV1_DESCOR.         Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

If DbSeek("VV1_DESMOD")
    If Alltrim(SX3->X3_RELACAO) == 'if(!Inclui,Posicione("VV2",1,xFilial("VV2")+VV1->VV1_CODMAR+VV1->VV1_MODVEI,"VV2_DESMOD"),"")'
		Aadd(aSX3,{'VV1',,'VV1_DESMOD',,,,,,,,,,,,,'Posicione("VV2",1,xFilial("VV2")+VV1->VV1_CODMAR+VV1->VV1_MODVEI,"VV2_DESMOD")',,,,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf
If DbSeek("VV1_DESCOR")
    If Alltrim(SX3->X3_RELACAO) == 'if(!Inclui,POSICIONE("VVC",1,xFilial("VVC")+VV1->VV1_CODMAR+VV1->VV1_CORVEI,"VVC_DESCRI"),"")'
		Aadd(aSX3,{'VV1',,'VV1_DESCOR',,,,,,,,,,,,,'POSICIONE("VVC",1,xFilial("VVC")+VV1->VV1_CODMAR+VV1->VV1_CORVEI,"VVC_DESCRI")',,,,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf


//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддддддддд©
//Ё FNC | 001263          Ё Autor ЁManoel               Ё Data Ё 01/08/12       Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддддддддд╢
//Ё Descricao - Chamado 001263 - SERVICO CONSULTA CHAVE ELETRONICA NA SEFAZ
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

If DbSeek("VVF_CHVNFE")
    If Alltrim(SX3->X3_VALID) <> "VXVlChvNfe(M->VVF_FORPRO,M->VVF_ESPECIE)"
		Aadd(aSX3,{'VVF',,'VVF_CHVNFE',,,,,,,,,,,"VXVlChvNfe(M->VVF_FORPRO,M->VVF_ESPECIE)",,,,,,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf


///////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 001319          Ё Autor Ё Andre Luis Almeida  Ё Data Ё 20/08/12 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё INCLUSAO DE MAIS UMA OPCAO NO CAMPO VC5_AGEAUT                        Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VC5_AGEAUT")
	If ("["+Alltrim(SX3->X3_CBOX)+"]") == '[0=Sim;1=Nao]'
		Reclock("SX3",.f.)
			SX3->X3_VALID   := 'Pertence("012")' // VALID
			SX3->X3_CBOX    := '0=Sim;1=NЦo;2=Sim se periodicidade preenchida no Cliente' // COMBOBOX
			SX3->X3_CBOXSPA := '0=Sim;1=NЦo;2=Sim se periodicidade preenchida no Cliente' // COMBOBOX
			SX3->X3_CBOXENG := '0=Sim;1=NЦo;2=Sim se periodicidade preenchida no Cliente' // COMBOBOX
		MsUnLock()
	EndIf
EndIf


//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 001337          Ё Autor Ё Andre Luis Almeida  Ё Data Ё 03/09/12 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao: VISUALIZAR VIDEO NO ATENDIMENTO/VENDA DE VEICULOS E PECAS  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VV1_FOTOS ")
	If ("["+Alltrim(SX3->X3_TITULO)+"]") == "[Possui Fotos]"
		Reclock("SX3",.f.)
			SX3->X3_TITULO  := "Fotos/Videos" // Titulo
			SX3->X3_DESCRIC := "Possui Fotos/Videos" // Descricao
		MsUnLock()
		// Alterar HELP aqui dentro para nao alterar a todo momento //
		aHelpPor :=	{"Informe se o Veiculo possui Fotos/Videos","O(s) arquivo(s) deve(m) estar gravado(s)","no caminho informado no parametro","MV_DIRFTGC. Arquivos suportados: PNG,","JPG, MP4, WMV e AVI. Exemplos de Nomes:","Fotos: 'V'+CHAINT+'_*.PNG'","Videos: 'V'+CHAINT+'_*.MP4'"}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVV1_FOTOS ",aHelpPor,aHelpEng,aHelpSpa,.T.)
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 000689          Ё Autor Ё Andre Luis Almeida  Ё Data Ё 18/09/12 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao: TELA DE STATUS DE AGENDAMENTO ( VSO_AGCONF / VO1_HORENT )  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VSO_AGCONF")
	If ("["+Alltrim(SX3->X3_CBOX)+"]") <> "["+"0=NЦo Confirmado;1=Confirmado;2=Confirmado/Concluido"+"]"
		Reclock("SX3",.f.)
	   		SX3->X3_CBOX := "0=NЦo Confirmado;1=Confirmado;2=Confirmado/Concluido"
		MsUnLock()
		If DbSeek("VO1_HORENT")
			Reclock("SX3",.f.)
				SX3->X3_VISUAL := "A"
			MsUnLock()
		EndIf
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 001460          Ё Autor Ё Thiago			    Ё Data Ё 10/10/12 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao: Inclusao da funcao FS_VCATCON no valid do campo VF4_KILROD.Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VF4_KILROD")
    if Alltrim(SX3->X3_VALID) <> "M->VF4_KILROD > 0 .AND. OFM010KIL()"
		Reclock("SX3",.f.)
		SX3->X3_VALID := "M->VF4_KILROD > 0 .AND. OFM010KIL()"
		MsUnLock()
    Endif
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 001494          Ё Autor Ё Thiago			    Ё Data Ё 13/11/12 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao: validacao do campo VEM_ORDPRI.							  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VEM_ORDPRI")
    if Alltrim(SX3->X3_VALID) == "FS_VALVEMORD()"
		Reclock("SX3",.f.)
		SX3->X3_VALID := "OXA017ORD()"
		MsUnLock()
    Endif
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 001536          Ё Autor Ё Manoel			    Ё Data Ё 29/11/12 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao: CAMPO F4_OPEMOV - OBRIGATORIO NO VEIFUPD        			 .Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If SX3->(DbSeek("F4_OPEMOV"))
	If SX3->X3_USADO <> X3_USADO_EMUSO
		Reclock("SX3",.f.)
		SX3->X3_USADO := X3_USADO_EMUSO
		MsUnLock()
	Endif
	If SX3->X3_OBRIGAT <> X3_OBRIGATR
		Reclock("SX3",.f.)
		SX3->X3_OBRIGAT := X3_OBRIGATR
		MsUnLock()
	Endif
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 001459          Ё Autor Ё Thiago			    Ё Data Ё 29/01/13 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao: VERIFICACAO DAS PICTURES DAS PLACAS DE VEICULOS   		 .Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cPict := "@R! AAA-9999"
dbSelectArea("SX3")
dbSetOrder(2)
If DbSeek("VV1_PLAVEI")
	If Alltrim(SX3->X3_PICTURE) <> cPict
		Reclock("SX3",.f.)
		SX3->X3_PICTURE := cPict
		MsUnLock()
    EndIf
EndIf
If DbSeek("VF4_PLAVEI")
	If Alltrim(SX3->X3_PICTURE) <> cPict
		Reclock("SX3",.f.)
		SX3->X3_PICTURE := cPict
		MsUnLock()
    EndIf
EndIf
If DbSeek("VIK_PLAVEI")
	If Alltrim(SX3->X3_PICTURE) <> cPict
		Reclock("SX3",.f.)
		SX3->X3_PICTURE := cPict
		MsUnLock()
    EndIf
EndIf
If DbSeek("VO2_PLAVEI")
	If Alltrim(SX3->X3_PICTURE) <> cPict
		Reclock("SX3",.f.)
		SX3->X3_PICTURE := cPict
		MsUnLock()
    EndIf
EndIf
If DbSeek("VO5_PLAVEI")
	If Alltrim(SX3->X3_PICTURE) <> cPict
		Reclock("SX3",.f.)
		SX3->X3_PICTURE := cPict
		MsUnLock()
    EndIf
EndIf
If DbSeek("VON_PLAVEI")
	If Alltrim(SX3->X3_PICTURE) <> cPict
		Reclock("SX3",.f.)
		SX3->X3_PICTURE := cPict
		MsUnLock()
    EndIf
EndIf
If DbSeek("VPO_PLAVEI")
	If Alltrim(SX3->X3_PICTURE) <> cPict
		Reclock("SX3",.f.)
		SX3->X3_PICTURE := cPict
		MsUnLock()
    EndIf
EndIf
If DbSeek("VS1_PLAVEI")
	If Alltrim(SX3->X3_PICTURE) <> cPict
		Reclock("SX3",.f.)
		SX3->X3_PICTURE := cPict
		MsUnLock()
    EndIf
EndIf
If DbSeek("VVA_PLAVEI")
	If Alltrim(SX3->X3_PICTURE) <> cPict
		Reclock("SX3",.f.)
		SX3->X3_PICTURE := cPict
		MsUnLock()
    EndIf
EndIf
If DbSeek("VO1_PLAVEI")
	If Alltrim(SX3->X3_PICTURE) <> cPict
		Reclock("SX3",.f.)
		SX3->X3_PICTURE := cPict
		MsUnLock()
    EndIf
EndIf
If DbSeek("VC4_PLAVEI")
	If Alltrim(SX3->X3_PICTURE) <> cPict
		Reclock("SX3",.f.)
		SX3->X3_PICTURE := cPict
		MsUnLock()
    EndIf
EndIf
If DbSeek("VJ3_PLAVEI")
	If Alltrim(SX3->X3_PICTURE) <> cPict
		Reclock("SX3",.f.)
		SX3->X3_PICTURE := cPict
		MsUnLock()
    EndIf
EndIf
If DbSeek("VJ4_PLAVEI")
	If Alltrim(SX3->X3_PICTURE) <> cPict
		Reclock("SX3",.f.)
		SX3->X3_PICTURE := cPict
		MsUnLock()
    EndIf
EndIf
If DbSeek("VJ5_PLAVEI")
	If Alltrim(SX3->X3_PICTURE) <> cPict
		Reclock("SX3",.f.)
		SX3->X3_PICTURE := cPict
		MsUnLock()
    EndIf
EndIf
If DbSeek("VSO_PLAVEI")
	If Alltrim(SX3->X3_PICTURE) <> cPict
		Reclock("SX3",.f.)
		SX3->X3_PICTURE := cPict
		MsUnLock()
    EndIf
EndIf
If DbSeek("VV0_PLAVEI")
	If Alltrim(SX3->X3_PICTURE) <> cPict
		Reclock("SX3",.f.)
		SX3->X3_PICTURE := cPict
		MsUnLock()
    EndIf
EndIf
If DbSeek("VA8_PLAVEI")
	If Alltrim(SX3->X3_PICTURE) <> cPict
		Reclock("SX3",.f.)
		SX3->X3_PICTURE := cPict
		MsUnLock()
    EndIf
EndIf
If DbSeek("VIL_PLAVEI")
	If Alltrim(SX3->X3_PICTURE) <> cPict
		Reclock("SX3",.f.)
		SX3->X3_PICTURE := cPict
		MsUnLock()
    EndIf
EndIf
If DbSeek("VSR_PLAVEI")
	If Alltrim(SX3->X3_PICTURE) <> cPict
		Reclock("SX3",.f.)
		SX3->X3_PICTURE := cPict
		MsUnLock()
    EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 001466          Ё Autor Ё Thiago			    Ё Data Ё 31/01/13 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao: Consulta padrao do campo VO5_CATACO.				  		 .Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

If DbSeek("VO5_CATACO")
	If Alltrim(SX3->X3_F3) == "XF2"
		Reclock("SX3",.f.)
		SX3->X3_F3 := "VF2"
		MsUnLock()
    EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 001613          Ё Autor Ё Luis Delorme        Ё Data Ё 30/01/13 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao: REPLACE DA FUNCAO VM000VLD pela VX000VLD   		         .Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

lFuncVX000 := FindFunction("VX000VLD")

if lFuncVX000
	if DBSeek("VVF_CODFOR")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",VX000VLDENC(),VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVF_LOJA")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",VX000VLDENC(),VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVF_FORPAG")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",FG_Seek("SE4","M->VVF_FORPAG",1,.f.,"VVF_DESFPG","E4_DESCRI") .and. VX000VLDENC(),VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVF_TESFRE")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",FG_Seek("SF4","M->VVF_TESFRE",1,.f.) .and. MaAvalTES("E",M->VVF_TESFRE),VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVF_VALMOV")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("NF_TOTAL","VX000",M->VVF_VALMOV),VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVF_TOTSEG")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("NF_SEGURO","VX000",M->VVF_VALSEG),VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVF_DESACE")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("NF_DESPESA","VVG00",M->VVF_DESACE).and.VX000ATUF1(),VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVF_VBAIPI")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("NF_BASEIPI","VX000",M->VVF_VBAIPI),VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVF_VALIPI")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("NF_VALIPI","VX000",M->VVF_VALIPI),VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVF_VBAICM")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("NF_BASEICM","VX000",M->VVF_VBAICM),VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVF_ALIICM")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",.T.,VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVF_TOTICM")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("NF_VALICM","VX000",M->VVF_TOTICM),VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVF_ICMRET")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("NF_VALSOL","VX000",M->VVF_ICMRET),VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVF_CODBCO")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),4)=="VEIX",Vazio().or.FG_StrZero("M->VVF_CODBCO",3,.f.).and.FG_Seek("SA6","M->VVF_CODBCO",1,.f.),VX000VLD())'
			MsUnLock()
		endif
	endif

	if DBSeek("VVG_CODTES")
		if "VM000VLD" $ Alltrim(SX3->X3_VLDUSER)
			Reclock("SX3",.f.)
			SX3->X3_VLDUSER :=''
			MsUnlock()
		Endif
	endif

	if DBSeek("VVG_NUMPED")
		if Alltrim(SX3->X3_VLDUSER) == 'ExistCpo("SC7")'
			Reclock("SX3",.f.)
			SX3->X3_VALID   := 'ExistCpo("SC7")'
			SX3->X3_VLDUSER := ''
			MsUnlock()
		Endif
	endif

	if DBSeek("VVG_VALUNI")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_VALMERC","VVG00",M->VVG_VALUNI),VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVG_VALDES")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_DESCONTO","VVG00",M->VVG_VALDES),VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVG_TOTSEG")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_SEGURO","VVG00",M->VVG_TOTSEG),VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVG_TOTFRE")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_FRETE","VVG00",M->VVG_TOTFRE),VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVG_DESACE")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_DESPESA","VVG00",M->VVG_DESACE),VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVG_VBAIPI")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_BASEIPI","VVG00",M->VVG_VBAIPI),VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVG_ALIIPI")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_ALIQIPI","VVG00",M->VVG_ALIIPI),VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVG_VALIPI")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_VALIPI","VVG00",M->VVG_VALIPI),VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVG_VBAICM")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_BASEICM","VVG00",M->VVG_VBAICM),VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVG_ALIICM")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_ALIQICM","VVG00",M->VVG_ALIICM),VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVG_ICMCOM")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_VALICM","VVG00",M->VVG_ICMCOM),VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVG_VBICRT")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_BASESOL","VVG00",M->VVG_VBICRT),VX000VLD())'
			MsUnLock()
		endif
	endif
	if DBSeek("VVG_ICMRET")
		if "VM000VLD" $ SX3->X3_VALID
			Reclock("SX3",.f.)
			SX3->X3_VALID :='IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_VALSOL","VVG00",M->VVG_ICMRET),VX000VLD())'
			MsUnLock()
		endif
	endif
endif

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 001683          Ё Autor Ё Luis Delorme        Ё Data Ё 25/03/13 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao: REPLACE DOS INICIALIZADORES PADRцO E INIBRW		         .Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
if DBSeek("VVF_NOMFOR")
	if !("VX000BRWNOME" $ SX3->X3_RELACAO)
		Reclock("SX3",.f.)
		SX3->X3_RELACAO :='VX000BRWNOME()'
		MsUnLock()
	endif
	if !("VX000BRWNOME" $ SX3->X3_INIBRW)
		Reclock("SX3",.f.)
		SX3->X3_INIBRW :='VX000BRWNOME()'
		MsUnLock()
	endif
endif

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбдддддддддддддбдддддддбдддддддддддддддддддддд©
//Ё FNC | 24870/2010      Ё Autor ЁOtavio               Ё Data Ё 11/02/11		- versЦo 10			 Ё
//Ё Descricao - Alterado o campo VVD_EXPCPG de Nao Usado para Usado		    						 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддддбдддддддбдддддддддддддд╢
//Ё CI  | 001711          Ё Autor Ё Manoel Filho        Ё Data Ё 29/04/13 		- versЦo 11			 Ё
//Ё Descricao: ERRO NA ROTINA DE INCLUIR DESPESAS/RECEITA EM VEICULOS/EQUIPAMENTOS - VVD_EXPCPG  	.Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддбдддддддбддддддддддддддддддддды
If DbSeek("VVD_EXPCPG")
    If Alltrim(SX3->X3_USADO) <> X3_USADO_EMUSO
	   Aadd(aSX3,{'VVD',,'VVD_EXPCPG',,,,,,,,,,,,X3_USADO_EMUSO,,,,,,,,,,,,,,,,,,,,,,,,,,,})
	EndIf
EndIf


//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддддбдддддддбдддддддддддддд╢
//Ё CI  | 001753          Ё Autor Ё Manoel Filho        Ё Data Ё 13/05/13 - versЦo 10 e VersЦo 11	 Ё
//Ё Descricao: ATUALIZAR FISCAL NO MOMENTO DA ALTERACAO DO TIPOS DE TEMPO NO ORCAMENTO OFICINA   	.Ё
// No SX3 estava chamando funГЦo do OFIOM110 nos campos VS1_TIPTEM e VS1_TIPTSV
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддбдддддддбддддддддддддддддддддды
If DbSeek("VS1_TIPTEM")
	if AllTrim(SX3->X3_VALID) != 'OXTIPTEM100()'
		Reclock("SX3",.f.)
		SX3->X3_VALID :='OXTIPTEM100()'
		MsUnLock()
	EndIf
EndIf

If DbSeek("VS1_TIPTSV")
	if AllTrim(SX3->X3_VALID) != 'OXTIPTEM100()'
		Reclock("SX3",.f.)
		SX3->X3_VALID :='OXTIPTEM100()'
		MsUnLock()
	EndIf
EndIf


//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддддбдддддддбдддддддддддддд╢
//Ё CI  | 001765         Ё Autor Ё Thiago		       Ё Data Ё 17/05/13 - versЦo 10 e VersЦo 11	 Ё
//Ё Descricao: Alteracao na validacao do campo VOW_CODPRO     										.Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддбдддддддбддддддддддддддддддддды

If DbSeek("VOW_CODPRO")
	if AllTrim(SX3->X3_VALID) != 'FG_Seek("VAI","M->VOW_CODPRO",1,.f.,"VOW_NOMPRO","VAI_NOMTEC") .AND. OA090FDEM()'
		Reclock("SX3",.f.)
		SX3->X3_VALID := 'FG_Seek("VAI","M->VOW_CODPRO",1,.f.,"VOW_NOMPRO","VAI_NOMTEC") .AND. OA090FDEM()'
		MsUnLock()
	EndIf
EndIf


//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддддбдддддддбдддддддддддддд╢
//Ё CI  | 001751          Ё Autor Ё Manoel Filho        Ё Data Ё 21/05/13 - versЦo 10 e VersЦo 11	 Ё
//Ё Descricao: Chamado 001751 - SUGERIR QUILOMETRAGEM DA OS NO ORCAMENTO  AlteraГЦo dos X3_VALID do  Ё
//Ё campo VS1_GETKEY-retirada da funГЦo FS_VALINTE() e substituiГЦo da FS_GETCHA pela OX001GETCHA	.Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддбдддддддбддддддддддддддддддддды
If DbSeek("VS1_GETKEY")
	if !AllTrim(SX3->X3_VALID) $ 'If(!Empty(M->VS1_GETKEY),OX001GETCHA(),.t.)'
		Reclock("SX3",.f.)
		SX3->X3_VALID := 'If(!Empty(M->VS1_GETKEY),OX001GETCHA(),.t.)'
		MsUnLock()
	EndIf
EndIf


//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддддбдддддддбдддддддддддддд╢
//Ё CI  | 001769          Ё Autor Ё Thiago              Ё Data Ё 23/05/13 - versЦo 10 e VersЦo 11	 Ё
//Ё Descricao: Alteracao no valid do campo VSA_TIPPAG.												 Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддбдддддддбддддддддддддддддддддды
If DbSeek("VSA_TIPPAG")
	if !AllTrim(SX3->X3_VALID) $ 'EXISTCHAV("VSA") .and. !(M->VSA_TIPPAG $ MVABATIM) .and.(!FG_Seek("SX5","'+"'24'"+'+M->VSA_TIPPAG",1,.f.) .OR. M->VSA_TIPPAG $'+"'R$/CC'"+')'
		Reclock("SX3",.f.)
		SX3->X3_VALID := 'EXISTCHAV("VSA") .and. !(M->VSA_TIPPAG $ MVABATIM) .and.(!FG_Seek("SX5","'+"'24'"+'+M->VSA_TIPPAG",1,.f.) .OR. M->VSA_TIPPAG $'+"'R$/CC'"+')'
		MsUnLock()
	EndIf
EndIf


//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 001815          Ё Autor Ё Andre Luis Almeida  Ё Data Ё 06/06/13 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao: CONSULTA DE ORDEM DE SERVICO                               Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
if DbSeek("VO1_FUNABE") .and. Alltrim(SX3->X3_RELACAO) <> 'If(Inclui,Posicione("VAI",4,xFilial("VAI")+__cUserID,"VAI_CODTEC"),"")'
	Aadd(aSX3,{'VO1',,'VO1_FUNABE',,,,,,,,,,,,,'If(Inclui,Posicione("VAI",4,xFilial("VAI")+__cUserID,"VAI_CODTEC"),"")',,,,,,,,,,,,,,,,,,,,,,,,,,})
endif
If DbSeek("VO1_DESMAR") .and. Alltrim(SX3->X3_RELACAO) <> 'If(!Inclui,Posicione("VE1",1,xFilial("VE1")+VV1->VV1_CODMAR,"VE1_DESMAR"),"")'
	Aadd(aSX3,{'VO1',,'VO1_DESMAR',,,,,,,,,,,,,'If(!Inclui,Posicione("VE1",1,xFilial("VE1")+VV1->VV1_CODMAR,"VE1_DESMAR"),"")',,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
if DbSeek("VO1_ESTPRO") .and. Alltrim(SX3->X3_RELACAO) <> 'If(!Inclui,SA1->A1_EST,"")'
	Aadd(aSX3,{'VO1',,'VO1_ESTPRO',,,,,,,,,,,,,'If(!Inclui,SA1->A1_EST,"")',,,,,,,,,,,,,,,,,,,,,,,,,,})
endif
If DbSeek("VO1_NOMABE") .and. ( Alltrim(SX3->X3_RELACAO) <> 'If(!Inclui,Posicione("VAI",1,xFilial("VAI")+VO1->VO1_FUNABE,"VAI_NOMTEC"),"")' .or. Alltrim(SX3->X3_INIBRW) <> 'Posicione("VAI",1,xFilial("VAI")+VO1->VO1_FUNABE,"VAI_NOMTEC")' )
	Aadd(aSX3,{'VO1',,'VO1_NOMABE',,,,,,,,,,,,,'If(!Inclui,Posicione("VAI",1,xFilial("VAI")+VO1->VO1_FUNABE,"VAI_NOMTEC"),"")',,,,,,,,,,,,,,,,,'Posicione("VAI",1,xFilial("VAI")+VO1->VO1_FUNABE,"VAI_NOMTEC")',,,,,,,,,})
EndIf
If DbSeek("VO1_NOMPRO") .and. ( Alltrim(SX3->X3_RELACAO) <> 'If(!Inclui,Posicione("SA1",1,xFilial("SA1")+VO1->VO1_PROVEI+VO1->VO1_LOJPRO,"A1_NREDUZ"),"")' .or. Alltrim(SX3->X3_INIBRW) <> 'Posicione("SA1",1,xFilial("SA1")+VO1->VO1_PROVEI+VO1->VO1_LOJPRO,"A1_NREDUZ")' )
	Aadd(aSX3,{'VO1',,'VO1_NOMPRO',,,,,,,,,,,,,'If(!Inclui,Posicione("SA1",1,xFilial("SA1")+VO1->VO1_PROVEI+VO1->VO1_LOJPRO,"A1_NREDUZ"),"")',,,,,,,,,,,,,,,,,'Posicione("SA1",1,xFilial("SA1")+VO1->VO1_PROVEI+VO1->VO1_LOJPRO,"A1_NREDUZ")',,,,,,,,,})
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд©
//Ё CI  | 001820          Ё Autor Ё Thiago			    Ё Data Ё 12/06/13    Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд╢
//Ё Descricao: RETIRADO VALID DOS CAMPOS VS3_BICMSB e VS3_VICMSB Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддvддддды
If DbSeek("VS3_BICMSB")
	if AllTrim(SX3->X3_VALID) == 'MaFisRef("IT_BASESOL","VS300",M->VS3_BICMSB)'
		Reclock("SX3",.f.)
		SX3->X3_VALID := ''
		MsUnLock()
	EndIf
EndIf
If DbSeek("VS3_VICMSB")
	if AllTrim(SX3->X3_VALID) == 'MaFisRef("IT_VALSOL","VS300",M->VS3_VICMSB)'
		Reclock("SX3",.f.)
		SX3->X3_VALID := ''
		MsUnLock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддддддд©
//Ё CI  | 001820          Ё Autor Ё Thiago			    Ё Data Ё 13/06/13        Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддддддд╢
//Ё Descricao: Alterar para nao aparecer campo VVF_ALIICM e VVF_ALIIPI no browse.Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддvддддддддды

If DbSeek("VVF_ALIICM")
	if AllTrim(SX3->X3_BROWSE) == 'S'
		Reclock("SX3",.f.)
		SX3->X3_BROWSE := 'N'
		MsUnLock()
	EndIf
EndIf

If DbSeek("VVF_ALIIPI")
	if AllTrim(SX3->X3_BROWSE) == 'S'
		Reclock("SX3",.f.)
		SX3->X3_BROWSE := 'N'
		MsUnLock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд©
//Ё CI  | 001785          Ё Autor Ё Luis Delorme        Ё Data Ё 04/07/13    Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд╢
//Ё Descricao: RETIRADO VALID DOS CAMPOS VS3_BICMSB e VS3_VICMSB             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддvддддды
If DbSeek("VS3_VBAICM")
	if AllTrim(SX3->X3_VALID) == 'MaFisRef("IT_BASEICM","VS300",M->VS3_VBAICM)'
		Reclock("SX3",.f.)
		SX3->X3_VALID := ''
		MsUnLock()
	EndIf
EndIf
If DbSeek("VS3_ICMCAL")
	if AllTrim(SX3->X3_VALID) == 'MaFisRef("IT_VALICM","VS300",M->VS3_ICMCAL)'
		Reclock("SX3",.f.)
		SX3->X3_VALID := ''
		MsUnLock()
	EndIf
EndIf
If DbSeek("VS3_BASPIS")
	if AllTrim(SX3->X3_VALID) == 'MaFisRef("IT_BASEPS2","VS300",M->VS3_BASPIS)'
		Reclock("SX3",.f.)
		SX3->X3_VALID := ''
		MsUnLock()
	EndIf
EndIf
If DbSeek("VS3_BASCOF")
	if AllTrim(SX3->X3_VALID) == 'MaFisRef("IT_BASECF2","VS300",M->VS3_BASCOF)'
		Reclock("SX3",.f.)
		SX3->X3_VALID := ''
		MsUnLock()
	EndIf
EndIf
If DbSeek("VS3_VALPIS")
	if AllTrim(SX3->X3_VALID) == 'MaFisRef("IT_VALPS2","VS300",M->VS3_VALPIS)'
		Reclock("SX3",.f.)
		SX3->X3_VALID := ''
		MsUnLock()
	EndIf
EndIf
If DbSeek("VS3_VALCOF")
	if AllTrim(SX3->X3_VALID) == 'MaFisRef("IT_VALCF2","VS300",M->VS3_VALCOF)'
		Reclock("SX3",.f.)
		SX3->X3_VALID := ''
		MsUnLock()
	EndIf
EndIf
If DbSeek("VS3_ALQPIS")
	if AllTrim(SX3->X3_VALID) == 'MaFisRef("IT_ALIQPS2","VS300",M->VS3_ALQPIS)'
		Reclock("SX3",.f.)
		SX3->X3_VALID := ''
		MsUnLock()
	EndIf
EndIf
If DbSeek("VS3_ALQCOF")
	if AllTrim(SX3->X3_VALID) == 'MaFisRef("IT_ALIQCF2","VS300",M->VS3_ALQCOF)'
		Reclock("SX3",.f.)
		SX3->X3_VALID := ''
		MsUnLock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд©
//Ё CI  | 001894          Ё Autor Ё Manoel              Ё Data Ё 10/07/13    Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд╢
//Ё Descricao: Tratamento do VVG_SITTRI para validaГЦo e gravaГЦo correta    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддvддддды

If DbSeek("VVG_SITTRI")
	if AllTrim(SX3->X3_VALID) <> 'NaoVazio() .And. ExistCpo("SX5","S0"+Left(M->VVG_SITTRI,1))'
		Reclock("SX3",.f.)
		SX3->X3_VALID := 'NaoVazio() .And. ExistCpo("SX5","S0"+Left(M->VVG_SITTRI,1))'
		MsUnLock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд©
//Ё CI  | 001893          Ё Autor Ё Rubens              Ё Data Ё 26/07/13    Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд╢
//Ё Descricao: Bloquear a alteracao do campo VS1_NCLIFT                      Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддvддддды
If DbSeek("VS1_NCLIFT")
	if AllTrim(SX3->X3_WHEN) == '!(FUNNAME()$"OFIXA011,OFIOM350")'
		Reclock("SX3",.f.)
		SX3->X3_WHEN := '!FUNNAME()=="OFIOM350".AND.!"OFIX"$FUNNAME()'
		MsUnLock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд©
//Ё CI  | 001922          Ё Autor Ё Thiago              Ё Data Ё 02/08/13    Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд╢
//Ё Descricao: retirada da funГЦo FG_EK() do X3_VALID do campo VV2_CODMAR.   Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддvддддды
If DbSeek("VV2_CODMAR")
	if AllTrim(SX3->X3_VALID) == 'VA020SEEK(1).and.FG_EK("VV2")'
		Reclock("SX3",.f.)
		SX3->X3_VALID := 'VA020SEEK(1)'
		MsUnLock()
	EndIf
EndIf
If DbSeek("VC3_AQUNOS")
	if AllTrim(SX3->X3_CBOX) == '0=Sim;1=Nao'
		Reclock("SX3",.f.)
		SX3->X3_RELACAO := '"0"'
		SX3->X3_CBOX    := '1=Sim;0=NЦo'
		SX3->X3_CBOXSPA := '1=Si;0=No'
		SX3->X3_CBOXENG := '1=Yes;0=No'
		MsUnLock()
	EndIf
EndIf
//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд©
//Ё CI  | 001943          Ё Autor Ё Thiago              Ё Data Ё 12/08/13    Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд╢
//Ё Descricao: AlteraГЦo do campo CСdigo da Cor no cadastro de VeМculos.     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддvддддды
If DbSeek("VV1_CORVEI")
	if AllTrim(SX3->X3_USADO) <> X3_USADO_EMUSO
		Reclock("SX3",.f.)
		SX3->X3_USADO := X3_USADO_EMUSO
		MsUnLock()
	EndIf
EndIf
//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд©
//Ё CI  | 002137          Ё Autor Ё Thiago              Ё Data Ё 26/11/13    Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд╢
//Ё Descricao: AlteraГЦo do campo CСdigo da Cor para obrigatorio.            Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддvддддды
If DbSeek("VV1_CORVEI")
	if AllTrim(SX3->X3_RESERV) <> X3_OBRIGATR
		Reclock("SX3",.f.)
		SX3->X3_RESERV := X3_OBRIGATR
		MsUnLock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддддддддд©
//Ё Chamado 001965  Ё Autor ЁManoel         		   Ё Data Ё 15/08/13       Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддддддддд╢
//Ё Descricao - Alteracao no X3_VALID e X3_F3 do VV1_LOCPAD
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

////////////////////////////////////
// NAO RODAR SOMENTE NA VERSAO 10 //
////////////////////////////////////
If cGetVersao <> "P10"
	If DbSeek("VV1_LOCPAD")
    	If Alltrim(SX3->X3_VALID) <> 'ExistCpo("SBE")'
			Aadd(aSX3,{'VV1',,'VV1_LOCPAD',,,,,,,,,,,'ExistCpo("SBE")',,,'SBF',,,,,,,,,,,,,,,,,,,,,,,,,})
	    EndIf
    EndIf
Endif

//здддддддддддддддддбдддддддбддддддддддддддддддддддддддбддддддбдддддддддддддддд©
//Ё Chamado 001909  Ё Autor Ё Thiago           		   Ё Data Ё 16/08/13       Ё
//цдддддддддддддддддадддддддаддддддддддддддддддддддддддаддддддадддддддддддддддд╢
//Ё Descricao - VZO_NOME - Inicializador padrЦo,F3 no campo VZO_CLIENT e 	   Ё
//Ё 			Inicializador padrao no campo VZO_DESCRI. 					   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

If DbSeek("VZO_NOME")  
   	If Alltrim(SX3->X3_RELACAO) <> 'IIF(!INCLUI,POSICIONE("SA1",1,XFILIAL("SA1")+VZO->(VZO_CLIENT+VZO_LOJA),"A1_NOME"),"")' .or. Alltrim(SX3->X3_INIBRW) <> 'Posicione("SA1",1,xFilial("SA1")+VZO->(VZO_CLIENT+VZO_LOJA),"A1_NOME")' 
		Aadd(aSX3,{'VZO',,'VZO_NOME',,,,,,,,,,,,,'IIF(!INCLUI,POSICIONE("SA1",1,XFILIAL("SA1")+VZO->(VZO_CLIENT+VZO_LOJA),"A1_NOME"),"")',,,,,,,,,,,,,,,,,'Posicione("SA1",1,xFilial("SA1")+VZO->(VZO_CLIENT+VZO_LOJA),"A1_NOME")',,,,,,,,,})
    Endif
Endif
If DbSeek("VZO_CLIENT")  
   	If Alltrim(SX3->X3_F3) <> 'VSA'
		Aadd(aSX3,{'VZO',,'VZO_CLIENT',,,,,,,,,,,,,,'VSA',,,,,,,,,,,,,,,,,,,,,,,,,})
	Endif	
Endif	
If DbSeek("VZO_DESCRI")  
   	If Alltrim(SX3->X3_RELACAO) <> 'IIF(!INCLUI,POSICIONE("VZN",1,XFILIAL("VZN")+VZO->VZO_TIPO,"VZN_DESCRI"),"")' .or. Alltrim(SX3->X3_INIBRW) <> 'Posicione("VZN",1,xFilial("VZN")+VZO->VZO_TIPO,"VZN_DESCRI")'
		Aadd(aSX3,{'VZO',,'VZO_DESCRI',,,,,,,,,,,,,'IIF(!INCLUI,POSICIONE("VZN",1,XFILIAL("VZN")+VZO->VZO_TIPO,"VZN_DESCRI"),"")',,,,,,,,,,,,,,,,,'Posicione("VZN",1,xFilial("VZN")+VZO->VZO_TIPO,"VZN_DESCRI")',,,,,,,,,})
	Endif	
Endif	
If DbSeek("VZO_TIPO")  
   	If Alltrim(SX3->X3_F3) <> 'VZN' .or. Alltrim(SX3->X3_VALID) <> 'ExistCpo("VZN")  .AND. FG_SEEK("VZN","M->VZO_TIPO",1,.F.,"VZO_DESCRI","VZN_DESCRI")'
		Aadd(aSX3,{'VZO',,'VZO_TIPO',,,,,,,,,,,'ExistCpo("VZN")  .AND. FG_SEEK("VZN","M->VZO_TIPO",1,.F.,"VZO_DESCRI","VZN_DESCRI")',,,'VZN',,,,,,,,,,,,,,,,,,,,,,,,,})
	Endif	
Endif	

//здддддддддддддддддбдддддддбддддддддддддддддддддддддддбддддддбдддддддддддддддд©
//Ё Chamado 002001  Ё Autor Ё Thiago           		   Ё Data Ё 20/09/13       Ё
//цдддддддддддддддддадддддддаддддддддддддддддддддддддддаддддддадддддддддддддддд╢
//Ё Descricao - VEM_TIPVEN - Alteracao no combobox.						 	   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VAI_TIPOVE")  
   	If Alltrim(SX3->X3_VALID) <> 'Vazio() .or. Pertence("123")'
		Aadd(aSX3,{'VAI',,'VAI_TIPOVE',,,,,,,,,,,'Vazio() .or. Pertence("123")',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
    Endif
Endif


//здддддддддддддддддбдддддддбддддддддддддддддддддддддддбддддддбдддддддддддддддд©
//Ё Chamado 002065  Ё Autor Ё Manoel           		   Ё Data Ё 15/10/13       Ё
//цдддддддддддддддддадддддддаддддддддддддддддддддддддддаддддддадддддддддддддддд╢
//Ё Descricao - TITULO E DESCRICAO: OFIIA000 - PRE-NOTA NA IMPORTACAO DE NF    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VI0_NOMFOR")  
   	If SX3->X3_TAMANHO <> 20
		Aadd(aSX3,{'VI0',,'VI0_NOMFOR',,20,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,})
    Endif
Endif

//здддддддддддддддддбдддддддбддддддддддддддддддддддддддбддддддбдддддддддддддддд©
//Ё Chamado 002063  Ё Autor Ё Andre Luis Almeida       Ё Data Ё 16/10/13       Ё
//цдддддддддддддддддадддддддаддддддддддддддддддддддддддаддддддадддддддддддддддд╢
//Ё Descricao - CHAMADA DA OPORTUNIDADE DE NEGOCIOS NO VC1 (CEV)               Ё
//Ё             Colocar alguns campos do VC1 como NAO USADO                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VC1_ESTVEI")
    If Alltrim(SX3->X3_USADO) <> X3_USADO_NAOUSADO
		Aadd(aSX3,{'VC1',,"VC1_ESTVEI",,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf
If DbSeek("VC1_CODMAR")
    If Alltrim(SX3->X3_USADO) <> X3_USADO_NAOUSADO
		Aadd(aSX3,{'VC1',,"VC1_CODMAR",,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf
If DbSeek("VC1_DESMAR")
    If Alltrim(SX3->X3_USADO) <> X3_USADO_NAOUSADO
		Aadd(aSX3,{'VC1',,"VC1_DESMAR",,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf
If DbSeek("VC1_MODVEI")
    If Alltrim(SX3->X3_USADO) <> X3_USADO_NAOUSADO
		Aadd(aSX3,{'VC1',,"VC1_MODVEI",,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf
If DbSeek("VC1_DESMOD")
    If Alltrim(SX3->X3_USADO) <> X3_USADO_NAOUSADO
		Aadd(aSX3,{'VC1',,"VC1_DESMOD",,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf
If DbSeek("VC1_QTDINT")
    If Alltrim(SX3->X3_USADO) <> X3_USADO_NAOUSADO
		Aadd(aSX3,{'VC1',,"VC1_QTDINT",,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf
If DbSeek("VC1_DATINT")
    If Alltrim(SX3->X3_USADO) <> X3_USADO_NAOUSADO
		Aadd(aSX3,{'VC1',,"VC1_DATINT",,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf
If DbSeek("VC1_PREPAG")
    If Alltrim(SX3->X3_USADO) <> X3_USADO_NAOUSADO
		Aadd(aSX3,{'VC1',,"VC1_PREPAG",,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf
If DbSeek("VC1_DESPAG")
    If Alltrim(SX3->X3_USADO) <> X3_USADO_NAOUSADO
		Aadd(aSX3,{'VC1',,"VC1_DESPAG",,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf

//здддддддддддддддддбдддддддбддддддддддддддддддддддддддбддддддбдддддддддддддддд©
//Ё Chamado 002021  Ё Autor Ё Luis Delorme             Ё Data Ё 21/10/13       Ё
//цдддддддддддддддддадддддддаддддддддддддддддддддддддддаддддддадддддддддддддддд╢
//Ё Descricao - AlteraГЦo para pesquisa por grupo nas tabelas de servico (VO6) Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VO6_CODSER")
	If 'NaoVazio().And.FG_EK("VO6",,3,"EXICODSRV")' $ SX3->X3_VALID
		Aadd(aSX3,{"VO6",,"VO6_CODSER",,,,,,,,,,,'EXISTCHAV("VO6",M->VO6_CODMAR+M->VO6_CODSER,2,"JAGRAVADO")',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
	endif
endif

//здддддддддддддддддбдддддддбддддддддддддддддддддддддддбддддддбдддддддддддддддд©
//Ё Chamado 002081  Ё Autor Ё Thiago	               Ё Data Ё 21/10/13       Ё
//цдддддддддддддддддадддддддаддддддддддддддддддддддддддаддддддадддддддддддддддд╢
//Ё Descricao - Alteracao na picture e na ordem do campo VSW_NUMORC.		   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VSW_NUMORC")
    If Alltrim(SX3->X3_PICTURE) <> "@!"                                       
		Aadd(aSX3,{'VSW','01',"VSW_NUMORC",,,,,,,,,,'@!',,,,,,,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf

//здддддддддддддддддбдддддддбддддддддддддддддддддддддддбддддддбдддддддддддддддд©
//Ё Chamado 002089  Ё Autor Ё Thiago	               Ё Data Ё 28/10/13       Ё
//цдддддддддддддддддадддддддаддддддддддддддддддддддддддаддддддадддддддддддддддд╢
//Ё Descricao - Alteracao no inicializador do browse do campo 'Detalhado'.     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VO6_DESDET")
    If Alltrim(SX3->X3_INIBRW) <> "E_MSMM(VO6->VO6_DESMEM,70)"                                       
		Aadd(aSX3,{'VO6',,"VO6_DESDET",,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'E_MSMM(VO6->VO6_DESMEM,70)',,,,,,,,,})
    EndIf
EndIf

//здддддддддддддддддбдддддддбддддддддддддддддддддддддддбддддддбдддддддддддддддд©
//Ё Chamado 002143  Ё Autor Ё Thiago	               Ё Data Ё 27/11/13       Ё
//цдддддддддддддддддадддддддаддддддддддддддддддддддддддаддддддадддддддддддддддд╢
//Ё Descricao - Alteracao no relacao do campo VO4_DESSER.				       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VO4_DESSER")
    If Alltrim(SX3->X3_RELACAO) <> 'Posicione("VO6",3,xFilial("VO6")+FG_MARSRV(VV1->VV1_CODMAR,VO4->VO4_CODSER)+VO4->VO4_GRUSER+VO4->VO4_CODSER,"VO6_DESSER")'
		Aadd(aSX3,{'VO4',,"VO4_DESSER",,,,,,,,,,,,,'Posicione("VO6",3,xFilial("VO6")+FG_MARSRV(VV1->VV1_CODMAR,VO4->VO4_CODSER)+VO4->VO4_GRUSER+VO4->VO4_CODSER,"VO6_DESSER")',,,,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf

//здддддддддддддддддбдддддддбддддддддддддддддддддддддддбддддддбдддддддддддддддд©
//Ё Chamado 002185  Ё Autor Ё Thiago	               Ё Data Ё 17/12/13       Ё
//цдддддддддддддддддадддддддаддддддддддддддддддддддддддаддддддадддддддддддддддд╢
//Ё Descricao - CAMPOS DE VALOR E PERCENTUAL DE DESCONTO NEGATIVO.             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

If DbSeek("VS1_PERDES")
    If Alltrim(SX3->X3_VALID) <> 'Positivo().and.FS_TOTPEC().and.OX001VLDENC()'
		Aadd(aSX3,{'VS1',,"VS1_PERDES",,,,,,,,,,,'Positivo().and.FS_TOTPEC().and.OX001VLDENC()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf

If DbSeek("VS1_PERPEC")
    If Alltrim(SX3->X3_VALID) <> 'Positivo()'
		Aadd(aSX3,{'VS1',,"VS1_PERPEC",,,,,,,,,,,'Positivo()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf

If DbSeek("VS1_PERSER")
    If Alltrim(SX3->X3_VALID) <> 'Positivo()'
		Aadd(aSX3,{'VS1',,"VS1_PERSER",,,,,,,,,,,'Positivo()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf

If DbSeek("VS1_VALDES")
    If Alltrim(SX3->X3_VALID) <> 'Positivo()'
		Aadd(aSX3,{'VS1',,"VS1_VALDES",,,,,,,,,,,'Positivo()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf

If DbSeek("VS3_PERDES")
    If Alltrim(SX3->X3_VALID) <> 'POSITIVO().AND.FS_TOTPEC()'
		Aadd(aSX3,{'VS3',,"VS3_PERDES",,,,,,,,,,,'POSITIVO().AND.FS_TOTPEC()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf

If DbSeek("VS3_VALDES")
    If Alltrim(SX3->X3_VALID) <> 'Positivo().and.FS_TOTPEC().AND.M->VS3_VALDES<M->VS3_VALTOT'
		Aadd(aSX3,{'VS3',,"VS3_VALDES",,,,,,,,,,,'Positivo().and.FS_TOTPEC().AND.M->VS3_VALDES<M->VS3_VALTOT',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf

If DbSeek("VO3_PERDES")
    If Alltrim(SX3->X3_VALID) <> 'Positivo().and.FS_ADMCPO()'
		Aadd(aSX3,{'VO3',,"VO3_PERDES",,,,,,,,,,,'Positivo().and.FS_ADMCPO()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf

If DbSeek("VO3_VALDES")
    If Alltrim(SX3->X3_VALID) <> 'Positivo().and.FS_ADMCPO()'
		Aadd(aSX3,{'VO3',,"VO3_VALDES",,,,,,,,,,,'Positivo().and.FS_ADMCPO()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf
   
If DbSeek("VO4_VALDES")
    If Alltrim(SX3->X3_VALID) <> 'Positivo().and.FS_ADMCPO()'
		Aadd(aSX3,{'VO4',,"VO4_VALDES",,,,,,,,,,,'Positivo().and.FS_ADMCPO()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf

//здддддддддддддддддбдддддддбддддддддддддддддддддддддддбддддддбдддддддддддддддд©
//Ё Chamado 002172  Ё Autor Ё Thiago	               Ё Data Ё 19/12/13       Ё
//цдддддддддддддддддадддддддаддддддддддддддддддддддддддаддддддадддддддддддддддд╢
//Ё Descricao - Alterar campo VIA_CONBAR de Visual para Alterar.               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

If DbSeek("VIA_CONBAR")
    If Alltrim(SX3->X3_VISUAL) <> 'A'
		Aadd(aSX3,{'VIA',,"VIA_CONBAR",,,,,,,,,,,,,,,,,,,,,'A',,,,,,,,,,,,,,,,,,})
    EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд©
//Ё CI  | 002218          Ё Autor Ё Luis Delorme        Ё Data Ё 14/01/14    Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд╢
//Ё Descricao: AlteraГЦo do campo Quantidade do Item para nao Obrigatorio    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддvддддды
If DbSeek("VS3_QTDITE")
	if AllTrim(SX3->X3_RESERV) != " ю"
		Reclock("SX3",.f.)
		SX3->X3_RESERV := " ю" // Nao Obrigatorio
		MsUnLock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд©
//Ё CI  | 002260          Ё Autor Ё Manoel Filho	    Ё Data Ё 16/01/14    Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд╢
//Ё Descricao: INSERIR RELACAO NO CAMPO VO4_DESINC 						     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддvддддды
If DbSeek("VO4_DESINC")
	if AllTrim(SX3->X3_RELACAO) != 'POSICIONE("VST",1,xFilial("VST")+"2"+VO4->VO4_NUMOSV+VO4->VO4_SEQINC,"VST_DESINC")'
		Reclock("SX3",.f.)
		SX3->X3_RELACAO := 'POSICIONE("VST",1,xFilial("VST")+"2"+VO4->VO4_NUMOSV+VO4->VO4_SEQINC,"VST_DESINC")'
		MsUnLock()
	EndIf
EndIf


//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд©
//Ё CI  | 002270          Ё Autor Ё Manoel Filho	    Ё Data Ё 20/01/14    Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд╢
//Ё Descricao: ALTERAR X3_RESERV PARA PERMITIR O AUMENTO DO TAMANHO DO CAMPO Ё
//Ё            VS1_MENNOT   												 Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддvддддды
If DbSeek("VS1_MENNOT")
	if AllTrim(SX3->X3_RESERV) != "√ю"
		Reclock("SX3",.f.)
		SX3->X3_RESERV := "√ю" // Permite alterar o tamanho
		MsUnLock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд©
//Ё CI  | 002160          Ё Autor Ё Thiago	    	    Ё Data Ё 04/02/14    Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд╢
//Ё Descricao: F&I - VAR_BCOCLI E VAR_BCOLOJ ESTAO DESORDENADOS				 Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддvддддды

If DbSeek("VAR_BCOCLI")
	if Alltrim(SX3->X3_ORDEM) <> 'Z1'
		Aadd(aSX3,{'VAR','Z1','VAR_BCOCLI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,})   
	Endif	
Endif	
If DbSeek("VAR_BCOLOJ")
	if Alltrim(SX3->X3_ORDEM) <> 'Z2'
		Aadd(aSX3,{'VAR','Z2','VAR_BCOLOJ',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,})
	Endif	
Endif	

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд©
//Ё CI  | 002296          Ё Autor Ё Thiago	    	    Ё Data Ё 04/02/14    Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд╢
//Ё Descricao: Inclusao da funcao FS_OFM430OPER no campo VS3_QTDINI.		 Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддvддддды

If DbSeek("VS3_QTDINI")
	if Alltrim(SX3->X3_VALID) <> 'FS_OFM430OPER()'
		Aadd(aSX3,{'VS3',,'VS3_QTDINI',,,,,,,,,,,'FS_OFM430OPER()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})   
	Endif	
Endif	

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд©
//Ё CI  | 002342          Ё Autor Ё Luis Delorme    Ё Data Ё 19/02/14    Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд╢
//Ё Descricao: RemoГЦo da FunГЦo legada do VEIVM011                          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддvддддды

If DbSeek("VS9_VALPAG")
	if 'VM011VS9VLR' $ Alltrim(SX3->X3_VALID)
		Aadd(aSX3,{'VS9',,'VS9_VALPAG',,,,,,,,,,,'FG_VALORENT() .AND. FG_ALTFIN()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})   
	Endif	
Endif	

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд©
//Ё CI  | 002340          Ё Autor Ё Thiago              Ё Data Ё 25/02/14    Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд╢
//Ё Descricao: Placa do veiculo no browse do agendamento.                    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддvддддды

If DbSeek("VSO_PLAVEI")
	if SX3->X3_BROWSE <> "S"
		Aadd(aSX3,{'VSO',,'VSO_PLAVEI',,,,,,,,,,,,,,,,,,,,'S',,,,,,,,,,,,,,,,,,,})   
	Endif	
Endif	

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд©
//Ё CI  | 002405          Ё Autor Ё Caio                Ё Data Ё 24/03/14    Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд╢
//Ё Descricao: CAMPOS DE NF/TITULO SEM O GRUPO DE CAMPO 018                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддvддддды

If DbSeek("VDD_NUMNFI")
	If SX3->X3_GRPSXG <> "018"
		Aadd(aSX3,{'VDD',,'VDD_NUMNFI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'018',,,,,,,,})   
	Endif	
Endif

If DbSeek("VDU_NUMDOC")
	If SX3->X3_GRPSXG <> "018"
		Aadd(aSX3,{'VDU',,'VDU_NUMDOC',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'018',,,,,,,,})   
	Endif	
Endif

If DbSeek("VE6_NUMNFI")
	If SX3->X3_GRPSXG <> "018"
		Aadd(aSX3,{'VE6',,'VE6_NUMNFI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'018',,,,,,,,})   
	Endif	
Endif

If DbSeek("VEO_NUMNFI")
	If SX3->X3_GRPSXG <> "018"
		Aadd(aSX3,{'VEO',,'VEO_NUMNFI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'018',,,,,,,,})   
	Endif	
Endif

If DbSeek("VF3_NUMNFI")
	If SX3->X3_GRPSXG <> "018"
		Aadd(aSX3,{'VF3',,'VF3_NUMNFI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'018',,,,,,,,})   
	Endif	
Endif

If DbSeek("VGC_NFIFEC")
	If SX3->X3_GRPSXG <> "018"
		Aadd(aSX3,{'VGC',,'VGC_NFIFEC',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'018',,,,,,,,})   
	Endif	
Endif

If DbSeek("VI6_REMNF1")
	If SX3->X3_GRPSXG <> "018"
		Aadd(aSX3,{'VI6',,'VI6_REMNF1',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'018',,,,,,,,})   
	Endif	
Endif

If DbSeek("VI7_NUMNFI")
	If SX3->X3_GRPSXG <> "018"
		Aadd(aSX3,{'VI7',,'VI7_NUMNFI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'018',,,,,,,,})   
	Endif	
Endif

If DbSeek("VIA_NUMNFI")
	If SX3->X3_GRPSXG <> "018"
		Aadd(aSX3,{'VIA',,'VIA_NUMNFI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'018',,,,,,,,})   
	Endif	
Endif

If DbSeek("VIE_NUMNFI")
	If SX3->X3_GRPSXG <> "018"
		Aadd(aSX3,{'VIE',,'VIE_NUMNFI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'018',,,,,,,,})   
	Endif	
Endif

If DbSeek("VVD_NUMTIT")
	If SX3->X3_GRPSXG <> "018"
		Aadd(aSX3,{'VVD',,'VVD_NUMTIT',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'018',,,,,,,,})   
	Endif	
Endif

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд©
//Ё CI  | 002051          Ё Autor Ё Caio                Ё Data Ё 25/03/14    Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд╢
//Ё Descricao: CONTROLE DE FERRAMENTAS                                       Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддvддддды

If DbSeek("VD3_QTDMOV")
	If 'OM450VQTD()' $ Alltrim(SX3->X3_VALID)
		Aadd(aSX3,{'VD3',,'VD3_QTDMOV',,,,,,,,,,,'M->VD3_QTDMOV>0',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
    EndIf
EndIf   
    

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд©
//Ё CI  | 002442          Ё Autor Ё Thiago              Ё Data Ё 01/04/14    Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд╢
//Ё Descricao: Combobox do campo VSO_AGCONF.                                 Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддvддддды

If DbSeek("VSO_AGCONF")
	If Alltrim(SX3->X3_CBOX) <> '0=Nao Confirmado;1=Confirmado;2=Confirmado/Concluido;3=Cancelado'
		Aadd(aSX3,{'VSO',,'VSO_AGCONF',,,,,,,,,,,,,,,,,,,,,,,,,'0=Nao Confirmado;1=Confirmado;2=Confirmado/Concluido;3=Cancelado','0=Nao Confirmado;1=Confirmado;2=Confirmado/Concluido;3=Cancelado','0=Nao Confirmado;1=Confirmado;2=Confirmado/Concluido;3=Cancelado',,,,,,,,,,,,})
    EndIf
EndIf   

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд©
//Ё CI  | 002476          Ё Autor Ё Caio                Ё Data Ё 10/04/14    Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд╢
//Ё Descricao: RETIRAR A RELACAO DO CAMPO VS3_KEYALT                         Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддvддддды

If DbSeek("VS3_KEYALT")
	If !Empty(SX3->X3_RELACAO)
		RecLock("SX3", .F. )
			SX3->X3_RELACAO := ''
		MsUnlock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд©
//Ё CI  | 002494          Ё Autor Ё Thiago              Ё Data Ё 17/04/14    Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд╢
//Ё Descricao: COLOCAR CAMPO VV1_CODFRO COMO EDITAVEL NA ALTERAгцO.          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддvддддды

If DbSeek("VV1_PESDOC")
	cUsado  := SX3->X3_USADO 
	cReserv := SX3->X3_RESERV
	If DbSeek("VV1_CODFRO") .and. ( cUsado <> SX3->X3_USADO .or. cReserv <> SX3->X3_RESERV )
		RecLock("SX3", .F. )
		SX3->X3_USADO  := cUsado
		SX3->X3_RESERV := cReserv 
		MsUnlock()
	Endif	
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд©
//Ё CI  | 002542          Ё Autor Ё Vinicius Gati       Ё Data Ё 26/05/14    Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд╢
//Ё Descricao: COLOCAR CAMPOS NOS RESPECTIVOS GRUPO DE CAMPOS                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//Cliente/Fornecedor-Grupo001
If DbSeek("VAI_CODFOR")
	If SX3->X3_GRPSXG <> "001"
		Aadd(aSX3,{'VAI',,'VAI_CODFOR',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'001',,,,,,,,})
	Endif	
Endif
If DbSeek("VAO_CODCLI")
	If SX3->X3_GRPSXG <> "001"
		Aadd(aSX3,{'VAO',,'VAO_CODCLI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'001',,,,,,,,})
	Endif	
Endif
If DbSeek('VAZ_CODCLI')
	If SX3->X3_GRPSXG <> "001"
		Aadd(aSX3,{'VAZ',,'VAZ_CODCLI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'001',,,,,,,,})
	EndIf
EndIf
If DbSeek('VCE_CLIENT')
	If SX3->X3_GRPSXG <> "001"
		Aadd(aSX3,{'VCE',,'VCE_CLIENT',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'001',,,,,,,,})
	EndIf
EndIf
If DbSeek('VI3_CODFOR')
	If SX3->X3_GRPSXG <> "001"
		Aadd(aSX3,{'VI3',,'VI3_CODFOR',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'001',,,,,,,,})
	EndIf
EndIf
If DbSeek('VIL_COD')
	If SX3->X3_GRPSXG <> "001"
		Aadd(aSX3,{'VIL',,'VIL_COD'   ,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'001',,,,,,,,})
	EndIf
EndIf
If DbSeek('VJC_CLIFAT')
	If SX3->X3_GRPSXG <> "001"
		Aadd(aSX3,{'VJC',,'VJC_CLIFAT',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'001',,,,,,,,})
	EndIf
EndIf
If DbSeek('VO1_PROVEI')
	If SX3->X3_GRPSXG <> "001"
		Aadd(aSX3,{'VO1',,'VO1_PROVEI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'001',,,,,,,,})
	EndIf
EndIf
If DbSeek('VO2_PROVEI')
	If SX3->X3_GRPSXG <> "001"
		Aadd(aSX3,{'VO2',,'VO2_PROVEI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'001',,,,,,,,})
	EndIf
EndIf
If DbSeek('VOI_CLIRES')
	If SX3->X3_GRPSXG <> "001"
		Aadd(aSX3,{'VOI',,'VOI_CLIRES',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'001',,,,,,,,})
	EndIf
EndIf
If DbSeek('VON_PROVEI')
	If SX3->X3_GRPSXG <> "001"
		Aadd(aSX3,{'VON',,'VON_PROVEI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'001',,,,,,,,})
	EndIf
EndIf
If DbSeek('VOO_FATPAR')
	If SX3->X3_GRPSXG <> "001"
		Aadd(aSX3,{'VOO',,'VOO_FATPAR',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'001',,,,,,,,})
	EndIf
EndIf
If DbSeek('VSO_PROVEI')
	If SX3->X3_GRPSXG <> "001"
		Aadd(aSX3,{'VSO',,'VSO_PROVEI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'001',,,,,,,,})
	EndIf
EndIf
If DbSeek('VSW_CODCLI')
	If SX3->X3_GRPSXG <> "001"
		Aadd(aSX3,{'VSW',,'VSW_CODCLI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'001',,,,,,,,})
	EndIf
EndIf
If DbSeek('VV0_CLIALI')
	If SX3->X3_GRPSXG <> "001"
		Aadd(aSX3,{'VV0',,'VV0_CLIALI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'001',,,,,,,,})
	EndIf
EndIf
If DbSeek('VV6_CODFOR')
	If SX3->X3_GRPSXG <> "001"
		Aadd(aSX3,{'VV6',,'VV6_CODFOR',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'001',,,,,,,,})
	EndIf
EndIf
If DbSeek('VZB_CODCLI')
	If SX3->X3_GRPSXG <> "001"
		Aadd(aSX3,{'VZB',,'VZB_CODCLI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'001',,,,,,,,})
	EndIf
EndIf
If DbSeek('VDL_CODCLI')
	If SX3->X3_GRPSXG <> "001"
		Aadd(aSX3,{'VDL',,'VDL_CODCLI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'001',,,,,,,,})
	EndIf
EndIf
If DbSeek('VDN_CODCLI')
	If SX3->X3_GRPSXG <> "001"
		Aadd(aSX3,{'VDN',,'VDN_CODCLI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'001',,,,,,,,})
	EndIf
EndIf

//Loja-Grupo002
If DbSeek('VAI_LOJFOR')
	If SX3->X3_GRPSXG <> "002"
		Aadd(aSX3,{'VAI',,'VAI_LOJFOR',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'002',,,,,,,,})
	EndIf
Endif
If DbSeek('VAO_LOJCLI')
	If SX3->X3_GRPSXG <> "002"
		Aadd(aSX3,{'VAO',,'VAO_LOJCLI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'002',,,,,,,,})
	EndIf
Endif
If DbSeek('VAZ_LOJCLI')
	If SX3->X3_GRPSXG <> "002"
		Aadd(aSX3,{'VAZ',,'VAZ_LOJCLI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'002',,,,,,,,})
	EndIf
Endif
If DbSeek('VCE_LOJA')
	If SX3->X3_GRPSXG <> "002"
		Aadd(aSX3,{'VCE',,'VCE_LOJA'  ,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'002',,,,,,,,})
	EndIf
Endif
If DbSeek('VCF_LOJCLI')
	If SX3->X3_GRPSXG <> "002"
		Aadd(aSX3,{'VCF',,'VCF_LOJCLI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'002',,,,,,,,})
	EndIf
Endif
If DbSeek('VI3_LOJFOR')
	If SX3->X3_GRPSXG <> "002"
		Aadd(aSX3,{'VI3',,'VI3_LOJFOR',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'002',,,,,,,,})
	EndIf
Endif
If DbSeek('VIL_LOJA')
	If SX3->X3_GRPSXG <> "002"
		Aadd(aSX3,{'VIL',,'VIL_LOJA'  ,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'002',,,,,,,,})
	EndIf
Endif
If DbSeek('VJC_LOJA')
	If SX3->X3_GRPSXG <> "002"
		Aadd(aSX3,{'VJC',,'VJC_LOJA'  ,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'002',,,,,,,,})
	EndIf
Endif
If DbSeek('VOI_LOJRES')
	If SX3->X3_GRPSXG <> "002"
		Aadd(aSX3,{'VOI',,'VOI_LOJRES',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'002',,,,,,,,})
	EndIf
Endif
If DbSeek('VOO_LOJA')
	If SX3->X3_GRPSXG <> "002"
		Aadd(aSX3,{'VOO',,'VOO_LOJA'  ,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'002',,,,,,,,})
	EndIf
Endif
If DbSeek('VSA_LOJA')
	If SX3->X3_GRPSXG <> "002"
		Aadd(aSX3,{'VSA',,'VSA_LOJA'  ,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'002',,,,,,,,})
	EndIf
Endif
If DbSeek('VSW_LOJA')
	If SX3->X3_GRPSXG <> "002"
		Aadd(aSX3,{'VSW',,'VSW_LOJA'  ,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'002',,,,,,,,})
	EndIf
Endif
If DbSeek('VV6_LOJA')
	If SX3->X3_GRPSXG <> "002"
		Aadd(aSX3,{'VV6',,'VV6_LOJA'  ,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'002',,,,,,,,})
	EndIf
Endif
If DbSeek('VZB_LOJA')
	If SX3->X3_GRPSXG <> "002"
		Aadd(aSX3,{'VZB',,'VZB_LOJA'  ,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'002',,,,,,,,})
	EndIf
Endif
If DbSeek('VZF_LOJCLI')
	If SX3->X3_GRPSXG <> "002"
		Aadd(aSX3,{'VZF',,'VZF_LOJCLI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'002',,,,,,,,})
	EndIf
Endif
If DbSeek('VIA_LOJFOR')
	If SX3->X3_GRPSXG <> "002"
		Aadd(aSX3,{'VIA',,'VIA_LOJFOR',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'002',,,,,,,,})
	EndIf
Endif
If DbSeek('VDL_LOJCLI')
	If SX3->X3_GRPSXG <> "002"
		Aadd(aSX3,{'VDL',,'VDL_LOJCLI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'002',,,,,,,,})
	EndIf
Endif
If DbSeek('VDN_LOJCLI')
	If SX3->X3_GRPSXG <> "002"
		Aadd(aSX3,{'VDN',,'VDN_LOJCLI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'002',,,,,,,,})
	EndIf
Endif

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд©
//Ё CI  | 002332          Ё AutoraЁ Carla Catiane F R   Ё Data Ё 11/06/14    Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд╢
//Ё Descricao: Retirada a validaГЦo, passa a ter tratamento o OFIXX001.      Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддvддддды
If DbSeek("VS3_LOCAL")
	if !Empty( SX3->X3_VALID )
		Reclock("SX3",.f.)
		SX3->X3_VALID := ''
		MsUnLock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбддддддддддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 002188          Ё Autor Ё Vinicius Gati              Ё Data Ё 24/02/12 Ё
//цдддддадддддддддддддддддадддддддаддддддддддддддддддддддддддддаддддддадддддддддд╢
//Ё AlteraГЦo da obrigatoriedade dos campos de vendedor e forma de pagto do VEJ  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VEJ_CODMAR")
	If SX3->X3_RESERV <> X3_ALTOBRIGAT
		Reclock("SX3",.f.)
		SX3->X3_RESERV   := X3_ALTOBRIGAT
		SX3->X3_OBRIGAT  := X3_OBRIGAT_CHK
		MsUnLock()
	EndIf
EndIf


//здддддбдддддддддддддддддбдддддддбддддддддддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 002706          Ё Autor Ё Thiago           		   Ё Data Ё 01/08/14 Ё
//цдддддадддддддддддддддддадддддддаддддддддддддддддддддддддддддаддддддадддддддддд╢
//Ё ALTERAR OS CAMPOS DE RESERVA DO VEICULO - VV1 - PARA VISUAL					 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VV1_DTHRES")
	If SX3->X3_VISUAL <> "V" 
		Reclock("SX3",.f.)
		SX3->X3_VISUAL := "V" 
		MsUnLock()
	EndIf
EndIf
If DbSeek("VV1_DTHVAL")
	If SX3->X3_VISUAL <> "V" 
		Reclock("SX3",.f.)
		SX3->X3_VISUAL := "V" 
		MsUnLock()
	EndIf
EndIf
If DbSeek("VV1_RESERV")
	If SX3->X3_VISUAL <> "V" 
		Reclock("SX3",.f.)
		SX3->X3_VISUAL := "V" 
		MsUnLock()
	EndIf
EndIf


//здддддбдддддддддддддддддбдддддддбддддддддддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 002813          Ё Autor Ё Thiago                     Ё Data Ё 08/09/14 Ё
//цдддддадддддддддддддддддадддддддаддддддддддддддддддддддддддддаддддддадддддддддд╢
//Ё Alteracao no inicializador padrao do campo VS1_TIPORC.  					 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VS1_TIPORC")
	If Alltrim(SX3->X3_RELACAO) <> 'If(inclui,If(Alltrim(cModulo)=="PEC",If(Funname()=="OFIXA011","1",""),""),"")'
		Reclock("SX3",.f.)
		SX3->X3_RELACAO := 'If(inclui,If(Alltrim(cModulo)=="PEC",If(Funname()=="OFIXA011","1",""),""),"")'
		MsUnLock()
	EndIf
EndIf


//здддддбдддддддддддддддддбдддддддбддддддддддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 002790          Ё Autor Ё Thiago                     Ё Data Ё 10/09/14 Ё
//цдддддадддддддддддддддддадддддддаддддддддддддддддддддддддддддаддддддадддддддддд╢
//Ё Alteracao no inicializador padrao do campo VO4_VALVEN.  					 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VO4_VALVEN")
	If Alltrim(SX3->X3_RELACAO) == 'M->VO4_VALCUS * (GETMV("MV_PSERTER") / 100)'
		Reclock("SX3",.f.)
		SX3->X3_RELACAO := ''
		MsUnLock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 002561          Ё Autor Ё Thiago              Ё Data Ё17/09/2014Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao  Alteracao na consulta padrao para codigo do item do kit.   Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VEH_CODKIT")
	If Alltrim(SX3->X3_F3) <> 'B14KIT'
		Reclock("SX3",.f.)
		SX3->X3_F3 := 'B14KIT'
		MsUnLock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 002245          Ё Autor Ё Thiago              Ё Data Ё18/09/2014Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao  AlteraГЦo na validaГao.									  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VS4_GRUSER")
	If Alltrim(SX3->X3_VALID) == 'FG_Seek("VOS","VV1->VV1_CODMAR+M->VS4_GRUSER",1,.F.,"VS4_DESGRS","VOS_DESGRU")  .AND. OX001GRSER(VV1->VV1_CODMAR,M->VS4_CODSER)'
		Reclock("SX3",.f.)
		SX3->X3_VALID := 'OX001GRSER(VV1->VV1_CODMAR,M->VS4_CODSER)'
		MsUnLock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 002901          Ё Autor Ё Thiago              Ё Data Ё02/10/2014Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao  AlteraГЦo na validaГao do campo VO1_DATENT .				  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VO1_DATENT")
	If Alltrim(SX3->X3_VALID) <> '(Empty(M->VO1_DATENT) .or. M->VO1_DATENT >= M->VO1_DATABE)'
		Reclock("SX3",.f.)
		SX3->X3_VALID := '(Empty(M->VO1_DATENT) .or. M->VO1_DATENT >= M->VO1_DATABE)'
		MsUnLock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 002866          Ё Autor Ё Thiago              Ё Data Ё09/10/2014Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao  AlteraГЦo na validaГao do campo VG8_GRUSER.				  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VG8_GRUSER")
	If Alltrim(SX3->X3_VALID) <> 'FG_StrZero("M->VG8_GRUSER",2).and.FG_Seek("VOS","M->VG8_CODMAR+M->VG8_GRUSER",1,.f.,"VG8_DESGRS","VOS_DESGRU")'
		Reclock("SX3",.f.)
		SX3->X3_VALID := 'FG_StrZero("M->VG8_GRUSER",2).and.FG_Seek("VOS","M->VG8_CODMAR+M->VG8_GRUSER",1,.f.,"VG8_DESGRS","VOS_DESGRU")'
		MsUnLock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 002823          Ё Autor Ё Thiago              Ё Data Ё13/10/2014Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao permitir que o usuario altere o tamanho do campo VAI_EMAIL. Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("VAI_EMAIL")
	If Alltrim(SX3->X3_RESERV) <> X3_RESER
		Reclock("SX3",.f.) 
		SX3->X3_RESERV := X3_RESER
		MsUnLock()
	EndIf
EndIf


//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 002794          Ё Autor Ё Thiago              Ё Data Ё15/10/2014Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao PMLINK √ TRATAMENTO DO RETORNO DO WEBSERVICE DE PEDIDOS. 	  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek("C7_TIPPED")
	If Alltrim(SX3->X3_VALID) <> "OJD010VLD(cA120Forn,cA120Loj) .AND. OJD010TP(n)"
		Reclock("SX3",.f.) 
		SX3->X3_VALID := "OJD010VLD(cA120Forn,cA120Loj) .AND. OJD010TP(n)"
		MsUnLock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд//
//Ё CI  | 002805          Ё Autor Ё Vinicius Gati       Ё Data Ё23/10/2014//
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд//
//Ё Descricao Campo obrigatorio erroneamente VO7_TEMCON                   //
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//
If DbSeek("VO6_TEMCON")
  cX3RESERV := SX3->X3_RESERV
  cX3Usado  := SX3->X3_USADO
  If DbSeek("VO7_TEMCON")
    If SX3->X3_RESERV != cX3RESERV
      Reclock('SX3', .F.)
      SX3->X3_RESERV := cX3RESERV
      SX3->X3_USADO  := cX3Usado
      MsUnlock()
    EndIf
  EndIf
EndIf


//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 002885          Ё Autor Ё Vinicius Gati       Ё Data Ё28/10/2014   //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё Descricao MudanГas no cadastro de equipe tecnica, removendo campos e     //
//Ё           tirando obrigatoriedade deoutros campos.                       //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//

// remover obrigat
aRmObrigat := {"VAI_NEGPAG", "VAI_LIBOSV", "VAI_REQPEC", "VAI_ALTAPO"}
for ni := 1 to Len(aRmObrigat)
	cCampo := aRmObrigat[ni]
	If DbSeek(cCampo)
		If SX3->X3_RESERV != X3_NAOOBRIGAT
			Reclock('SX3', .F.)
			SX3->X3_RESERV := X3_NAOOBRIGAT
			If ! "VAZIO() .OR. " $ SX3->X3_VALID
				SX3->X3_VALID  := "VAZIO() .OR. " + ALLTRIM(SX3->X3_VALID)
			EndIf
			MsUnlock()
		EndIf
	EndIf
Next

// sumir com estes campos
aRmCampos := {"VAI_VLRFTD", "VAI_VLRFTD", "VAI_TIPOVE", "VAI_CODFOR", "VAI_LOJFOR", "VAI_LIBVEI", "VAI_AUTFAT", "VAI_PEDAPR"}
for ni := 1 to Len(aRmCampos)
	cCampo := aRmCampos[ni]
	If DbSeek(cCampo)
		If SX3->X3_USADO != X3_USADO_NAOUSADO
			Reclock('SX3', .F.)
			SX3->X3_USADO := X3_USADO_NAOUSADO
			MsUnlock()
		EndIf
	EndIf
Next

//mudar de pasta
If DbSeek("VAI_TAREXE")
	If SX3->X3_FOLDER != "4"
		Reclock('SX3', .F.)
		SX3->X3_FOLDER := "4"
		MsUnlock()
	EndIf
EndIf

If DbSeek("VAI_CEVROT")
	If SX3->X3_FOLDER != "5"
		Reclock('SX3', .F.)
		SX3->X3_FOLDER := "5"
		MsUnlock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 002981          Ё Autor Ё Luis Delorme        Ё Data Ё07/11/2014   //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё Inclusao do tipo 3 para oficina e o tipo 4 para todos                    //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//
If SX3->(DbSeek("VEM_TIPVEN"))
	If 'Vazio() .or. Pertence("123")' $ Alltrim(SX3->X3_VALID) 
		reclock("SX3",.f.)
		SX3->X3_VALID   := 'Vazio() .or. Pertence("1234")'
		SX3->X3_CBOX    := '1=Varejo;2=Atacado;3=Oficina;4=Todos'
		SX3->X3_CBOXSPA := SX3->X3_CBOX
		SX3->X3_CBOXENG := SX3->X3_CBOX
		msunlock()

		TCSqlExec("UPDATE "+RetSqlName("VEM")+ " SET VEM_TIPVEN='4' WHERE VEM_TIPVEN='3' AND D_E_L_E_T_=' ' ")
		TCSqlExec("UPDATE "+RetSqlName("VEN")+ " SET VEN_TIPVEN='4' WHERE VEN_TIPVEN='3' AND D_E_L_E_T_=' ' ")
		TCSqlExec("UPDATE "+RetSqlName("VEM")+ " SET VEM_TIPVEN='4' WHERE VEM_TIPVEN='T' AND D_E_L_E_T_=' ' ")
		TCSqlExec("UPDATE "+RetSqlName("VEN")+ " SET VEN_TIPVEN='4' WHERE VEN_TIPVEN='T' AND D_E_L_E_T_=' ' ")
	EndIf
EndIf
//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 002561          Ё Autor Ё Thiago		        Ё Data Ё21/11/2014   //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё Alteracao na consulta padrao do campo VE8_CODITE.                        //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//
If SX3->(DbSeek("VE8_CODITE"))
	if AllTrim(SX3->X3_F3) == 'B08'
		reclock("SX3",.f.)
		SX3->X3_F3 := 'B08KIT'
		msunlock()
	Endif
Endif

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 002787          Ё Autor Ё Thiago		        Ё Data Ё04/12/2014   //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё Alteracao no Campo VS3_MOTPED 								             //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//
If SX3->(DbSeek("VS3_MOTPED"))
	if AllTrim(SX3->X3_VISUAL) == 'V'
		reclock("SX3",.f.)
		SX3->X3_VISUAL := 'A'
		msunlock()
	Endif
	if AllTrim(SX3->X3_F3) == ''
		reclock("SX3",.f.)
		SX3->X3_F3 := 'VS0'
		msunlock()
	Endif
Endif

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 003074          Ё Autor Ё Thiago		        Ё Data Ё05/01/2015   //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё Alteracao Arquivo VG8 colocar como obrigatСrio os campos                 //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//
If DbSeek("VG8_GRUSER")
	If Alltrim(SX3->X3_RESERV) <> X3_ALTOBRIGAT
		Reclock("SX3",.f.)
		SX3->X3_RESERV   := X3_ALTOBRIGAT
		SX3->X3_OBRIGAT  := X3_OBRIGAT_CHK
		MsUnLock()
	EndIf
EndIf
If DbSeek("VG8_GRUITE")
	If Alltrim(SX3->X3_RESERV) <> X3_ALTOBRIGAT
		Reclock("SX3",.f.)                             
		SX3->X3_RESERV   := X3_ALTOBRIGAT
		SX3->X3_OBRIGAT  := X3_OBRIGAT_CHK
		MsUnLock()
	EndIf
EndIf
If DbSeek("VG8_CODITE")
	If Alltrim(SX3->X3_RESERV) <> X3_ALTOBRIGAT
		Reclock("SX3",.f.)
		SX3->X3_RESERV   := X3_ALTOBRIGAT
		SX3->X3_OBRIGAT  := X3_OBRIGAT_CHK
		MsUnLock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 003197          Ё Autor Ё Thiago		        Ё Data Ё12/01/2015   //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё Alteracao na consulta padrao do campo VS4_CODSER.    		             //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//
If DbSeek("VS4_CODSER")
	If Alltrim(SX3->X3_F3) == "VO6"
		Reclock("SX3",.f.)
		SX3->X3_F3 := "V61"
		MsUnLock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 0003169          Ё Autor Ё Vinicius Gati   Ё Data Ё15/01/2015      //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё Alterar VALID do X3 pois existem situaГУes que o valid nЦo atende .    	 //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//
If DbSeek("VVD_DATVEN")
	if AllTrim(SX3->X3_VALID) == "M->VVD_DATVEN >= M->VVD_DATADR - 45 .and. M->VVD_DATVEN >= dDataBase"
		Reclock("SX3",.f.)
		SX3->X3_VALID := ""
		MsUnLock()
	Endif
Endif

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 0003148         Ё Autor Ё Thiago              Ё Data Ё22/01/2015   //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё Alterar VALID do X3 para verificar se o cliente esta bloqueado.      	 //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//
If DbSeek("VSO_PROVEI")
	if AllTrim(SX3->X3_VALID) <> 'OM350BLQ()'
		Reclock("SX3",.f.)
		SX3->X3_VALID := 'OM350BLQ()'
		MsUnLock()
	Endif
Endif
If DbSeek("VSO_LOJPRO")
	if AllTrim(SX3->X3_VALID) == 'FG_Seek("SA1","M->VSO_PROVEI+M->VSO_LOJPRO",1,.f.,"VSO_NOMPRO","A1_NREDUZ")'
		Reclock("SX3",.f.)
		SX3->X3_VALID := 'FG_Seek("SA1","M->VSO_PROVEI+M->VSO_LOJPRO",1,.f.,"VSO_NOMPRO","A1_NREDUZ") .AND. OM350BLQ()'
		MsUnLock()
	Endif
Endif

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 0003341         Ё Autor Ё Vinicius Gati       Ё Data Ё 05/02/2015  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё Atualizacao do X3 when do campo B1_CODITE                                //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//
If DbSeek("B1_CODITE")
	if EMPTY(SX3->X3_WHEN)
		Reclock("SX3",.f.)
		SX3->X3_WHEN := 'INCLUI'
		MsUnLock()
	Endif
Endif

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 003472          Ё Autor Ё Andre Luis Almeida  Ё Data Ё 04/03/2015  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё Atualizacao do X3 when do campo VAX_LIBERA / Valid do campo VAX_ORIGEM   //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//
If DbSeek("VAX_LIBERA")
	If EMPTY(SX3->X3_WHEN)
		Reclock("SX3",.f.)
		SX3->X3_WHEN := 'M->VAX_ORIGEM<>"2"'
		MsUnLock()
	Endif
EndIf
If DbSeek("VAX_ORIGEM")
	If Alltrim(SX3->X3_VALID) == 'Pertence("12")'
		Reclock("SX3",.f.)
		SX3->X3_VALID := 'Pertence("12").and.VEIVA320VLD()'
		MsUnLock()
	Endif
Endif

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 003329          Ё Autor Ё Luis Delorme        Ё Data Ё 27/03/2015  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё Atualizacao do X3 valid para FG_POSSB1                                   //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//
If DbSeek("VE6_CODITE")
	If 'FG_Seek("SB1","M->VE6_GRUITE+M->VE6_CODITE",7,.f.,"VE6_DESITE","B1_DESC")' $ SX3->X3_VALID
		Reclock("SX3",.f.)
		SX3->X3_VALID := 'FG_POSSB1("M->VE6_CODITE","SB1->B1_CODITE","M->VE6_GRUITE").AND.OFP900PM()'
		MsUnLock()
	Endif
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 003649          Ё Autor Ё Andre Luis Almeida  Ё Data Ё 09/04/2015  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё ALTERAR CONCEITO DO CAMPO VAI_ATEOUT (ATENDIMENTO DE OUTROS VENDEDORES)  //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//
If DbSeek("VAI_ATEOUT")
	If Alltrim(SX3->X3_VALID) == 'Pertence("01")' // VALID ANTIGO
		Reclock("SX3",.f.)
		SX3->X3_TITULO  := "Ate.Out.Vend"
		SX3->X3_DESCRIC := "Atend. Outros Vendedores"
		SX3->X3_VALID   := 'Pertence("012")'
		SX3->X3_CBOX    := '0=Sem PermissЦo;1=Somente Visualiza;2=Visualiza/Inclui/Altera'
		SX3->X3_CBOXSPA := SX3->X3_CBOX
		SX3->X3_CBOXENG := SX3->X3_CBOX
		MsUnLock()
		//
		aHelpPor :=	{"Atendimentos de outros Vendedores.","Informe a permissЦo do Vendedor:","0=Sem PermissЦo","1=Somente Visualiza","2=Visualiza/Inclui/Altera"}
		aHelpSpa :=	aHelpEng :=	aHelpPor
		PutHelp("PVAI_ATEOUT",aHelpPor,aHelpEng,aHelpSpa,.T.)
	Endif		
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 003876          Ё Autor Ё Andre Luis Almeida  Ё Data Ё 02/07/2015  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё Alterar VALID e FOLDER do campo Nome do Vendedor ( VV0_NOMVEN )      	 //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//
If DbSeek("VV0_CODVEN")
	If Alltrim(SX3->X3_VALID) == 'FG_Seek("SA3","M->VV0_CODVEN")'  // Valid Errado
		Reclock("SX3",.f.)
		SX3->X3_VALID   := 'FG_Seek("SA3","M->VV0_CODVEN",1,.f.,"VV0_NOMVEN","A3_NOME")'
		MsUnLock()
	EndIf
EndIf
If DbSeek("VV0_NOMVEN")
	If Empty(SX3->X3_FOLDER) // Folder Vazio
		Reclock("SX3",.f.)
		SX3->X3_FOLDER  := '2'
		MsUnLock()
	EndIf
EndIf 

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 003781          Ё Autor Ё Andre Luis Almeida  Ё Data Ё 06/07/2015  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё VEIXA050 - VEICULOS EM PEDIDO ( PE )                                     //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//
If DbSeek("VQ0_CHASSI")
	If Alltrim(SX3->X3_RELACAO) == 'Posicione("VV1",1,xFilial("VV1")+VQ0->VQ0_CHAINT,"VV1_CHASSI")'
		Reclock("SX3",.f.)
		SX3->X3_RELACAO := ''
		MsUnLock()
	EndIf
EndIf
If DbSeek("VQ0_MODVEI")
	If Empty(Alltrim(SX3->X3_VALID))
		Reclock("SX3",.f.)
		SX3->X3_VALID := 'FG_Seek("VV2","M->VQ0_CODMAR+M->VQ0_MODVEI",1,.f.,"VQ0_DESMOD","VV2_DESMOD")'
		MsUnLock()
	EndIf
	If Alltrim(SX3->X3_RELACAO) == 'Posicione("VV1",1,xFilial("VV1")+VQ0->VQ0_CHAINT,"VV1_MODVEI")'
		Reclock("SX3",.f.)
		SX3->X3_RELACAO := ''
		MsUnLock()
	EndIf
	If Alltrim(SX3->X3_WHEN) == 'Inclui'
		Reclock("SX3",.f.)
		SX3->X3_WHEN := 'Empty(M->VQ0_CHAINT)'
		MsUnLock()
	EndIf
EndIf
If DbSeek("VQ0_CORVEI")
	If Empty(Alltrim(SX3->X3_VALID))
		Reclock("SX3",.f.)
		SX3->X3_VALID := 'FG_Seek("VVC","M->VQ0_CODMAR+M->VQ0_CORVEI",1,.f.,"VQ0_DESCOR","VVC_DESCRI")'
		MsUnLock()
	EndIf
	If Alltrim(SX3->X3_RELACAO) == 'Posicione("VV1",1,xFilial("VV1")+VQ0->VQ0_CHAINT,"VV1_CORVEI")'
		Reclock("SX3",.f.)
		SX3->X3_RELACAO := ''
		MsUnLock()
	EndIf
	If Alltrim(SX3->X3_WHEN) == 'Inclui'
		Reclock("SX3",.f.)
		SX3->X3_WHEN := 'Empty(M->VQ0_CHAINT)'
		MsUnLock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 004050          Ё Autor Ё Renato Vinicius     Ё Data Ё10/07/2015   //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё MP11 - PESQUISA DE SATISFACAO FATURAMENTO DIRETO VEICUL                  //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//
If SX3->(DbSeek("VDX_TIPVEI"))
	If 'Pertence("012")' $ Alltrim(SX3->X3_VALID) 
		reclock("SX3",.f.)
		SX3->X3_VALID   := 'Pertence("0123")'
		SX3->X3_CBOX    := '0=Novos;1=Usados;2=Fat Direto;3=Todos'
		SX3->X3_CBOXSPA := SX3->X3_CBOX
		SX3->X3_CBOXENG := SX3->X3_CBOX
		SX3->X3_RELACAO := '"3"'
		msunlock()
		DbSelectArea("VDX")
		TCSqlExec("UPDATE "+RetSqlName("VDX")+ " SET VDX_TIPVEI='3' WHERE VDX_TIPVEI='2' AND D_E_L_E_T_=' '")
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 003999          Ё Autor Ё Renato Vinicius     Ё Data Ё27/07/2015   //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё PERMITIR OUTROS CODIGOS DE PROCEDENCIA                                   //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//
If SX3->(DbSeek("VV1_PROVEI"))
	If 'Pertence("12")' $ Alltrim(SX3->X3_VALID)
		reclock("SX3",.f.)
		SX3->X3_VALID   := 'ExistCpo("SX5","S0"+M->VV1_PROVEI)'
		SX3->X3_F3      := 'S0'
		SX3->X3_CBOX    := ''
		SX3->X3_CBOXSPA := SX3->X3_CBOX
		SX3->X3_CBOXENG := SX3->X3_CBOX
		SX3->X3_RELACAO := ''
		msunlock()
	EndIf
EndIf


//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 004107          Ё Autor Ё Rubens Takahashi    Ё Data Ё10/08/2015   //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё Permitir requisicao de Opcional (Equipamento) em OS - AMS da John Deere  //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//
If SX3->(DbSeek("VV1_SITVEI")) .AND. AllTrim(SX3->X3_VALID) == 'Pertence("012345678")'
	reclock("SX3",.f.)
	SX3->X3_VALID   := 'Pertence("0123456789")'
	SX3->X3_CBOX    := '0=Estoque;1=Vendido;2=Em Transito;3=Remessa;4=Consignado;5=Transferido;6=Reservado;7=Progresso;8=Pedido;9=Requisitado OS'
	SX3->X3_CBOXSPA := SX3->X3_CBOX
	SX3->X3_CBOXENG := SX3->X3_CBOX
	msunlock()
EndIf
If SX3->(DbSeek("VO1_STATUS")) .AND. Empty(SX3->X3_CBOX)
	reclock("SX3",.f.)
	SX3->X3_VALID   := 'Pertence("ADFC")'
	SX3->X3_CBOX    := 'A=Aberta;D=Liberada;F=Fechada;C=Cancelada'
	SX3->X3_CBOXSPA := SX3->X3_CBOX
	SX3->X3_CBOXENG := SX3->X3_CBOX
	msunlock()
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 003928          Ё Autor Ё Thiago				  Ё Data Ё 18/08/2015  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё Possibilitar a alteraГЦo da ordem dos campos via configurador.			  //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//
If SX3->(DbSeek("VS3_QTDINI"))  
	If Alltrim(SX3->X3_USADO) <> Alltrim(X3_USADO_EMUSO) .or. Alltrim(SX3->X3_RESERV) <> Alltrim(X3_RESER)
		Aadd(aSX3,{'VS3',,'VS3_QTDINI',,,,,,,,,,,,X3_USADO_EMUSO,,,,X3_RESER,,,,,,,,,,,,,,,,,,,,,,,})
	EndIf
Endif
If SX3->(DbSeek("VS3_QTDATE"))  
	If Alltrim(SX3->X3_USADO) <> Alltrim(X3_USADO_EMUSO) .or. Alltrim(SX3->X3_RESERV) <> Alltrim(X3_RESER)
		Aadd(aSX3,{'VS3',,'VS3_QTDATE',,,,,,,,,,,,X3_USADO_EMUSO,,,,X3_RESER,,,,,,,,,,,,,,,,,,,,,,,})
	EndIf
Endif
If SX3->(DbSeek("VS3_QTDCON"))  
	If Alltrim(SX3->X3_USADO) <> Alltrim(X3_USADO_EMUSO) .or. Alltrim(SX3->X3_RESERV) <> Alltrim(X3_RESER)
		Aadd(aSX3,{'VS3',,'VS3_QTDCON',,,,,,,,,,,,X3_USADO_EMUSO,,,,X3_RESER,,,,,,,,,,,,,,,,,,,,,,,})
	EndIf
Endif

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 004267          Ё Autor Ё Andre Luis Almeida  Ё Data Ё 21/09/2015  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё Data da Realizacao / Observacao - VEIVM130                               //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//
If DbSeek('VAY_OBSTAR')
	If Alltrim(X3_USADO_EMUSO) <> Alltrim(SX3->X3_USADO) .or. Alltrim(X3_RESER) <> Alltrim(SX3->X3_RESERV)
		Aadd(aSX3,{'VAY',,'VAY_OBSTAR',,,,,,,,,,,,X3_USADO_EMUSO,,,,X3_RESER,,,,,,,,,,,,,,,,,,,,,,,})
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 004171          Ё Autor Ё Vinicius Gati       Ё Data Ё 28/09/2015  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё Adicionando mais um item no combo, backorder...                          //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//
if dbseek('VE6_INDREG')
	if AllTrim(X3_CBOX) == AllTrim("0=Requisicao de Compras;1=Vendas Perdidas;2=Bloqueio de Item;3=Reserva de Item")
		reclock("SX3",.f.)
		SX3->X3_CBOX := "0=Requisicao de Compras;1=Vendas Perdidas;2=Bloqueio de Item;3=Reserva de Item;4=BackOrder"
		msunlock()
	EndIf
EndIf		

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 004266          Ё Autor Ё Thiago              Ё Data Ё 23/12/2015  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё Alteracao no X3_TRIGGER do campo FJ_TIPPRC.                              //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//
if dbseek('FJ_TIPPRC')
	if AllTrim(X3_TRIGGER) <> "S"
		reclock("SX3",.f.)
		SX3->X3_TRIGGER := "S"
		msunlock()
	EndIf
EndIf		

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 004602          Ё Autor Ё Thiago              Ё Data Ё 29/12/2015  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё Alteracao: Campos Obrigatorio.        				                       //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//

if dbseek('VQ7_QTDPCM')
	if AllTrim(X3_RESERV) <> X3_OBRIGATR
		reclock("SX3",.f.)
		SX3->X3_RESERV := X3_OBRIGATR
		msunlock()
	EndIf
EndIf		
if dbseek('VQ8_QTDPCM')
	if AllTrim(X3_RESERV) <> X3_OBRIGATR
		reclock("SX3",.f.)
		SX3->X3_RESERV := X3_OBRIGATR
		msunlock()
	EndIf
EndIf		
if dbseek('VQM_QTDPCM')
	if AllTrim(X3_RESERV) <> X3_OBRIGATR
		reclock("SX3",.f.)
		SX3->X3_RESERV := X3_OBRIGATR
		msunlock()
	EndIf
EndIf		
             
//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 004664          Ё Autor Ё Thiago              Ё Data Ё 29/12/2015  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё Alteracao: Retirada do valid do campo VD9_CODDEF.                        //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//
if dbseek('VD9_CODCON')
	if AllTrim(X3_RELACAO) == 'If(Inclui,GetSXENum("VD7","VD7_CODDEF"),VD7->VD7_CODDEF)'
		reclock("SX3",.f.)
		SX3->X3_RELACAO := ""
		msunlock()
	EndIf
	if AllTrim(X3_WHEN) == 'Empty(M->VD9_CODCON)'
		reclock("SX3",.f.)
		SX3->X3_WHEN := ".F."
		msunlock()
	EndIf
EndIf		

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 004727          Ё Autor Ё Rubens Takahashi    Ё Data Ё 01/02/2016  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
If SX3->(DbSeek("VVF_TOTFRE"))  
	If Alltrim(SX3->X3_VALID) == 'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("NF_FRETE","VX000",M->VVF_VALFRE),VX000VLD())'  // Valid Errado
		Reclock("SX3",.f.)
		SX3->X3_VALID := 'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("NF_FRETE","VVG00",M->VVF_TOTFRE),VX000VLD())'
		MsUnLock()
	EndIf
Endif

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 004830       Ё Autor Ё Thiago					  Ё Data Ё 23/02/2016  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
If SX3->(DbSeek("VAI_CC"))  
	If Alltrim(SX3->X3_VALID) == '' 
		Reclock("SX3",.f.)
		SX3->X3_VALID := 'OA180CCTO()'
		MsUnLock()
	EndIf
Endif

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 004768       Ё Autor Ё Thiago					  Ё Data Ё 01/03/2016  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
If SX3->(DbSeek("B1_REMANE"))  
	If Alltrim(SX3->X3_CBOX) <> '0=NЦo;1=Sim' 
		Reclock("SX3",.f.)
		SX3->X3_CBOX := '0=NЦo;1=Sim' 
		SX3->X3_CBOXSPA := SX3->X3_CBOX
		SX3->X3_CBOXENG := SX3->X3_CBOX
		MsUnLock()
	EndIf
Endif

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 004937       Ё Autor Ё Manoel					  Ё Data Ё 11/03/2016  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
If SX3->(DbSeek("VAI_TAREXE")) .and. ( SX3->X3_USADO <> X3_USADO_EMUSO .or. SX3->X3_RESERV <> X3_RESER_ALTERA_TAM )
	RecLock("SX3", .F. )
	SX3->X3_USADO  := X3_USADO_EMUSO
	SX3->X3_RESERV := X3_RESER_ALTERA_TAM 
	SX3->X3_PICTURE:= "@!"
	MsUnlock()
	aHelpPor := {"Informe as tarefas que o usuario"," pode executar, (SEPARADAS POR BARRA)."," Exemplo: 000001/000003/000007/000011"}
	aHelpSpa :=	aHelpEng :=	aHelpPor
	PutHelp("PVAI_TAREXE",aHelpPor,aHelpEng,aHelpSpa,.T.)
Endif	

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 004984       Ё Autor Ё Manoel					  Ё Data Ё 15/03/2016  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
If SX3->(DbSeek("VS1_PGTFRE"))
	If Alltrim(SX3->X3_VALID) == 'Pertence("CFTS")'
		RecLock("SX3", .F. )
		SX3->X3_VALID  := 'Pertence("CFTS").and. OX001VLDENC()'
		MsUnlock()
	Endif	
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 004841       Ё Autor Ё Thiago					  Ё Data Ё 22/03/2016  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
If SX3->(DbSeek("VEN_CODITE"))
	If Alltrim(SX3->X3_VALID) == 'Vazio() .or. FG_VALIDA(,"SB1T7M->VEN_GRUITE+M->VEN_CODITE*") .or. PROMOKIT()'
		RecLock("SX3", .F. )
		SX3->X3_VALID  := ''
		MsUnlock()
	Endif	
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 004994        Ё Autor Ё Thiago					  Ё Data Ё 30/03/2016  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
If SX3->(DbSeek("VV0_CODTES"))
	If Alltrim(SX3->X3_PICTURE) == '999'
		RecLock("SX3", .F. )
		SX3->X3_PICTURE  := '@!'
		MsUnlock()
	Endif	
EndIf
If SX3->(DbSeek("VVA_CODTES"))
	If Alltrim(SX3->X3_PICTURE) == '999'
		RecLock("SX3", .F. )
		SX3->X3_PICTURE  := '@!'
		MsUnlock()
	Endif	
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 004896       Ё Autor Ё Manoel					  Data Ё 30/03/2016  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
If SX3->(DbSeek("VMJ_REGIAO"))
	If Alltrim(SX3->X3_VALID) <> 'FG_Seek("VCB","M->VMJ_REGIAO",1,.f.,"VMJ_DESREG","VCB_DESREG")'
		RecLock("SX3", .F. )
		SX3->X3_VALID  := 'FG_Seek("VCB","M->VMJ_REGIAO",1,.f.,"VMJ_DESREG","VCB_DESREG")'
		MsUnlock()
	Endif	
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 005183       Ё Autor Ё Manoel					  Data Ё 08/04/2016  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
If SX3->(DbSeek("VV0_TPFRET"))
	If Alltrim(SX3->X3_VALID) <> 'MaFisRef("NF_TPFRETE","VX001",M->VV0_TPFRET) .and. VX001RECALC()'
		RecLock("SX3", .F. )
		SX3->X3_VALID  := 'MaFisRef("NF_TPFRETE","VX001",M->VV0_TPFRET) .and. VX001RECALC()'
		MsUnlock()
	Endif	
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 004513       Ё Autor Ё Thiago      				 Data Ё 12/04/2016  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
If SX3->(DbSeek("VDR_OPER"))
	If Alltrim(SX3->X3_VALID) == 'Vazio() .or. ExistCpo("SX5","DJ"+M->VDR_OPER) .or. OM020VR()'
		RecLock("SX3", .F. )
		SX3->X3_VALID  := 'OM020OPER().and.(Vazio() .or. ExistCpo("SX5","DJ"+M->VDR_OPER) .or. OM020VR())'
		MsUnlock()
	Endif	
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 005012       Ё Autor Ё Renato Vinicius	      Data Ё 25/04/2016  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
If SX3->(DbSeek("VS3_TESENT"))
	If alltrim(SX3->X3_WHEN) == 'M->VS1_TIPORC == "3"'
		reclock("SX3",.f.)
		SX3->X3_WHEN := 'If(FunName()<>"OFIOM430",M->VS1_TIPORC == "3",.t.)'
		msunlock()
	Endif	
EndIf

If SX3->(DbSeek("VS3_TESSAI"))
	If alltrim(SX3->X3_WHEN) == 'M->VS1_TIPORC == "3"'
		reclock("SX3",.f.)
		SX3->X3_WHEN := 'If(FunName()<>"OFIOM430",M->VS1_TIPORC == "3",.t.)'
		msunlock()
	Endif
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 005231       Ё Autor Ё Renato Vinicius		  Data Ё 05/05/2016  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
If SX3->(DbSeek("VVF_ESPECI")) .and. ( SX3->X3_USADO <> X3_USADO_EMUSO )
	RecLock("SX3", .F. )
	SX3->X3_USADO  := X3_USADO_EMUSO
	MsUnlock()
Endif

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 005297       Ё Autor Ё Renato Vinicius		  Data Ё 23/05/2016  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
If DbSeek("VAI_APRVLM")
	If Alltrim(SX3->X3_CBOX) <> '0=NЦo aprova;1=Descontos;2=Margem;3=Todos'
		Reclock("SX3",.f.)
			SX3->X3_CBOX  := '0=NЦo aprova;1=Descontos;2=Margem;3=Todos'
			SX3->X3_CBOXSPA := SX3->X3_CBOX
			SX3->X3_CBOXENG := SX3->X3_CBOX
		MsUnLock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 005097       Ё Autor Ё Andre Luis Almeida       Data Ё 10/06/2016  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
If DbSeek("VAI_CANVEI") // Necessario alterar o HELP para o novo conceito do campo ( 3 = Apenas Cancela Atendimento )
	If Alltrim(SX3->X3_TITULO) == "Cancel.Atend"
		Reclock("SX3",.f.)
			SX3->X3_TITULO := "Canc.Atend."
			SX3->X3_TITSPA := SX3->X3_TITULO
			SX3->X3_TITENG := SX3->X3_TITULO
		MsUnLock()
		aHelpPor := {	"Informe se o usuАrio tem permissЦo para",;
						"Cancelar/Voltar o Atendimento. As",;
						"opГУes para preenchimento sЦo:",;
						"0 = UsuАrio sem permissЦo",;
						"1 = Voltar Atendimento",;
						"2 = Cancelar/Voltar Atendimento",;
						"3 = Cancelar Atendimento",;
						" ",;
						"APOLRF - Cada posiГЦo И correspondente",;
						"a um status do Atendimento:",;
						"A = Aberto (1a.posiГЦo)",;
						"P = Pendente aprovaГЦo (2a.posiГЦo)",;
						"O = PrИ-aprovado (3a. posiГЦo)",;
						"L = Aprovado (4a.posiГЦo)",;
						"R = Reprovado (5a.posiГЦo)",;
						"F = Finalizado (6a.posiГЦo)",;
						" ",;
						"Campo formado por 6 posiГУes",;
						"APOLRF, sendo que em cada posiГЦo",;
						"deve ser informada uma das opГУes",;
						"(0 ou 1 ou 2 ou 3). Exemplo: 210003."}
		aHelpSpa :=	aHelpEng :=	aHelpPor
		PutHelp("PVAI_CANVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 005460       Ё Autor Ё Thiago			    	  Data Ё 25/07/2016  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
If SX3->(DbSeek("VO3_DESINC")) .and. ( Alltrim(SX3->X3_INIBRW)  <> 'Posicione("VST",1,xFilial("VST")+"2"+VO3->(VO3_NUMOSV+VO3_SEQINC),"VST_DESINC")' )
	RecLock("SX3", .F. )
	SX3->X3_INIBRW  := 'Posicione("VST",1,xFilial("VST")+"2"+VO3->(VO3_NUMOSV+VO3_SEQINC),"VST_DESINC")'
	MsUnlock()
Endif
If SX3->(DbSeek("VSJ_DESINC")) .and. ( Alltrim(SX3->X3_INIBRW)  <> 'Posicione("VST",1,xFilial("VST")+"1"+VSJ->(VSJ_NUMORC+VSJ_SEQINC),"VST_DESINC")' )
	RecLock("SX3", .F. )
	SX3->X3_INIBRW  := 'Posicione("VST",1,xFilial("VST")+"1"+VSJ->(VSJ_NUMORC+VSJ_SEQINC),"VST_DESINC")'
	MsUnlock()
Endif

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 004642          Ё Autor Ё Andre Luis            Data Ё 10/08/2016  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
If SX3->(DbSeek("VS4_VALSER")) 
	If ( Alltrim(SX3->X3_WHEN) == 'VOK->VOK_INCMOB$"23"' ) .or. ( Alltrim(SX3->X3_VALID) == "FS_TOTSRV()" ) .or. ( Alltrim(SX3->X3_TITULO) == "Vl Servico" )
		RecLock("SX3", .F. )
		SX3->X3_WHEN    := 'VOK->VOK_INCMOB=="7"'
		SX3->X3_VALID   := ''
		SX3->X3_TITULO  := 'Vlr Fixo Srv'
		SX3->X3_TITSPA  := 'Vlr Fixo Srv'
		SX3->X3_TITENG  := 'Vlr Fixo Srv'
		SX3->X3_DESCRIC := 'Valor Fixo ServiГo'
		SX3->X3_DESCSPA := 'Valor Fixo ServiГo'
		SX3->X3_DESCENG := 'Valor Fixo ServiГo'
		MsUnlock()
	EndIf
EndIf
If SX3->(DbSeek("VS4_KILROD"))
	If ( Alltrim(SX3->X3_VALID) == "FS_TOTSRV()" )
		RecLock("SX3", .F. )
		SX3->X3_VALID := ''
		MsUnlock()
	EndIf
EndIf
If SX3->(DbSeek("VS4_TEMPAD"))
	If ( Alltrim(SX3->X3_VALID) == "FS_TOTSRV()" )
		RecLock("SX3", .F. )
		SX3->X3_VALID := ''
		MsUnlock()
	EndIf
EndIf
If SX3->(DbSeek("VS4_PERDES"))
	If ( Alltrim(SX3->X3_VALID) == "POSITIVO().AND.FS_TOTSRV()" )
		RecLock("SX3", .F. )
		SX3->X3_VALID := 'POSITIVO()'
		MsUnlock()
	EndIf
EndIf
If SX3->(DbSeek("VS4_VALDES"))
	If ( Alltrim(SX3->X3_VALID) == "FS_TOTSRV()" )
		RecLock("SX3", .F. )
		SX3->X3_VALID := ''
		MsUnlock()
	EndIf
EndIf
If SX3->(DbSeek("VOK_INCMOB"))
	If ( Alltrim(SX3->X3_VALID) <> 'Pertence("01234567")' )
		RecLock("SX3", .F. )
		SX3->X3_VALID   := 'Pertence("01234567")'
		SX3->X3_CBOX    := '0=M.Obra Gratuita;1=M.Obra;2=Srv.Terceiro;3=Vlr.Livre c/Base na Tabela;4=Retorno Srv.;5=Km Socorro;6=Franquia;7=Vlr.Informado'
		SX3->X3_CBOXSPA := '0=M.Obra Gratuita;1=M.Obra;2=Srv.Terceiro;3=Vlr.Livre c/Base na Tabela;4=Retorno Srv.;5=Km Socorro;6=Franquia;7=Vlr.Informado'
		SX3->X3_CBOXENG := '0=M.Obra Gratuita;1=M.Obra;2=Srv.Terceiro;3=Vlr.Livre c/Base na Tabela;4=Retorno Srv.;5=Km Socorro;6=Franquia;7=Vlr.Informado'
		MsUnlock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 005664          Ё Autor Ё Thiago	             Data Ё 18/10/2016  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
If SX3->(DbSeek("VO4_DESINC"))
	If ( Alltrim(SX3->X3_INIBRW) <> 'POSICIONE("VST",1,xFilial("VST")+"2"+VO4->(VO4_NUMOSV+VO4_SEQINC),"VST_DESINC")' )
		RecLock("SX3", .F. )
		SX3->X3_INIBRW := 'POSICIONE("VST",1,xFilial("VST")+"2"+VO4->(VO4_NUMOSV+VO4_SEQINC),"VST_DESINC")'
		MsUnlock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 005837          Ё Autor Ё Thiago	             Data Ё 20/10/2016  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
If DbSeek("VAI_PERVDF")
   If Alltrim(SX3->X3_RELACAO) <> '"1"'
	   Aadd(aSX3,{'VAI',,'VAI_PERVDF',,,,,,,,,,,,,'"1"',,,,,,,,,,,,,,,,,,,,,,,,,,})
   EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 005737          Ё Autor Ё Thiago	             Data Ё 14/12/2016  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
If DbSeek("VO1_FUNABE")
	if AllTrim(SX3->X3_RESERV) <> Alltrim(X3_OBRIGATR)
		reclock("SX3",.f.)
		SX3->X3_RESERV := X3_OBRIGATR
		msunlock()
	EndIf
EndIf
//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 005584          Ё Autor Ё Thiago	             Data Ё 06/01/2017  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
If DbSeek("VS3_CENCUS")
	if  AllTrim(SX3->X3_WHEN) == '' .or. AllTrim(SX3->X3_WHEN) == 'M->VS1_TIPORC == "1"'
		reclock("SX3",.f.)
		SX3->X3_WHEN := 'M->VS1_TIPORC == "1" .or. M->VS1_TIPORC == "3"'
		msunlock()
	EndIf
EndIf
If DbSeek("VS3_CONTA")
	if AllTrim(SX3->X3_WHEN) == '' .or. AllTrim(SX3->X3_WHEN) == 'M->VS1_TIPORC == "1"'
		reclock("SX3",.f.)
		SX3->X3_WHEN := 'M->VS1_TIPORC == "1" .or. M->VS1_TIPORC == "3"'
		msunlock()
	EndIf
EndIf
If DbSeek("VS3_ITEMCT")
	if AllTrim(SX3->X3_WHEN) == '' .or. AllTrim(SX3->X3_WHEN) == 'M->VS1_TIPORC == "1"'
		reclock("SX3",.f.)
		SX3->X3_WHEN := 'M->VS1_TIPORC == "1" .or. M->VS1_TIPORC == "3"'
		msunlock()
	EndIf
EndIf
If DbSeek("VS3_CLVL")
	if AllTrim(SX3->X3_WHEN) == '' .or. AllTrim(SX3->X3_WHEN) == 'M->VS1_TIPORC == "1"'
		reclock("SX3",.f.)
		SX3->X3_WHEN := 'M->VS1_TIPORC == "1" .or. M->VS1_TIPORC == "3"'
		msunlock()
	EndIf
EndIf

If DbSeek("DF_PRODUTO") 
	if  Empty(SX3->X3_F3)
		reclock("SX3",.f.)
		SX3->X3_F3 := "SB1"
		msunlock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 005584          Ё Autor Ё Thiago	             Data Ё 06/01/2017  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
If DbSeek("VS3_CENCUS")
	if AllTrim(SX3->X3_WHEN) == 'M->VS1_TIPORC == "1" .or. M->VS1_TIPORC == "3"'
		reclock("SX3",.f.)
		SX3->X3_WHEN := 'M->VS1_TIPORC != "2"'
		msunlock()
	EndIf
EndIf
If DbSeek("VS3_CONTA")
	if AllTrim(SX3->X3_WHEN) == 'M->VS1_TIPORC == "1" .or. M->VS1_TIPORC == "3"'
		reclock("SX3",.f.)
		SX3->X3_WHEN := 'M->VS1_TIPORC != "2"'
		msunlock()
	EndIf
EndIf
If DbSeek("VS3_ITEMCT")
	if AllTrim(SX3->X3_WHEN) == 'M->VS1_TIPORC == "1" .or. M->VS1_TIPORC == "3"'
		reclock("SX3",.f.)
		SX3->X3_WHEN := 'M->VS1_TIPORC != "2"'
		msunlock()
	EndIf
EndIf
If DbSeek("VS3_CLVL")
	if AllTrim(SX3->X3_WHEN) == 'M->VS1_TIPORC == "1" .or. M->VS1_TIPORC == "3"'
		reclock("SX3",.f.)
		SX3->X3_WHEN := 'M->VS1_TIPORC != "2"'
		msunlock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 006573          Ё Autor Ё Andre Luis Almeida    Data Ё 24/04/2017  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
If DbSeek("VV1_CHASSI")
	If Alltrim(SX3->X3_VALID) == Alltrim('NaoVazio() .and. ExistChav("VV1",M->VV1_CHASSI,2,"EXICHASSI") .and. VEIVA600()')
		reclock("SX3",.f.)
		SX3->X3_VALID := 'NaoVazio() .and. ExistChav("VV1",ltrim(M->VV1_CHASSI),2,"EXICHASSI") .and. VEIVA600()'
		msunlock()
	EndIf
EndIf


//////////////////////////////////////////////////////
//ESSE TRECHO DEVE SEMPRE FICAR POR ULTIMO NA FUNCAO//
//////////////////////////////////////////////////////

If len(aSX3) > 0
	DbSelectArea("SX3")
	DbSetOrder(2)
	For ni := 1 To Len(aSX3)
		If !Empty(aSX3[ni,3])
			If DbSeek(aSX3[ni,3])
				RecLock("SX3",.f.)
				For nj := 1 To Len(aSX3[ni])
					If FieldPos(aEstrut[nj])>0 .and. aSX3[ni,nj] # NIL
						FieldPut(FieldPos(aEstrut[nj]),aSX3[ni,nj])
					EndIf
				Next
				MsUnLock()
			EndIf
		EndIf
	Next
	SX3->(dbSetOrder(1))
EndIf


Return()



/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё VEIAtuSIX Ё Autor Ё Andre Luis Almeida  Ё Data Ё 18/10/10 Ё╠╠
╠╠цддддддддддедддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Funcao de processamento da gravacao do SIX INDICES        Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function VEIAtuSIX()
Local aEstrut := {}
Local aSix    := {}
Local ni      := 0
Local nj      := 0
aEstrut := {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}
//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё FNC | 0000000000/2010 Ё Autor Ё                     Ё Data Ё   /  /   Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao                                                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//Aadd(aSIX,{'XXX','1','XXX_FILIAL+XXX_CODIGO','Codigo','Codigo','Codigo','S','','',''})
If len(aSIX) > 0
	DbSelectArea("SIX")
	DbSetOrder(1)
	For ni := 1 To Len(aSIX)
		If !Empty(aSIX[ni,1])
			If DbSeek(aSIX[ni,1]+aSIX[ni,2])
				RecLock("SIX",.f.)
				For nj := 1 To Len(aSIX[ni])
					If FieldPos(aEstrut[nj])>0 .and. aSIX[ni,nj] # NIL
						FieldPut(FieldPos(aEstrut[nj]),aSIX[ni,nj])
					EndIf
				Next
				MsUnLock()                         
			EndIf
		EndIf
	Next
EndIf
Return

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё VEIAtuSX1 Ё Autor Ё Andre Luis Almeida  Ё Data Ё 18/10/10 Ё╠╠
╠╠цддддддддддедддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Funcao de processamento da gravacao do SX1 PERGUNTES      Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function VEIAtuSX1()
Local aEstrut := {}
Local aSX1    := {}
Local cSX1    := ""
Local ni      := 0
Local nj      := 0
//Local nTam    := Len(SX1->X1_GRUPO)
aEstrut := {"X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_GRPSXG","X1_PYME"}
//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё FNC | 0000000000/2010 Ё Autor Ё                     Ё Data Ё   /  /   Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao                                                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//aAdd(aSX1,{PadR("VVVXXX",nTam), "01", "Tipo de Veiculo", "Tipo de Veiculo", "Tipo de Veiculo","MV_CH1","N",1,0,2,"C","","MV_PAR01","Passeio","Passeio","Passeio","","","Utilitario","Utilitario","Utilitario", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })

dbSelectArea("SX1")
dbSetOrder(1)

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 000353          Ё Autor Ё Andre Luis Almeida  Ё Data Ё 28/09/11 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Retirado de dentro do fonte OFIOM430                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSX1 := left("OFM430"+space(10),len(SX1->X1_GRUPO))
If dbSeek(cSX1+"03")               //FNC - 6963/2010 - BOBY - 29/03/10
	If SX1->X1_TAMANHO <> TAMSX3("VS3_FILIAL")[1]
		RecLock("SX1",.F.)
			SX1->X1_TAMANHO := TAMSX3("VS3_FILIAL")[1]
		MsUnlock()
	EndIf
EndIf
If dbSeek(cSX1+"05")
	If Alltrim(SX1->X1_VALID) <> "OM430FIL()"
		RecLock("SX1",.F.)
			SX1->X1_VALID := "OM430FIL()"
		MsUnlock()
	EndIf
EndIf
If dbSeek(cSX1+"06")
	If Alltrim(SX1->X1_PERGUNT) <> "Armazem Destino" .or. Alltrim(SX1->X1_VALID) <> "OM430ARMAZ()"
		RecLock("SX1",.f.)
			SX1->X1_PERGUNT := "Armazem Destino"
			SX1->X1_VALID   := "OM430ARMAZ()"
		MsUnlock()
	EndIf
EndIf
If dbSeek(cSX1+"07")
	If Alltrim(SX1->X1_VALID) <> "OM430TPOPER()"
		RecLock("SX1",.f.)
			SX1->X1_VALID   := "OM430TPOPER()"
		MsUnlock()
	EndIf
EndIf
cSX1 := left("VIA040B"+space(10),len(SX1->X1_GRUPO))
If dbSeek(cSX1+"01")               //FNC - 6963/2010 - BOBY - 29/03/10
	If Alltrim(SX1->X1_VALID) <> "OM430CONDPG()"
		RecLock("SX1",.F.)
			SX1->X1_VALID := "OM430CONDPG()"
		MsUnlock()
	EndIf
EndIf
If dbSeek(cSX1+"02")               //FNC - 6963/2010 - BOBY - 29/03/10
	If !Empty(SX1->X1_VALID)
		RecLock("SX1",.F.)
			SX1->X1_VALID := ""
		MsUnlock()
	EndIf
EndIf
cSX1 := left("OFR290"+space(10),len(SX1->X1_GRUPO))
If dbSeek(cSX1+"04")               //FNC - 00000001875/2012 - INT 000680 - THIAGO - 08/02/12
	If Alltrim(SX1->X1_VALID) <> ""
		RecLock("SX1",.F.)
			SX1->X1_VALID := ""
		MsUnlock()
	EndIf
EndIf


cSX1 := left("ATDCLI"+space(10),len(SX1->X1_GRUPO))
If dbSeek(cSX1+"01")               //FNC - 00000002065/2012 - INT 000707 - THIAGO - 17/02/2012
	If Alltrim(SX1->X1_VALID) <> 'NaoVazio() .and. FG_SEEK("VS5","MV_PAR01",1,.F.)'
		RecLock("SX1",.F.)
			SX1->X1_VALID := 'NaoVazio() .and. FG_SEEK("VS5","MV_PAR01",1,.F.)'
		MsUnlock()
	EndIf
EndIf

//CI - 1493 - THIAGO - 31/07/2013
cSX1 := left("OFR600"+space(10),len(SX1->X1_GRUPO))
If dbSeek(cSX1+"05")               
	If Alltrim(SX1->X1_VALID) <> 'vazio() .or. FG_Seek("VON","MV_PAR05",1,.f.)'
		RecLock("SX1",.F.)
			SX1->X1_VALID := 'vazio() .or. FG_Seek("VON","MV_PAR05",1,.f.)'
		MsUnlock()
	EndIf
EndIf
cSX1 := left("OFR600"+space(10),len(SX1->X1_GRUPO))
If dbSeek(cSX1+"05")               
	If Alltrim(SX1->X1_VALID) <> 'vazio() .or. FG_Seek("VON","MV_PAR05",1,.f.)'
		RecLock("SX1",.F.)
			SX1->X1_VALID := 'vazio() .or. FG_Seek("VON","MV_PAR05",1,.f.)'
		MsUnlock()
	EndIf
EndIf
cSX1 := left("OFR600"+space(10),len(SX1->X1_GRUPO))
If dbSeek(cSX1+"08")               
	If Alltrim(SX1->X1_VALID) <> 'FG_Seek("SA1","MV_PAR08",1,.f.) .or. vazio()'
		RecLock("SX1",.F.)
			SX1->X1_VALID := 'FG_Seek("SA1","MV_PAR08",1,.f.) .or. vazio()'
		MsUnlock()
	EndIf
EndIf                                                                         

DbSelectArea("SX1")
DbSetOrder(1)
if DbSeek(LEFT("OFR600"+SPACE(LEN(SX1->X1_GRUPO)),LEN(SX1->X1_GRUPO))+ "02")
	If alltrim(SX1->X1_TIPO) == "N"
		reclock("SX1",.f.)
			SX1->X1_TIPO := "C"
			SX1->X1_TAMANHO := 4
		msunlock()
	EndIf   
EndIf 
DbSelectArea("SX1")
DbSetOrder(1)
if DbSeek(LEFT("OFR600"+SPACE(LEN(SX1->X1_GRUPO)),LEN(SX1->X1_GRUPO))+ "04")
	If alltrim(SX1->X1_TIPO) == "N"
		reclock("SX1",.f.)
			SX1->X1_TIPO := "C"
			SX1->X1_TAMANHO := 4
		msunlock()
	EndIf   
EndIf
     
DbSelectArea("SX1")     // ANTONIO - FNC 24441 - DEIXAR TAMANHO NO SX1 IGUAL AO DO SA1->A1_NOME 
DbSetOrder(1)
if DbSeek(LEFT("OFR600"+SPACE(LEN(SX1->X1_GRUPO)),LEN(SX1->X1_GRUPO))+ "10")
	If alltrim(SX1->X1_TAMANHO) <> '40'
		reclock("SX1",.f.)
		SX1->X1_TIPO := "C"
		SX1->X1_TAMANHO := 40
		msunlock()
	EndIf   
EndIf

///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

If len(aSX1) > 0
	DbSelectArea("SX1")
	DbSetOrder(1)
	For ni := 1 To Len(aSX1)
		If !Empty(aSX1[ni,1])
			DbSeek(aSX1[ni,1]+aSX1[ni,2])
			RecLock("SX1",!Found())
			For nj := 1 To Len(aSX1[ni])
				If FieldPos(aEstrut[nj])>0 .and. aSX1[ni,nj] # NIL
					FieldPut(FieldPos(aEstrut[nj]),aSX1[ni,nj])
				EndIf
			Next
			MsUnLock()
		EndIf
	Next
EndIf
dbSelectArea("SX1")
dbSetOrder(1)
if dbSeek(left("OFI900"+space(10),LEN(SX1->X1_GRUPO)))   
   While !Eof() .and. SX1->X1_GRUPO ==  left("OFI900"+space(10),LEN(SX1->X1_GRUPO))  
       if Alltrim(SX1->X1_PERGUNT) == ''
	        RecLock("SX1",.F.,.T.)
    	    dbdelete()   
       		MsUnlock()
       Endif	
       dbSelectArea("SX1")
       dbSkip()
   Enddo    
Endif
dbSelectArea("SX1")
dbSetOrder(1)
if DbSeek(LEFT("OFP140"+SPACE(LEN(SX1->X1_GRUPO)),LEN(SX1->X1_GRUPO))+ "03")
	If alltrim(SX1->X1_F3) <> ""
		reclock("SX1",.f.)
		SX1->X1_F3 := ""
		msunlock()
	EndIf   
EndIf   
dbSelectArea("SX1")
dbSetOrder(1)
if DbSeek(LEFT("OFP140"+SPACE(LEN(SX1->X1_GRUPO)),LEN(SX1->X1_GRUPO))+ "04")
	If alltrim(SX1->X1_F3) <> ""
		reclock("SX1",.f.)
		SX1->X1_F3 := ""
		msunlock()
	EndIf   
EndIf   

Return

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё VEIAtuSX5 Ё Autor Ё Andre Luis Almeida  Ё Data Ё 18/10/10 Ё╠╠
╠╠цддддддддддедддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Funcao de processamento da gravacao do SX5 TABELA PADRAO  Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function VEIAtuSX5()
Local aEstrut := {}
Local aSX5    := {}
Local cFilSX5 := ""
Local ni      := 0
Local nj      := 0
aEstrut := { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}

DbSelectArea("SX5")
DbSetOrder(1)
cFilSX5 := xFilial("SX5")

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё FNC | 0000000000/2010 Ё Autor Ё                     Ё Data Ё   /  /   Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao                                                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//aAdd(aSX5,{cFilSX5,'00','XX','Tipos da Tabela XX','Tipos da Tabela XX','Tipos da Tabela XX'})
//aAdd(aSX5,{cFilSX5,'XX','01','Tipo 1','Tipo 1','Tipo 1' })
//aAdd(aSX5,{cFilSX5,'XX','02','Tipo 2','Tipo 2','Tipo 2' })

////////////////////////////////
// RODAR SOMENTE NA VERSAO 10 //
////////////////////////////////
If cGetVersao == "P10"


	//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
	//Ё FNC | 0000000000/2010 Ё Autor Ё                     Ё Data Ё   /  /   Ё
	//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
	//Ё Descricao  Criar SX5 com a descricao das fases do orcament            Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

	If !SX5->(DbSeek( cFilSX5 + "00" + "VU" ))
		aAdd(aSX5,{cFilSX5,'00','VU','Descricao Fases Orcamento','Descricao Fases Orcamento','Descricao Fases Orcamento'})
		aAdd(aSX5,{cFilSX5,'VU','0','Orcamento Digitado','Orcamento Digitado','Orcamento Digitado' })
		aAdd(aSX5,{cFilSX5,'VU','2','Margem Pendente','Margem Pendente','Margem Pendente' })
		aAdd(aSX5,{cFilSX5,'VU','3','Avaliacao de Credito','Avaliacao de Credito','Avaliacao de Credito' })
		aAdd(aSX5,{cFilSX5,'VU','4','Aguardando Separacao','Aguardando Separacao','Aguardando Separacao' })
		aAdd(aSX5,{cFilSX5,'VU','5','Aguardando Lib.Diverg.','Aguardando Lib.Diverg.','Aguardando Lib.Diverg.' })
		aAdd(aSX5,{cFilSX5,'VU','F','Liberado p/ Faturamento','Liberado p/ Faturamento','Liberado p/ Faturamento' })
		aAdd(aSX5,{cFilSX5,'VU','I','Importado para O.S.','Importado para O.S.','Importado para O.S.' })
		aAdd(aSX5,{cFilSX5,'VU','C','Cancelado','Cancelado','Cancelado' })
		aAdd(aSX5,{cFilSX5,'VU','X','Faturado','Faturado','Faturado' })
	EndIf

EndIf


//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | nao existe CI   Ё Autor Ё Andre Luis          Ё Data Ё 07/08/12 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Inserir os registros da Tabela 'VM' no SX5 ( vai subir no CI 001084 ) Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !DbSeek( cFilSX5 + "VM" + "000001" )
	aAdd(aSX5,{cFilSX5,'VM','000001','CANCELAMENTO DE ATENDIMENTO DE VEICULO','CANCELAMENTO DE ATENDIMENTO DE VEICULO','CANCELAMENTO DE ATENDIMENTO DE VEICULO' })
EndIf
If !DbSeek( cFilSX5 + "VM" + "000002" )
	aAdd(aSX5,{cFilSX5,'VM','000002','CANCELAMENTO DE ORDEM DE SERVIгO','CANCELAMENTO DE ORDEM DE SERVIгO','CANCELAMENTO DE ORDEM DE SERVIгO' })
EndIf
If !DbSeek( cFilSX5 + "VM" + "000003" )
	aAdd(aSX5,{cFilSX5,'VM','000003','CANCELAMENTO DE AGENDAMENTO DE OFICINA','CANCELAMENTO DE AGENDAMENTO DE OFICINA','CANCELAMENTO DE AGENDAMENTO DE OFICINA' })
EndIf
If !DbSeek( cFilSX5 + "VM" + "000004" )
	aAdd(aSX5,{cFilSX5,'VM','000004','CANCELAMENTO DE ORгAMENTO','CANCELAMENTO DE ORгAMENTO','CANCELAMENTO DE ORгAMENTO' })
EndIf
If !DbSeek( cFilSX5 + "VM" + "000005" )
	aAdd(aSX5,{cFilSX5,'VM','000005','MANUTENгцO DE ATENDIMENTO DE VEICULO','MANUTENгцO DE ATENDIMENTO DE VEICULO','MANUTENгцO DE ATENDIMENTO DE VEICULO' })
EndIf
If !DbSeek( cFilSX5 + "VM" + "000006" )
	aAdd(aSX5,{cFilSX5,'VM','000006','PAUSA NO SERVIгO','PAUSA NO SERVIгO','PAUSA NO SERVIгO' })
EndIf
If !DbSeek( cFilSX5 + "VM" + "000007" )
	aAdd(aSX5,{cFilSX5,'VM','000007','PESQ. SATISFAгцO NцO REALIZADA','PESQ. SATISFAгцO NцO REALIZADA','PESQ. SATISFAгцO NцO REALIZADA' })
EndIf
If !DbSeek( cFilSX5 + "VM" + "000008" )
	aAdd(aSX5,{cFilSX5,'VM','000008','DESCONTOS','DESCONTOS','DESCONTOS' })
EndIf
If !DbSeek( cFilSX5 + "VM" + "000009" )
	aAdd(aSX5,{cFilSX5,'VM','000009','MARGEM DE LUCRO','MARGEM DE LUCRO','MARGEM DE LUCRO' })
EndIf
If !DbSeek( cFilSX5 + "VM" + "000010" )
	aAdd(aSX5,{cFilSX5,'VM','000010','ENCERRAMENTO DE CONTATO CEV','ENCERRAMENTO DE CONTATO CEV','ENCERRAMENTO DE CONTATO CEV' })
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | Chamado: 000376 Ё Autor Ё Andre Luis          Ё Data Ё 22/09/11 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Retirado de dentro do fonte VEIVR050                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !DbSeek( cFilSX5 + "00" + "V4" )
	aAdd(aSX5,{cFilSX5,'00','V4','MODALIDADE VENDA','MODALIDADE VENDA','MODALIDADE VENDA'})
	aAdd(aSX5,{cFilSX5,'V4','0','NOVOS ESTOQUE','NOVOS ESTOQUE','NOVOS ESTOQUE'})
	aAdd(aSX5,{cFilSX5,'V4','1','SEMI-NOVOS','SEMI-NOVOS','SEMI-NOVOS'})
	aAdd(aSX5,{cFilSX5,'V4','2','NOVOS ESPECIAIS','NOVOS ESPECIAIS','NOVOS ESPECIAIS'})
	aAdd(aSX5,{cFilSX5,'V4','3','NOVOS VDI','NOVOS VDI','NOVOS VDI'})
	aAdd(aSX5,{cFilSX5,'V4','4','CONSIGNADOS','CONSIGNADOS','CONSIGNADOS'})
	aAdd(aSX5,{cFilSX5,'V4','5','ASS. TECNICA','ASS. TECNICA','ASS. TECNICA'})
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 004171          Ё Autor Ё Vinicius Gati       Ё Data Ё 12/12/15 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Novo motivo de cancelamento para backorder                            Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !DbSeek( cFilSX5 + "VM" + "000015" )
	aAdd(aSX5,{cFilSX5,'VM','000015','CANCELAMENTO DE BACKORDER','CANCELAMENTO DE BACKORDER','CANCELAMENTO DE BACKORDER' })
EndIf


If Len(aSX5) > 0
	DbSelectArea("SX5")
	DbSetOrder(1)
	For ni := 1 To Len(aSX5)
		If !Empty(aSX5[ni,2])
			DbSeek(aSX5[ni,1]+aSX5[ni,2]+aSX5[ni,3])
			RecLock("SX5",!Found())
			For nj := 1 To Len(aSX5[ni])
				If FieldPos(aEstrut[nj])>0 .and. aSX5[ni,nj] # NIL
					FieldPut(FieldPos(aEstrut[nj]),aSX5[ni,nj])
				EndIf
			Next
			MsUnLock()
		EndIf
	Next
EndIf
Return()

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё VEIAtuSX6 Ё Autor Ё Andre Luis Almeida  Ё Data Ё 18/10/10 Ё╠╠
╠╠цддддддддддедддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Funcao de processamento da gravacao do SX6 PARAMETROS     Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function VEIAtuSX6()
Local aEstrut := {}
Local aSX6    := {}
Local ni      := 0
Local nj      := 0
aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  Ё 001010          Ё Autor Ё Manoel		        Ё Data Ё 09/05/12 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao: Alteracao no SX6 - MV_CHKQSUB                              Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("SX6")
DbSetOrder(1)
If DbSeek(space(len(SX6->X6_FIL))+"MV_CHKQSUB")
   If Alltrim(SX6->X6_DESCRIC) == "VERIFICA SE EXISTE QUANTIDADE EM ESTOQUE DO ITEM"
   	  RecLock("SX6",.f.)
   	  SX6->X6_DESCRIC := "Se <S>, verifica se hА Saldo do Item Substituido."
   	  SX6->X6_DESC1   := "Caso exista, IMPEDE a utilizaГЦo do Substituto."
   	  SX6->X6_DESC2   := "Se <N> verifica mas nЦo IMPEDE a utilizaГЦo"
   	  MsUnlock()
   Endif
Endif

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 001337          Ё Autor Ё Andre Luis Almeida  Ё Data Ё 03/09/12 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao: VISUALIZAR VIDEO NO ATENDIMENTO/VENDA DE VEICULOS E PECAS  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DbSeek(space(len(SX6->X6_FIL))+"MV_DIRFTGC")
	If Alltrim(SX6->X6_DESCRIC) == "Caminho/DiretСrio onde estЦo gravadas as Fotos dos" // antes era somente diretorio de FOTOS
   	  RecLock("SX6",.f.)
   	  SX6->X6_DESCRIC := "Caminho/DiretСrio onde estЦo gravadas Fotos/Videos" // agora eh FOTOS/VIDEOS
   	  SX6->X6_DESC1   := "dos Modulos de VeМculos, Oficina e Auto-PeГas.    "
   	  SX6->X6_DESC2   := "Arquivos suportados: PNG, JPG, MP4, WMV e AVI.    "
   	  MsUnlock()
	EndIf
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  Ё 002707          Ё Autor Ё Thiago		        Ё Data Ё 25/11/14 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao: Alteracao na desccricao do SX6 - MV_MIL0035                Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("SX6")
DbSetOrder(1)
If DbSeek(space(len(SX6->X6_FIL))+"MV_MIL0035")
	If Alltrim(SX6->X6_DESCRIC) <> "Quantidade de meses para retroagir, para "
		while !eof()
			If SX6->X6_VAR == "MV_MIL0035"
				RecLock("SX6",.f.)
				SX6->X6_TIPO    := "N"
				SX6->X6_DESCRIC := "Quantidade de meses para retroagir, para "
				SX6->X6_DESC1   := "alteraГЦo de bТnus em atendimentos jА "
				SX6->X6_DESC2   := "faturados."
				MsUnlock()
			Endif
			DbSKip()
		Enddo
	Endif
Endif

////////////////////////////////
// RODAR SOMENTE NA VERSAO 10 //
////////////////////////////////
If cGetVersao == "P10"

	//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
	//Ё FNC |00000021391/11-1 Ё Autor Ё Andre Luis Almeida  Ё Data Ё 31/08/11 Ё
	//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
	//Ё Descricao: Mostra todos os Bancos com suas respectivas Tabelas FI     Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	AADD(aSx6,{space(len(SX6->X6_FIL)),"MV_FIALLBC","C",	"Mostra todos os Bancos com as respectivas Tabelas ",;
															"Mostra todos os Bancos com as respectivas Tabelas ",;
															"Mostra todos os Bancos com as respectivas Tabelas ",;
															"FI na Tela do Atendimento quando nao for informado",;
															"FI na Tela do Atendimento quando nao for informado",;
															"FI na Tela do Atendimento quando nao for informado",;
															"o campo Banco na tela.",;
															"o campo Banco na tela.",;
															"o campo Banco na tela.",;
															"S","S","S","S","S"})
EndIf

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд©
//Ё CI  | 002417          Ё Autor Ё Caio                Ё Data Ё 28/03/14    Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд╢
//Ё Descricao: VERIFICAR O CONTEUDO DO PARAMETRO MV_PTITVEI                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддvддддды

If GetMv("MV_PTITVEI",.T.,)
	If Empty(Alltrim(GetMv("MV_PTITVEI")))
		PutMv("MV_PTITVEI","''")
	EndIf
EndIf

If len(aSX6) > 0
	DbSelectArea("SX6")
	DbSetOrder(1)
	For ni := 1 To Len(aSX6)
		If !Empty(aSX6[ni,2])
			If !DbSeek(aSX6[ni,1]+aSX6[ni,2])
				RecLock("SX6",!Found())
				For nj := 1 To Len(aSX6[ni])
					If FieldPos(aEstrut[nj])>0 .and. aSX6[ni,nj] # NIL
						FieldPut(FieldPos(aEstrut[nj]),aSX6[ni,nj])
					EndIf
				Next
			EndIf
			MsUnLock()
		EndIf
	Next
EndIf
Return()

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё VEIAtuSX7 Ё Autor Ё Andre Luis Almeida  Ё Data Ё 18/10/10 Ё╠╠
╠╠цддддддддддедддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Funcao de processamento da gravacao do SX7 GATILHOS       Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function VEIAtuSX7()
Local aEstrut := {}
Local aSX7    := {}
Local ni      := 0
Local nj      := 0
aEstrut := {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}
//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI | 004266/2015 Ё Autor Ё Thiago                   Ё Data Ё 23/12/15 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao: Gatilho no campo FJ_TIPPRC.                                Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aAdd(aSX7,{"FJ_TIPPRC ","001",'MT297FML("TRIGGER")',"FJ_TIPPRC","P","N","",0,"","S",""})
If len(aSX7) > 0
	DbSelectArea("SX7")
	DbSetOrder(1)
	For ni := 1 To Len(aSX7)
		If !Empty(aSX7[ni,1])
			DbSeek(aSX7[ni,1]+aSX7[ni,2])
			RecLock("SX7",!Found())
			For nj := 1 To Len(aSX7[ni])
				If FieldPos(aEstrut[nj])>0 .and. aSX7[ni,nj] # NIL
					FieldPut(FieldPos(aEstrut[nj]),aSX7[ni,nj])
				EndIf
			Next
			MsUnLock()
			DbSelectArea("SX3")
			DbSetOrder(2)
			If DbSeek(aSX7[ni,1])
				RecLock("SX3",.f.)
				SX3->X3_TRIGGER := "S"
			    MsUnLock()
			EndIf
			SX3->(dbSetOrder(1))
		EndIf
		DbSelectArea("SX7")
	Next
EndIf
//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд©
//Ё CI  | 002246          Ё Autor Ё Caio                Ё Data Ё 28/04/14    Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд╢
//Ё Descricao: ERRO AO VINCULAR UM OPCIONAL NO CADASTRO DE MODELO            Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддvддддды
DbSelectArea("SX7")
DbSetOrder(1)
If DbSeek("VVM_CODOPC"+"001")
	If AllTrim(SX7->X7_CDOMIN) != "VVM_VALOPC"
		RecLock("SX7",.f.)
		SX7->X7_REGRA	:= "VVW->VVW_VALOPC"
		SX7->X7_CDOMIN	:= "VVM_VALOPC"
		MsUnLock()
	EndIf
EndIf
//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд©
//Ё CI  | 005408          Ё Autor Ё Thiago               Ё Data Ё 22/06/16   Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд╢
//Ё Descricao: TROCA DO ALIAS.												           Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддvддддды
DbSelectArea("SX7")
DbSetOrder(1)
If DbSeek("VDE_CCTERP"+"001")
	If AllTrim(SX7->X7_ALIAS) != "CT1"
		RecLock("SX7",.f.)
		SX7->X7_ALIAS	:= "CT1"
		MsUnLock()
	EndIf
EndIf

DbSelectArea("SX7")
DbSetOrder(1)
If DbSeek("VVG_OPER  "+"001")
	if AllTrim(SX7->X7_REGRA) == 'MaTesInt(1,M->VVG_OPER,M->VVF_CODFOR,M->VVF_LOJA,"F",VX000RB1())' .AND. Alltrim(SX7->X7_PROPRI) <> "U"
		RecLock("SX7",.F.,.T.)
		dbdelete()   
		MsUnlock()
	Endif
Endif	

DbSelectArea("SX7")
DbSetOrder(1)
If DbSeek("VVA_OPER  "+"001")
	if AllTrim(SX7->X7_REGRA) == 'MaTesInt(2,M->VVA_OPER,M->VV0_CODCLI,M->VV0_LOJA,"C",VX001RB1())' .AND. Alltrim(SX7->X7_PROPRI) <> "U"
		RecLock("SX7",.F.,.T.)
		dbdelete()   
		MsUnlock()
	Endif
Endif	

Return()

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё VEIAtuSXA Ё Autor Ё Andre Luis Almeida  Ё Data Ё 18/10/10 Ё╠╠
╠╠цддддддддддедддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Funcao de processamento da gravacao do SXA FOLDERS        Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function VEIAtuSXA()
Local aEstrut := {}
Local aSXA    := {}
Local ni      := 0
Local nj      := 0
aEstrut:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}
//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё FNC | 0000000000/2010 Ё Autor Ё                     Ё Data Ё   /  /   Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao                                                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//AADD(aSXA,{"XXX","1","Folder 1","Folder 1","Folder 1","S"})
//AADD(aSXA,{"XXX","2","Folder 2","Folder 2","Folder 2","S"})
//AADD(aSXA,{"XXX","3","Folder 3","Folder 3","Folder 3","S"})
If len(aSXA) > 0
	DbSelectArea("SXA")
	DbSetOrder(1)
	For ni := 1 To Len(aSXA)
		If !Empty(aSXA[ni,1])
			DbSeek(aSXA[ni,1]+aSXA[ni,2])
			RecLock("SXA",!Found())
			For nj := 1 To Len(aSXA[ni])
				If FieldPos(aEstrut[nj])>0 .and. aSXA[ni,nj] # NIL
					FieldPut(FieldPos(aEstrut[nj]),aSXA[ni,nj])
				EndIf
			Next
			MsUnLock()
		EndIf
	Next
EndIf
Return()

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё VEIAtuSXB Ё Autor Ё Andre Luis Almeida  Ё Data Ё 18/10/10 Ё╠╠
╠╠цддддддддддедддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Funcao de processamento da gravacao do SXB CONSULTA PADRAOЁ╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function VEIAtuSXB()
Local aEstrut := {}
Local aSXB    := {}
Local ni      := 0
Local nj      := 0
Local nTam    := Len(SXB->XB_ALIAS)
aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё FNC | 0000000000/2010 Ё Autor Ё                     Ё Data Ё   /  /   Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao                                                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//Aadd(aSXB,{PadR("XXXZZZ",nTam),'1','01','DB','Modelo','Modelo','Modelo','XXX'})
//Aadd(aSXB,{PadR("XXXZZZ",nTam),'2','01','01','Marca + Modelo','Marca + Modelo','Brand + Model',''})
//Aadd(aSXB,{PadR("XXXZZZ",nTam),'2','02','06','Descricao','Descripcion','Description',''})
//Aadd(aSXB,{PadR("XXXZZZ",nTam),'4','01','01','Marca','Marca','Brand','XXX_CODMAR'})
//Aadd(aSXB,{PadR("XXXZZZ",nTam),'4','01','02','Modelo','Modelo','Model','XXX_MODVEI'})
//Aadd(aSXB,{PadR("XXXZZZ",nTam),'4','02','01','Marca','Marca','Brand','XXX_CODMAR'})
//Aadd(aSXB,{PadR("XXXZZZ",nTam),'4','02','02','Modelo','Modelo','Model','XXX_MODVEI'})
//Aadd(aSXB,{PadR("XXXZZZ",nTam),'5','01','  ','','','','XXX->XXX_MODVEI'})
//Aadd(aSXB,{PadR("XXXZZZ",nTam),'6','01','01','','','','XXX->XXX_GRUMOD == M->ZZZ_GRUMOD'})

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё INT | 000925          Ё Autor Ё Fabio               Ё Data Ё 12/04/12 Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao: ALTERACOES NO VEIFUPD                                      Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SXB->(DbSetOrder(1))
If !SXB->(Dbseek(PadR("VZP",nTam)+"6")) .or. ( "["+Alltrim(SXB->XB_CONTEM)+"]" <> "["+Alltrim("VZL->VZL_LOCAL==cArmPara")+"]" )
	Aadd(aSXB,{PadR("VZP",nTam),"1","01","DB","Localizacao Veiculo","Localizacao Veiculo","Localizacao Veiculo","VZL"})
	Aadd(aSXB,{PadR("VZP",nTam),"2","01","01","Localizacao","Localizacao" ,"Localizacao" ,""})
	Aadd(aSXB,{PadR("VZP",nTam),"4","01","01","Localizacao","Localizacao" ,"Localizacao" ,"VZL_LOCALI"})
	Aadd(aSXB,{PadR("VZP",nTam),"4","01","02","Capacidade","Capacidade" ,"Capacidade" ,"VZL_QTDMAX"})
	Aadd(aSXB,{PadR("VZP",nTam),"4","01","03","Qtd.Atual" ,"Qtd.Atual","Qtd.Atual","VZL_QTDATU"})
	Aadd(aSXB,{PadR("VZP",nTam),"5","01","  ","","","","VZL->VZL_LOCALI"})
	Aadd(aSXB,{PadR("VZP",nTam),"6","01","  ","","","","VZL->VZL_LOCAL==cArmPara"})
EndIf
If SXB->(Dbseek(PadR("VF2",nTam)+"6")) .and. ( "["+Alltrim(SXB->XB_CONTEM)+"]" <> "["+Alltrim("VF2->VF2_CODCLI+VF2->VF2_LOJA == SA1->A1_COD+SA1->A1_LOJA")+"]" )
	Aadd(aSXB,{PadR("VF2",nTam),"6","01","01","","","","VF2->VF2_CODCLI+VF2->VF2_LOJA == SA1->A1_COD+SA1->A1_LOJA"})
Endif
If SXB->(DbSeek(PadR("VX5",nTam)+"2")) .and. ( "["+Alltrim(SXB->XB_CONTEM)+"]" == "[FMX_VX5()]" ) 
	Aadd(aSXB,{PadR('VX5',nTam),'2','01','01',,,,'OFIOA560FL()'})
EndIf
If SXB->(DbSeek(PadR("VV2VSO",nTam)+"6")) .and. ( "["+Alltrim(SXB->XB_CONTEM)+"]" == "[VV2->VV2_CODMAR == M->VS0_CODMAR]" ) 
	Aadd(aSXB,{PadR('VV2VSO',nTam),'6','01','  ',,,,'VV2->VV2_CODMAR == M->VSO_CODMAR'})
EndIf
If SXB->(DbSeek(PadR("B21",nTam)+"7"+"01"+"  "))
	RecLock("SXB",.F.,.T.)
	dbdelete()
	MsUnlock()
	WriteSx2("SXB")
Endif
If SXB->(DbSeek(PadR("B21",nTam)+"7"+"02"+"  "))
	RecLock("SXB",.F.,.T.)
	dbdelete()
	MsUnlock()
	WriteSx2("SXB")
Endif

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 002561          Ё Autor Ё Thiago              Ё Data Ё17/09/2014Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao  Criacao da consulta padrao para codigo do item do kit.     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды    

If !SXB->(DbSeek(PadR("B14KIT",nTam)+"1"))
	Aadd(aSXB,{PadR("B14KIT",nTam),'1','01','DB','Cadastro de Itens','Archivo de Items','Item file','SB1'})
	Aadd(aSXB,{PadR("B14KIT",nTam),'2','01','07','Grp Item e Cod Item','Grp Item y Cod Item','Item grp and item cd',''})
	Aadd(aSXB,{PadR("B14KIT",nTam),'4','01','01','Grupo do Item','Grupo del Item','Item group','B1_GRUPO'})
	Aadd(aSXB,{PadR("B14KIT",nTam),'4','01','02','Codigo do Item','Codigo del Item','Item code','B1_CODITE'})
	Aadd(aSXB,{PadR("B14KIT",nTam),'4','01','03','Descricao','Descripcion','Description','B1_DESC'})
	Aadd(aSXB,{PadR("B14KIT",nTam),'5','01','','','','','SB1->B1_CODITE'})
	Aadd(aSXB,{PadR("B14KIT",nTam),'5','02','','','','','SB1->B1_DESC'})
	Aadd(aSXB,{PadR("B14KIT",nTam),'7','01','01','','','','xFilial("SB1")+M->VEH_GRUKIT'})
	Aadd(aSXB,{PadR("B14KIT",nTam),'7','02','01','','','','xFilial("SB1")+M->VEH_GRUKIT'})
Endif
If !SXB->(DbSeek(PadR("B08KIT",nTam)+"1"))
	Aadd(aSXB,{PadR("B08KIT",nTam),'1','01','DB','Cadastro de Itens','Archivo de Items','Item file','SB1'})
	Aadd(aSXB,{PadR("B08KIT",nTam),'2','01','07','Grp Item e Cod Item','Grp Item y Cod Item','Item grp and item cd',''})
	Aadd(aSXB,{PadR("B08KIT",nTam),'4','01','01','Grupo do Item','Grupo del Item','Item group','B1_GRUPO'})
	Aadd(aSXB,{PadR("B08KIT",nTam),'4','01','02','Codigo do Item','Codigo del Item','Item code','B1_CODITE'})
	Aadd(aSXB,{PadR("B08KIT",nTam),'4','01','03','Descricao','Descripcion','Description','B1_DESC'})
	Aadd(aSXB,{PadR("B08KIT",nTam),'5','01','','','','','SB1->B1_CODITE'})
	Aadd(aSXB,{PadR("B08KIT",nTam),'5','02','','','','','SB1->B1_DESC'})
	Aadd(aSXB,{PadR("B08KIT",nTam),'7','01','01','','','','xFilial("SB1")+M->VE8_GRUITE'})
	Aadd(aSXB,{PadR("B08KIT",nTam),'7','02','01','','','','xFilial("SB1")+M->VE8_GRUITE'})
Endif


                                     
//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 002794          Ё Autor Ё Thiago              Ё Data Ё15/10/2014Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao  Alteracao no retorno da consulta padrao do campo C7_TIPPED.Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды    
If SXB->(DbSeek(PadR("VEJPED",nTam)+"5"+"01"+"  ")) .and. Alltrim(SXB->XB_CONTEM) <> "VEJ->VEJ_TIPPED"
	Aadd(aSXB,{PadR("VEJPED",nTam),"5","01","  ","","","","VEJ->VEJ_TIPPED"})
Endif

//здддддбдддддддддддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©
//Ё CI  | 003197          Ё Autor Ё Thiago                 Ё Data Ё12/01/2015Ё
//цдддддадддддддддддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao  Alteracao na consulta padrao VO6.							 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды    
If SXB->(DbSeek(PadR("VO6",nTam)+"6"+"01"+"  ")) .and. Alltrim(SXB->XB_CONTEM) == 'IIf(Type("M->VO4_GRUSER")!="U",  M->VO4_GRUSER,M->VS4_GRUSER)==VO6->VO6_GRUSER.and.(EMPTY(VO6->VO6_MODENG).OR.Alltrim(VV2->VV2_MODVEI)==ALLTRIM(VO6->VO6_MODENG)).AND.VO6->VO6_SERATI#"0"'
	RecLock("SXB",.F.,.T.)
	dbdelete()
	MsUnlock()
	WriteSx2("SXB")
	Aadd(aSXB,{PadR("VO6",nTam),"7","01","  ","","","","xFilial('VO6')+VV1->VV1_CODMAR+M->VO4_GRUSER"})
	Aadd(aSXB,{PadR("VO6",nTam),"7","02","  ","","","","xFilial('VO6')+VV1->VV1_CODMAR+M->VO4_GRUSER"})
Endif        

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддд©
//Ё CI  | 003270         Ё Autor Ё Thiago              Ё Data Ё30/06/2015Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao  AlteraГao no indice 6 e 7 da tabela VAD.					    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды    
If SXB->(DbSeek(PadR("VAD",nTam)+"6")) 
	RecLock("SXB",.F.,.T.)
	dbdelete()
	MsUnlock()
	WriteSx2("SXB")
Endif        
If SXB->(DbSeek(PadR("VAD",nTam)+"7"+"01")) .and. Alltrim(SXB->XB_CONTEM) == 'xFilial("VO6")+M->VSL_CODMAR+ACOLS[N,FG_POSVAR("VAJ_GRUSER")]'
	RecLock("SXB",.F.,.T.)
	dbdelete()
	MsUnlock()
	WriteSx2("SXB")
Endif        
If SXB->(DbSeek(PadR("VAD",nTam)+"7"+"02")) .and. Alltrim(SXB->XB_CONTEM) == 'xFilial("VO6")+M->VSL_CODMAR+ACOLS[N,FG_POSVAR("VAJ_GRUSER")]'
	RecLock("SXB",.F.,.T.)
	dbdelete()
	MsUnlock()
	WriteSx2("SXB")
Endif        
If !SXB->(DbSeek(PadR("VAD",nTam)+"7"+"01")) 
	Aadd(aSXB,{PadR("VAD",nTam),"7","01","  ","","","",'Iif(!Empty(M->VAJ_CODMAR),xFilial("VO6")+M->VAJ_CODMAR+ACOLS[N,FG_POSVAR("VAJ_GRUSER")],xFilial("VO6"))'})
Endif
If !SXB->(DbSeek(PadR("VAD",nTam)+"7"+"02"))
	Aadd(aSXB,{PadR("VAD",nTam),"7","02","  ","","","",'Iif(!Empty(M->VAJ_CODMAR),xFilial("VO6")+M->VAJ_CODMAR+ACOLS[N,FG_POSVAR("VAJ_GRUSER")],xFilial("VO6"))'})
Endif

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 004128          Ё Autor Ё Andre Luis Almeida  Ё Data Ё30/07/2015   //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё MELHORIAS CONSULTA OPORTUNIDADES/INTERESSES (VEICC680)                   //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//
If !SXB->(DbSeek(PadR("VVR",nTam)+"2"+"01")) .or. !SXB->(DbSeek(PadR("VVR",nTam)+"2"+"02"))
	If SXB->(DbSeek(PadR("VVR",nTam)+"2"+"0201"))
		RecLock("SXB",.F.,.T.)
		dbdelete()
		MsUnlock()
		WriteSx2("SXB")
	Endif
	Aadd(aSXB,{PadR("VVR",nTam),'2','01','01','Marca + DescriГЦo','Marca + DescriГЦo','Marca + DescriГЦo',''})
	Aadd(aSXB,{PadR("VVR",nTam),'2','02','02','Marca + CСdigo Grupo','Marca + CСdigo Grupo','Marca + CСdigo Grupo',''})
	Aadd(aSXB,{PadR("VVR",nTam),'4','01','01','Marca','Marca','Marca','VVR_CODMAR'})
	Aadd(aSXB,{PadR("VVR",nTam),'4','01','02','DescriГЦo','DescriГЦo','DescriГЦo','VVR_DESCRI'})
	Aadd(aSXB,{PadR("VVR",nTam),'4','01','03','CСdigo Grupo','CСdigo Grupo','CСdigo Grupo','VVR_GRUMOD'})
	Aadd(aSXB,{PadR("VVR",nTam),'4','02','01','Marca','Marca','Marca','VVR_CODMAR'})
	Aadd(aSXB,{PadR("VVR",nTam),'4','02','02','CСdigo Grupo','CСdigo Grupo','CСdigo Grupo','VVR_GRUMOD'})
	Aadd(aSXB,{PadR("VVR",nTam),'4','02','03','DescriГЦo','DescriГЦo','DescriГЦo','VVR_DESCRI'})
Endif


//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 005484          Ё Autor Ё Thiago              Ё Data Ё 21/07/2016  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё Descricao FILTRO COD SERVICO.														  //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//

/* 
If SXB->(DbSeek(PadR("VO6",nTam)+"7"+"01"))
	RecLock("SXB",.F.,.T.)
	dbdelete()
	MsUnlock()
	WriteSx2("SXB")
Endif
If SXB->(DbSeek(PadR("VO6",nTam)+"7"+"02"))
	RecLock("SXB",.F.,.T.)
	dbdelete()
	MsUnlock()
	WriteSx2("SXB")
Endif

If !SXB->(DbSeek(PadR("VO6",nTam)+"6")) 
	Aadd(aSXB,{PadR('VO6',nTam),'6','01','  ',,,,'VO6->VO6_CODMAR+VO6->VO6_GRUSER == VV1->VV1_CODMAR+M->VO4_GRUSER'})
Endif
*/
If len(aSXB) > 0
	DbSelectArea("SXB")
	DbSetOrder(1)
	For ni := 1 To Len(aSXB)
		If !Empty(aSXB[ni,1])
			DbSeek(aSXB[ni,1]+aSXB[ni,2]+aSXB[ni,3]+aSXB[ni,4])
			RecLock("SXB",!Found())
			For nj := 1 To Len(aSXB[ni])
				If FieldPos(aEstrut[nj])>0 .and. aSXB[ni,nj] # NIL
					FieldPut(FieldPos(aEstrut[nj]),aSXB[ni,nj])
				EndIf
			Next
			MsUnLock()
		EndIf
	Next
EndIf


//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддддддд//
//Ё CI  | 004841          Ё Autor Ё Thiago              Ё Data Ё 30/03/2016  //
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддаддддддддддддд//
//Ё Descricao PROMOCAO DO DIA.															  //
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд//
If SXB->(DbSeek(PadR("B18",nTam)+"7"+"01")) 
	if Alltrim(SXB->XB_CONTEM) <> 'Iif(!Empty(ACOLS[N,FG_POSVAR("VEN_GRUITE")]),xFilial("SB1")+ACOLS[N,FG_POSVAR("VEN_GRUITE")],xFilial("SB1"))'
	   Reclock("SXB", .F.)
	   SXB->XB_CONTEM := 'Iif(!Empty(ACOLS[N,FG_POSVAR("VEN_GRUITE")]),xFilial("SB1")+ACOLS[N,FG_POSVAR("VEN_GRUITE")],xFilial("SB1"))'
		MsUnlock()
  EndIf
Endif
If SXB->(DbSeek(PadR("B18",nTam)+"7"+"02"))
	if Alltrim(SXB->XB_CONTEM) <> 'Iif(!Empty(ACOLS[N,FG_POSVAR("VEN_GRUITE")]),xFilial("SB1")+ACOLS[N,FG_POSVAR("VEN_GRUITE")],xFilial("SB1"))'
	   Reclock("SXB", .F.)
	   SXB->XB_CONTEM := 'Iif(!Empty(ACOLS[N,FG_POSVAR("VEN_GRUITE")]),xFilial("SB1")+ACOLS[N,FG_POSVAR("VEN_GRUITE")],xFilial("SB1"))'
		MsUnlock()
  EndIf
Endif

 //здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбддддддддд©
//Ё CI  | 006269         Ё Autor Ё Thiago               Ё Data Ё04/04/2017Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao  AlteraГao no indice 3 da tabela VON.						    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды    
If SXB->(DbSeek(PadR("VON",nTam)+"3"+"01"+"01")) .and. Alltrim(SXB->XB_CONTEM) == "01"
   Reclock("SXB", .F.)
   SXB->XB_CONTEM := '01#OA200I("VON",0,3)'
	MsUnlock()
Endif



Return()


/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё VEIAtuHLP Ё Autor Ё Andre Luis Almeida  Ё Data Ё 18/10/10 Ё╠╠
╠╠цддддддддддедддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Funcao de processamento da gravacao do HELP(CAMPO/PERGUNT)Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function VEIAtuHLP()
Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}
//зддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁPosicoes a serem consideradas na definicao dos camposЁ
//юддддддддддддддддддддддддддддддддддддддддддддддддддддды
// Help = 40 caracteres por linha de help

//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё FNC | 0000000000/2010 Ё Autor Ё                     Ё Data Ё   /  /   Ё
//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё Descricao                                                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//aHelpPor := {"Informe a Filial."}
//aHelpSpa := {"Informe a Filial."}
//aHelpEng := {"Informe a Filial."}
//PutHelp("PXXX_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.f.) // P + Nome do Campo // HELP DE CAMPO

//здддддбддддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
//Ё FNC | 00000009923/12-1 Ё Autor Ё  Thiago             Ё Data Ё 25/04/12 Ё
//цдддддаддддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
//Ё GERACAO DE AGENDA PERSEGUIDOR REPETIDA.                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aHelpPor := {"Informe a origem do contato."}
aHelpSpa := {"Informe a origem do contato."}
aHelpEng := {"Informe a origem do contato."}
PutHelp("PVC5_AGEOFI",aHelpPor,aHelpEng,aHelpSpa,.f.)


////////////////////////////////
// RODAR SOMENTE NA VERSAO 10 //
////////////////////////////////
If cGetVersao == "P10"


	//здддддбдддддддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
	//Ё FNC | 0000020600/2010 Ё Autor ЁThiago               Ё Data Ё 11/01/11 Ё
	//цдддддадддддддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
	//Ё Descricao Criacao de help dos campos VAZ_CODCLI e VAZ_LOJCLI          Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

	aHelpPor :=	{"Informe o cСdigo do cliente do veМculo ","usado avaliado."}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVAZ_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.f.)

	aHelpPor :=	{"Informe a loja do cliente da avaliaГЦo","do veМculo usado."}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVAZ_LOJCLI",aHelpPor,aHelpEng,aHelpSpa,.f.)

	aHelpPor :=	{"CondiГao de pagamento"}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVVF_FORPAG",aHelpPor,aHelpEng,aHelpSpa,.f.)

 	aHelpPor :=	{"Informe o Numero do telefone celular"}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVC2_TELCEL",aHelpPor,aHelpEng,aHelpSpa,.f.)


EndIf
aHelpPor := { "UsuАrio nЦo autorizado para efetuar "," requisiГУes de peГas/serviГos para este ","tipo de tempo." }
aHelpEng := aHelpSpa :=	aHelpPor
PutHelp("PTPPRODUT",aHelpPor,aHelpEng,aHelpSpa,.f.)

aHelpPor := { "Verificar autorizaГЦo do usuАrio no ","cadastro do tipo de tempo." }
aHelpEng := aHelpSpa :=	aHelpPor
PutHelp("STPPRODUT",aHelpPor,aHelpEng,aHelpSpa,.f.)

aHelpPor := { "NЦo И possМvel alterar o cliente/loja","pois o tipo de tempo jА foi liberado","ou faturado." }
aHelpEng := aHelpSpa :=	aHelpPor
PutHelp("PMILOXFUNA01",aHelpPor,aHelpEng,aHelpSpa,.f.)

//             1234567890123456789012345678901234567890
aHelpPor := { "KM/Hora invАlida." }
aHelpEng := aHelpSpa :=	aHelpPor
PutHelp("PDMSVKIL",aHelpPor,aHelpEng,aHelpSpa,.f.)

aHelpPor := { "Hora Trilha invАlida." }
aHelpEng := aHelpSpa :=	aHelpPor
PutHelp("PDMSVHOR",aHelpPor,aHelpEng,aHelpSpa,.f.)

aHelpPor := { "Hora trilha nЦo pode ser maior","a kilometragem do equipamento." }
aHelpEng := aHelpSpa :=	aHelpPor
PutHelp("PDMSVKILHOR",aHelpPor,aHelpEng,aHelpSpa,.f.)

Return()
