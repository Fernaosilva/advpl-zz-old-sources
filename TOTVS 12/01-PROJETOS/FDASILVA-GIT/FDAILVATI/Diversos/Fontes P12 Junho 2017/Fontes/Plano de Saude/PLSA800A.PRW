#include "PLSMGER.CH"
#include "PROTHEUS.CH"
#DEFINE ARQUIVO_LOG "job_atunio_PLS800A.log"

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSA800AЁ Autor Ё Michele Tatagiba     Ё Data Ё 02.04.2002 Ё╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Funcoes do cadastro de Planos - Continuacao do PLSA800     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Advanced Protheus 7.10                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ Nenhum                                                     Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё            ATUALIZACOES SOFRIDAS DESDE A CONSTRU─AO INICIAL           Ё╠╠
╠╠цддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁProgramador Ё Data   Ё BOPS Ё  Motivo da Altera┤└o                     Ё╠╠
╠╠цддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠юддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/                         

Function GravaProd(nReg,nOpc,_nH)
Local aAlias
Local nI,nInd
Local cSHeader
Local cSCols
Local cSVet
Local cSql
Local nCont
Local aCmpSIP := {} //{<NOME_CAMPO>,<VALOR_CAMPO>,<APENAS_INCLUSAO>}
LOCAL lCentralObr := GetNewPar("MV_PLSEXCO",.F.)//Indica se o sistema utilizara a atualizacao automatica da central de obrigacoes sempre que um cadastro relevante for alterado no Protheus
Local lUsaSIP := "1" $ GetNewPar("MV_PLSTIPO","")
Local lUsaSIB := "2" $ GetNewPar("MV_PLSTIPO","")
Local lSIPSincrono := "1" $ GetNewPar("MV_PLOBRSI","1,2")
Local lSIBSincrono := "2" $ GetNewPar("MV_PLOBRSI","1,2")

   If lNewVer
      nOpcx := K_Incluir
      PlsSetForce(.t.)
      nOpc  := K_Incluir
   Endif                       
   
   If nOpcx <> K_Visualizar
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Inicio da Transacao...                                              Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      Begin Transaction
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Atualiza cadastro do plano...                                       Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If nOpcx == K_Alterar .Or. nOpcx == K_Excluir
        BI3->(DbGoTo(nReg))
      Endif
      M->BI3_ALLRED := If(lChkRed,"1","0")
      M->BI3_ALLUSR := If(lChkUsr,"1","0")
      M->BI3_LIMTXA := nLimTXA
   
      If lCentralObr .AND. (lUsaSIP .OR.  lUsaSIB)
	      //Valida se os campos vinculados ao cadastro do SIP foram alterados

	      If nOpcx == K_Incluir .OR. M->BI3_CODSEG != BI3->BI3_CODSEG
	      	
		      	//Recupero o segmento SIP
		      	DbSelectArea("BI6")
		      	BI6->(DbSetOrder(1))
		      	If BI6->(MsSeek(xFilial("BI6")+M->BI3_CODSEG))
		      		aAdd(aCmpSIP,{"B3J_SEGMEN",BI6->BI6_SEGSIP,.F.})
		      	EndIf
	      	
	      EndIf
	      //AlteraГЦo de Forma de ContrataГЦo
	      If nOpcx == K_Incluir .OR. M->BI3_TIPCON != BI3->BI3_TIPCON 
	      	
	      		BII->(DbSetOrder(1))
				If BII->(MsSeek(xFilial("BII")+M->BI3_TIPCON))
					aAdd(aCmpSIP,{"B3J_FORCON",BII->BII_TIPPLA,.F.})
				EndIf
	      	
			EndIf
	      
	      //Chamo a rotina genИrica que atualiza o NЗcleo de InformaГУes da Central de ObrigaГУes
	      If Len(aCmpSIP) > 0 .OR. nOpcx == K_Excluir
	      	
	      	aAreaBI3 := BI3->(GetArea())
	      	
	      	//Guardo as variАveis para atualizaГЦo do sintetico sip
	      	cCodProSip := M->(BI3_CODIGO+BI3_VERSAO)
	      	cCodOpeSip := POSICIONE("BA0",1,xFilial("BA0")+M->BI3_CODINT,"BA0_SUSEP")//"324361"//
	      	
	      	aAdd(aCmpSIP,{'B3J_FILIAL',xFilial('B3J'),.T.} )
			aAdd(aCmpSIP,{'B3J_STATUS','1',.F. } )
			aAdd(aCmpSIP,{'B3J_CODOPE',cCodOpeSip,.T. } )
			aAdd(aCmpSIP,{'B3J_CODIGO',cCodProSip,.T. } )
			aAdd(aCmpSIP,{'B3J_DESCRI',ALLTRIM(M->BI3_DESCRI),.T. } )
	      	
	      	If lSIPSincrono .OR. lSIBSincrono
	      		PLSAtuNIO("B3J",aCmpSIP,nOpcx)
	      	Else
	      		StartJob("PLJOBNIO",GetEnvServer(),.F.,cEmpAnt,cFilAnt,"B3J",aCmpSIP,nOpcx)
			EndIf      	
	      	BI3->(RestArea(aAreaBI3))
	      	
	      EndIf
      EndIf
      
      PLUPTENC("BI3",nOpc)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Redes de Atendimento...                                             Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BB6_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
      aadd(aChave,{"BB6_VERSAO",M->BI3_VERSAO})
      oBrwRed:nOpc := nOpc
      oBrwRed:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Contabilidade ...                                                   Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BHT_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
      aadd(aChave,{"BHT_VERSAO",M->BI3_VERSAO})
      oBrwCtb:nOpc := nOpc
      oBrwCtb:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Coberturas...                                                       Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BB2_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
      aadd(aChave,{"BB2_VERSAO",M->BI3_VERSAO})
      oBrwCob:nOpc := nOpc         
      oBrwCob:Grava(aChave)
		
		//Atualiza as coberturas dos beneficiАrios desse plano no NIO
		If oBrwCob:lAltered

			cTrbPla = "TrbPla"
			//Carrega beneficiАrios do plano
			If CarregaBenef(cTrbPla)
				Do While !(cTrbPla)->(Eof())  
				 	
					//Chamo a rotina genИrica que atualiza o NЗcleo de InformaГУes da Central de ObrigaГУes
					CarAtuNIO("4",cTrbPla,nOpc,dDataBase)
					
					(cTrbPla)->(DbSkip())
				EndDo
			EndIf
			(cTrbPla)->(DbCloseArea())
		EndIf
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Coberturas x Usuarios Permitidos                                    Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BHD_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
      aadd(aChave,{"BHD_VERSAO",M->BI3_VERSAO})
      oBrwPCo:nOpc := nOpc         
      oBrwPCo:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Usuarios Permitidos...                                              Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BT1_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
      aadd(aChave,{"BT1_VERSAO",M->BI3_VERSAO})
      oBrwUsr:nOpc := nOpc         
      oBrwUsr:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Regras para novos depedentes...                                     Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BEK_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
      aadd(aChave,{"BEK_VERSAO",M->BI3_VERSAO})
      oBrwBEK:nOpc := nOpc         
      oBrwBEK:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Regras para Carencia por tipo de internacao                         Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BYK_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
      aadd(aChave,{"BYK_VERSAO",M->BI3_VERSAO})
      oBrwBYK:nOpc := nOpc         
      oBrwBYK:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Grupo de Carencia...                                                Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BAY_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
      aadd(aChave,{"BAY_VERSAO",M->BI3_VERSAO})
      oBrwBAY:nOpc := nOpc         
      oBrwBAY:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Classe de Carencia..                                                Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BAN_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
      aadd(aChave,{"BAN_VERSAO",M->BI3_VERSAO})
      oBrwBAN:nOpc := nOpc         
      oBrwBAN:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Grupo de Carencia X Classe de Carencia                              Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BAE_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
      aadd(aChave,{"BAE_VERSAO",M->BI3_VERSAO})
      oBrwBAE:nOpc := nOpc         
      oBrwBAE:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Tipo de Prestador                                                   Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BCU_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
      aadd(aChave,{"BCU_VERSAO",M->BI3_VERSAO})
      oGetBCU:nOpc := nOpc         
      oGetBCU:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Tipo de Prestador - Co-Participacao                                 Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BCW_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
      aadd(aChave,{"BCW_VERSAO",M->BI3_VERSAO})
      oGetBCW:nOpc := nOpc         
      oGetBCW:Grava(aChave)         
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Municipios de Atendimento                                           Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BCZ_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
      aadd(aChave,{"BCZ_VERSAO",M->BI3_VERSAO})
      oGetBCZ:nOpc := nOpc         
      oGetBCZ:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Municipios de Atendimento  - CO-PARTICIPACAO                        Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BGD_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
      aadd(aChave,{"BGD_VERSAO",M->BI3_VERSAO})
      oGetBGD:nOpc := nOpc         
      oGetBGD:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Documentos obrigatorios...   ..                                     Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BQP_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
      aadd(aChave,{"BQP_VERSAO",M->BI3_VERSAO})
      oBrwBQP:nOpc := nOpc                                               
      oBrwBQP:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Produtos Vinculados...                                              Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BT3_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
      aadd(aChave,{"BT3_VERSAO",M->BI3_VERSAO})
      oBrwPro:nOpc := nOpc         
      oBrwPro:Grava(aChave)   
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Produtos Vinculados...                                              Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BT4_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
      aadd(aChave,{"BT4_VERSAO",M->BI3_VERSAO})
      oBrwFPa:nOpc := nOpc         
      oBrwFPa:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Produtos Vinculados x Faixa Etaria                                  Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BJY_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
      aadd(aChave,{"BJY_VERSAO",M->BI3_VERSAO})
      oBrwPFai:nOpc := nOpc
      If !lNewVersao .or. oBrwPFai:lAltered
         oBrwPFai:Grava(aChave)
      EndIf   
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Produtos X Situacoes Adversas                                       Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды      
      aChave := {}
      aadd(aChave,{"BGZ_CODINT",M->BI3_CODINT})
      aadd(aChave,{"BGZ_CODIGO",M->BI3_CODIGO})
      aadd(aChave,{"BGZ_VERSAO",M->BI3_VERSAO})
      oBrwSit:nOpc := nOpc
      oBrwSit:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Produtos X Cobraca de Identificacao de Usuario                      Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды      
      aChave := {}
      aadd(aChave,{"BJB_CODINT",M->BI3_CODINT})
      aadd(aChave,{"BJB_CODIGO",M->BI3_CODIGO})
      aadd(aChave,{"BJB_VERSAO",M->BI3_VERSAO})
      oBrwBJB:nOpc := nOpc
      oBrwBJB:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Versoes...                                                          Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      M->BIL_CODIGO := M->BI3_CODINT+M->BI3_CODIGO
      PLUPTENC("BIL",nOpc)         
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Forma Pagto...                                                      Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BJ3_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
      aadd(aChave,{"BJ3_VERSAO",M->BI3_VERSAO})
      oBrwFor:nOpc := nOpc         
      oBrwFor:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Verba x F. Desc													  Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      if PLSALIASEX("BKJ")
	      aChave := {}
   	      aadd(aChave,{"BKJ_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
   		  aadd(aChave,{"BKJ_VERSAO",M->BI3_VERSAO})
          oBrwBKJ:nOpc := nOpc 
          oBrwBKJ:Grava(aChave)
      endif
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Produto x Regiao													  Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды      
      aChave := {}
   	  aadd(aChave,{"BY9_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
   	  aadd(aChave,{"BY9_VERSAO",M->BI3_VERSAO})
      oBrwBY9:nOpc := nOpc 
      oBrwBY9:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Controle interno de troca de versao de plano...                     Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If lNewVer
         dDataIni := M->BIL_DATINI
         cVersao  := M->BIL_VERSAO
         
         BIL->(DbSetOrder(1))
         BIL->(MsSeek(xFilial("BIL")+M->BI3_CODINT+M->BI3_CODIGO+cVersao))
         BIL->(DbSkip(-1))
         
         BIL->(RecLock("BIL",.F.))
         BIL->BIL_DATFIN := (dDataIni-1)
         BIL->(MsUnLock())
      Endif   
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Gravacao das Formas de Cobranca do Produto...                       Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
         For nInd := 1 To Len(aVetsFor)
             cAlias   := aVetsFor[nInd,2]
             cTipo    := aVetsFor[nInd,3]
             aVetTrab := aVetsFor[nInd,4]                
             uTrbRec  := aVetsFor[nInd,5] // quando for enchoice e numero e 
                                           // getdados e array
             If     cTipo == "0" // Enchoice
                    For nCont  := 1 To Len(aVetTrab)
                        cDado  := aVetTrab[nCont,1]
                        &cDado := aVetTrab[nCont,2]
                    Next      
                    PLUPTENC(cAlias,If(uTrbRec==1,K_Incluir,nOpc))
             ElseIf cTipo == "1" // GetDados 
                    STORE HEADER cAlias TO aHeader For .T.      
                    aChave := {}                                  
                    aadd(aChave,{cAlias+"_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
                    aadd(aChave,{cAlias+"_VERSAO",M->BI3_VERSAO})
                    PLUPTCOLS(cAlias,aVetTrab,aHeader,uTrbRec,nOpc,aChave)
             Endif
         Next
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Gravacao das Formas de Cobranca da Taxa de Adesao...                Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
         For nInd := 1 To Len(aVetsTxF)
             cAlias   := aVetsTxF[nInd,2]
             cTipo    := aVetsTxF[nInd,3]
             aVetTrab := aVetsTxF[nInd,4]                
             uTrbRec  := aVetsTxF[nInd,5] // quando for enchoice e numero e 
                                           // getdados e array
             If     cTipo == "0" // Enchoice
                    For nCont  := 1 To Len(aVetTrab)
                        cDado  := aVetTrab[nCont,1]
                        &cDado := aVetTrab[nCont,2]
                    Next      
                    PLUPTENC(cAlias,If(uTrbRec==0,K_Incluir,nOpc))
             ElseIf cTipo == "1" // GetDados 
                    STORE HEADER cAlias TO aHeader For .T.      
                    aChave := {}                                  
                    aadd(aChave,{cAlias+"_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
                    aadd(aChave,{cAlias+"_VERSAO",M->BI3_VERSAO})
                    PLUPTCOLS(cAlias,aVetTrab,aHeader,uTrbRec,nOpc,aChave)
             Endif
         Next
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Gravacao das Formas de Cobranca dos Produtos Relacionados...        Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
         For nInd := 1 To Len(aVetsOpc)
             cAlias   := aVetsOpc[nInd,2]
             cTipo    := aVetsOpc[nInd,3]
             aVetTrab := aVetsOpc[nInd,4]                
             uTrbRec  := aVetsOpc[nInd,5] // quando for enchoice e numero e 
                                           // getdados e array
             If     cTipo == "0" // Enchoice
                    For nCont  := 1 To Len(aVetTrab)
                        cDado  := aVetTrab[nCont,1]
                        &cDado := aVetTrab[nCont,2]
                    Next      
                    PLUPTENC(cAlias,If(uTrbRec==0,K_Incluir,nOpc))
             ElseIf cTipo == "1" // GetDados 
                    STORE HEADER cAlias TO aHeader For .T.      
                    aChave := {}                                  
                    aadd(aChave,{cAlias+"_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
                    aadd(aChave,{cAlias+"_VERSAO",M->BI3_VERSAO})
                    PLUPTCOLS(cAlias,aVetTrab,aHeader,uTrbRec,nOpc,aChave)
             Endif
         Next   
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Grupo Coberturas...                                                 Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BRV_CODPLA",M->BI3_CODINT+M->BI3_CODIGO})
      aadd(aChave,{"BRV_VERSAO",M->BI3_VERSAO})
      oBrwGru:nOpc := nOpc         
      oBrwGru:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Grupo Coberturas x Co-participacao                                  Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BHI_CODINT",M->BI3_CODINT})
      aadd(aChave,{"BHI_CODPLA",M->BI3_CODIGO})
      aadd(aChave,{"BHI_VERSAO",M->BI3_VERSAO})
      oBrwGCo:nOpc := nOpc
      oBrwGCo:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Grupo Coberturas x Co-participacao                                  Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BHJ_CODINT",M->BI3_CODINT})
      aadd(aChave,{"BHJ_CODPLA",M->BI3_CODIGO})
      aadd(aChave,{"BHJ_VERSAO",M->BI3_VERSAO})
      oBrwCoPar:nOpc := nOpc
      oBrwCoPar:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Tratamento Taxas de Adesao...                                       Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BJ9_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
      aadd(aChave,{"BJ9_VERSAO",M->BI3_VERSAO})
      oBrwAde:nOpc := nOpc         
      oBrwAde:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Grava propriedades pagamento...                                     Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BMD_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
      aadd(aChave,{"BMD_VERSAO",M->BI3_VERSAO})
      oBrwPPg:nOpc := nOpc     
      oBrwPPg:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Grava propriedades pagamento x procedimento...                      Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BME_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
      aadd(aChave,{"BME_VERSAO",M->BI3_VERSAO})
	  oBrwPPP:nOpc := nOpc
      oBrwPPP:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Grava PROD. X FATORES MULTIP. REEMB....                             Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"B31_CODINT",M->BI3_CODINT})
      aadd(aChave,{"B31_CODIGO",M->BI3_CODIGO})
      aadd(aChave,{"B31_VERSAO",M->BI3_VERSAO})
          
      oBrwB31:Grava(aChave)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Grava VIG. PROD. X FAT. MULT. REEMB ...                             Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"B32_CODINT",M->BI3_CODINT})
      aadd(aChave,{"B32_CODIGO",M->BI3_CODIGO})
      aadd(aChave,{"B32_VERSAO",M->BI3_VERSAO})

      oBrwB32:Grava(aChave)
      
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Desc Evento por Produto                 					          Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If PLSALIASEX("B60")
	      aChave := {}
	      aadd(aChave,{"B60_CODINT",M->BI3_CODINT})
	      aadd(aChave,{"B60_CODPLA",M->BI3_CODIGO})
	      aadd(aChave,{"B60_VERSAO",M->BI3_VERSAO})
	      oBrwB60:nOpc := nOpc    
	      oBrwB60:Grava(aChave)
	  Endif 
	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Desc Evento por Produto                 					          Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If PLSALIASEX("B61") .and. B61->(FieldPos('B61_CODIGO')) > 0 .and.;
         B61->(FieldPos('B61_VERSAO')) > 0 .and. B61->(FieldPos('B61_CODPLA')) > 0 .and.;
         B61->(FieldPos('B61_CODINT')) > 0
	      aChave := {}
	      aadd(aChave,{"B61_CODINT",M->BI3_CODINT})
	      aadd(aChave,{"B61_CODPLA",M->BI3_CODIGO})
	      aadd(aChave,{"B61_VERSAO",M->BI3_VERSAO})
	      aadd(aChave,{"B61_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
	      oBrwB61:nOpc := nOpc   
	      oBrwB61:Grava(aChave)
	  Endif
	  
	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Co-Part Evento por Produto                  					          Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If PLSALIASEX("B86") .and. B86->(FieldPos('B86_CODIGO')) > 0 .and.;
         B86->(FieldPos('B86_VERSAO')) > 0 .and. B86->(FieldPos('B86_CODPLA')) > 0 .and.;
         B86->(FieldPos('B86_CODINT')) > 0
	      aChave := {}
	      aadd(aChave,{"B86_CODINT",M->BI3_CODINT})
	      aadd(aChave,{"B86_CODPLA",M->BI3_CODIGO})
	      aadd(aChave,{"B86_VERSAO",M->BI3_VERSAO})
	      aadd(aChave,{"B86_CODIGO",M->BI3_CODINT+M->BI3_CODIGO})
	      oBrwB86:nOpc := nOpc   
	      oBrwB86:Grava(aChave)
	  Endif

	  
	  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  //Ё Se existir registro para este produto nos Beneficios do Produto (bb2) atualiza BI3_INFCOB |
	  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	  BB2->(DbSetOrder(1))
	  If BB2->(MsSeek(xFilial("BB2")+M->BI3_CODINT+M->BI3_CODIGO+M->BI3_VERSAO))
	     BI3->(RecLock("BI3",.F.))
	     BI3->BI3_INFCOB := '1'   
	     BI3->(MsUnLock())
  	  EndIf
	  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  //Ё Se existir registro no grupo de cobertura (BRV) atualiza campo BI3_INFGCB                 |
 	  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	  BRV->(DbSetOrder(1))
  	  If BRV->(MsSeek(xFilial("BRV")+M->BI3_CODINT+M->BI3_CODIGO+M->BI3_VERSAO))
	     BI3->(RecLock("BI3",.F.))
	     BI3->BI3_INFGCB := '1'   
	     BI3->(MsUnLock())
	  EndIf
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Fim do controle de semafaro iniciado em PLSA800OK                   Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If nOpcx == K_Incluir
         PLSFechaSem(_nH,"PLSA800.SMF")
      Endif   
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Fim da Transacao...                                                 Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      End Transaction
      
  	  If ExistBlock("PLSPROMN")
	     ExecBlock("PLSPROMN",.F.,.F.,{nOpcx})
	  Endif
   Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina Principal...                                          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   PlsSetForce(.f.)
Return

/*/{Protheus.doc} CarregaBenef

Retorna familias/beneficiАrios que usam o plano alterado

@paramc cTrb		Nome da Аrea de trabalho que deve ser criada

@return lRet Retorna .T. se encontrou algum beneficiАrio, senao retorna .F. Falso

@author TOTVS PLS Team
@since 08/01/2016
/*/
Static Function CarregaBenef(cTrb)

Local cSql := ""
Local lRet := .F.

cSql := " SELECT BA1_CODINT,BA1_CODEMP,BA1_CONEMP,BA1_MATRIC,BA1_TIPREG,BA1_DIGITO,BA1_CODPLA,BA1_VERSAO,BA1_ESTADO "
cSql += " ,BA1_DATCAR,BA1_VERCON,BA1_SUBCON,BA1_VERSUB,BA1_SEXO,BA1_CODCCO,BA1_DATNAS,BA1_DATINC,BA1_DATBLO,BA3_CODPLA,BA3_VERSAO,BA3_ESTADO "
cSql += " FROM " + RetSqlName("BA3") + "	, " + RetSqlName("BA1") + " "
cSql += " WHERE BA3_FILIAL = '" + xFilial("BA3") + "' "
cSql += " AND BA1_FILIAL = '" + xFilial("BA3") + "'"
cSql += " AND BA3_CODINT = '" + M->BI3_CODINT + "' " 
cSql += " AND BA1_CODINT = '" + M->BI3_CODINT + "' " 
cSql += " AND BA3_CODEMP = BA1_CODEMP "
cSql += " AND BA3_MATRIC = BA1_MATRIC "
cSql += " AND BA3_CONEMP = BA1_CONEMP "
cSql += " AND BA3_VERCON = BA1_VERCON "
cSql += " AND BA3_SUBCON = BA1_SUBCON "
cSql += " AND BA3_VERSUB = BA1_VERSUB "
cSql += " AND BA1_DATBLO = '' "
cSql += " AND BA3_DATBLO = '' "
cSql += " AND ( "
cSql += "        (BA1_CODPLA = '" + M->BI3_CODIGO + "'	AND BA1_VERSAO = '" + M->BI3_VERSAO + "'	) "
cSql += " 			OR (BA1_CODPLA = '' AND BA3_CODPLA = '" + M->BI3_CODIGO + "' AND BA3_VERSAO = '" + M->BI3_VERSAO + "' )"
cSql += "      )"
cSql := ChangeQuery(cSql)

If Select(cTrb) > 0
	(cTrb)->(DbCloseArea())
EndIf
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cTrb,.F.,.T.)

lRet := !(cTrbPla)->(Eof())

Return lRet
